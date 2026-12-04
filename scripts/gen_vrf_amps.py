"""vrf-amps: independent verification testbenches for ana_ota_5t, ana_ota_miller, ana_ota_fc, ana_vbuf.

    pixi run python ~/undine-projects/sky130_ip/scripts/gen_vrf_amps.py

Writes only tb_ana_<amp>_vrf_*.sch and their tb intents (verification specs, measured with check_specs on the
testbench cell). The cells and the ana-sig testbenches are not touched.

Testbenches (per amp):
  _vrf_lg   closed-loop unity follower (the real DC loop), E source ERR = V(INP) - V(INN): loop gain
            T = V(OUT) / V(ERR) exactly (gate inputs), so dc_gain / UGBW / PM come from output=OUT input=ERR.
            OTA FC: INN = V(OUT) - VOUT + V(VCMDC) by a B source (DC level shift only; AC INN = OUT).
  _vrf_off  same follower, DC: offset v(OUT) - v(INP) (Monte Carlo mismatch) and the op (vds - vdsat).
  _vrf_cm   open loop by a 1 G resistor from OUT to INN and 1 F from INN to INP: INN follows OUT at DC,
            INP at AC, so V(OUT)/V(INP) at 10 Hz is the common-mode gain.
  _vrf_ps   follower with AC on VDD (or VSS): closed-loop supply gain = 1 / PSRR (input-referred).
  _vrf_tr   follower: small step (ringing / overshoot), then a large step (slew rate).
"""
from __future__ import annotations

import sys
from pathlib import Path

import yaml

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
from schgen import Sch, sym_ref, write_cell_file  # noqa: E402

LIB = HERE.parent / "libs" / "sky130_ana_ip"
LIBNAME = "sky130_ana_ip"


class Tb(Sch):
    def __init__(self, cell):
        super().__init__(cell, LIB)

    def vsrc(self, name, p, m, value):
        self.inst("devices/vsource.sym", name, {"p": p, "m": m}, value=value, savecurrent="false")

    def isrc(self, name, p, m, value):
        self.inst("devices/isource.sym", name, {"p": p, "m": m}, value=value)

    def cap(self, name, p, m, value):
        self.inst("devices/capa.sym", name, {"p": p, "m": m}, value=value, m="1")

    def res(self, name, p, m, value):
        self.inst("devices/res.sym", name, {"P": p, "M": m}, value=value, m="1")

    def vcvs(self, name, p, m, cp, cm, gain="1"):
        self.inst("devices/vcvs.sym", name, {"p": p, "m": m, "cp": cp, "cm": cm}, value=gain)

    def bsrc(self, name, p, m, func):
        self.inst("devices/bsource.sym", name, {"p": p, "m": m}, VAR="V", FUNC=func)


# amp configurations: cell, has INN, has EN, VCM, output DC level (None = follower), CL, RL, steps
AMPS = {
    "ota_5t": dict(cell="ana_ota_5t", vcm=0.9, vout=None, cl="1p", rl=None, en=False, inn=True,
                   small=(0.9, 0.95), large=(0.7, 1.2)),
    "ota_miller": dict(cell="ana_ota_miller", vcm=0.9, vout=None, cl="5p", rl=None, en=True, inn=True,
                       small=(0.9, 0.95), large=(0.65, 1.15)),
    "ota_fc": dict(cell="ana_ota_fc", vcm=0.5, vout=0.9, cl="2p", rl=None, en=False, inn=True,
                   small=(0.5, 0.55), large=(0.4, 0.8)),
    "vbuf": dict(cell="ana_vbuf", vcm=0.9, vout=None, cl="10p", rl="10k", en=False, inn=False,
                 small=(0.9, 0.95), large=(0.5, 1.5)),
}


def base(t, a, vdd="1.8", vss="0"):
    t.vsrc("Vdd", "VDD", "0", vdd)
    t.vsrc("Vss", "VSSN", "0", vss)
    t.isrc("Ib", "VDD", "IBIAS", "10u")
    t.cap("CL", "OUT", "0", a["cl"])
    t.res("RL", "OUT", "0", a["rl"] or "1G")


def dut(t, a, inn):
    pins = {"VDD": "VDD", "IBIAS": "IBIAS", "OUT": "OUT", "VSS": "VSSN"}
    if a["inn"]:
        pins.update(INP="INP", INN=inn)
    else:
        pins.update(VIN="INP")
    if a["en"]:
        pins["EN"] = "EN"
        t.vsrc("Ven", "EN", "VSSN", "1.8")
    t.inst(sym_ref(LIBNAME, a['cell']), "x1", pins)


def follower(t, a):
    """INN = OUT (or OUT shifted to the output level at DC)."""
    if not a["inn"]:
        return
    if a["vout"] is None:
        t.res("Rsh", "OUT", "INN", "1m")          # INN = OUT (a 1 mOhm short keeps both net names)
    else:
        t.bsrc("Bsh", "INN", "0", f"V(OUT) - {a['vout']} + V(VCMDC)")


def inp_src(t, a, value_ac):
    t.vsrc("Vcm", "VCMDC", "0", str(a["vcm"]))
    t.vsrc("Vin", "INP", "VCMDC", value_ac)


def gen(key):
    a = AMPS[key]
    pre = f"tb_ana_{key}_vrf"
    # loop gain
    t = Tb(f"{pre}_lg")
    base(t, a)
    inp_src(t, a, "DC 0 AC 1")
    follower(t, a)
    t.vcvs("Eerr", "ERR", "0", "INP", "INN" if a["inn"] else "OUT")
    dut(t, a, "INN")
    t.code("s1", ".ac dec 50 1 1G\n.save all")
    t.write()
    # offset / op
    t = Tb(f"{pre}_off")
    base(t, a)
    inp_src(t, a, "0")
    follower(t, a)
    dut(t, a, "INN")
    t.code("s1", ".op\n.save all")
    t.write()
    # common mode
    if a["inn"]:
        t = Tb(f"{pre}_cm")
        base(t, a)
        inp_src(t, a, "DC 0 AC 1")
        if a["vout"] is None:
            t.res("Rfb", "OUT", "INN", "1G")
        else:
            t.bsrc("Bsh", "fbs", "0", f"V(OUT) - {a['vout']} + V(VCMDC)")
            t.res("Rfb", "fbs", "INN", "1G")
        t.cap("Cfb", "INN", "INP", "1")
        dut(t, a, "INN")
        t.code("s1", ".ac dec 20 1 1G\n.save all")
        t.write()
    # supply rejection (closed loop)
    t = Tb(f"{pre}_ps")
    base(t, a, vdd="DC 1.8 AC 1", vss="DC 0")
    inp_src(t, a, "0")
    follower(t, a)
    dut(t, a, "INN")
    t.code("s1", ".ac dec 20 1 1G\n.save all")
    t.write()
    # transient: small step 0.5u..1.5u, back at 1.5u; large step at 3u, back at 5u
    lo, hi = a["small"]
    llo, lhi = a["large"]
    pwl = (f"PWL(0 {lo} 0.5u {lo} 0.501u {hi} 1.5u {hi} 1.501u {lo} 2.5u {lo} 2.501u {llo} 3u {llo} "
           f"3.001u {lhi} 5u {lhi} 5.001u {llo} 7u {llo})")
    t = Tb(f"{pre}_tr")
    base(t, a)
    t.vsrc("Vcm", "VCMDC", "0", "0")
    t.vsrc("Vin", "INP", "VCMDC", pwl)
    if a["inn"] and a["vout"] is not None:
        # FC: follow with unity gain at the input level (OUT = INP): the stated output range covers the step
        t.res("Rsh", "OUT", "INN", "1m")
    else:
        follower(t, a)
    dut(t, a, "INN")
    t.code("s1", ".tran 0.5n 7u\n.save all")
    t.write()
    if a["en"]:
        # power-down: EN = 0, IBIAS from a real pMOS source on its own supply, follower at VCM
        t = Tb(f"{pre}_pd")
        t.vsrc("Vdd", "VDD", "0", "1.8")
        t.vsrc("Vss", "VSSN", "0", "0")
        t.vsrc("Vddb", "VDDB", "0", "1.8")
        t.vsrc("Vbg", "bg", "0", "0.98")
        t.inst("sky130_fd_pr/pfet_01v8.sym", "MB", {"D": "IBIAS", "G": "bg", "S": "VDDB", "B": "VDDB"},
               **_fetp(W=2, L=2))
        t.cap("CL", "OUT", "0", a["cl"])
        t.res("RL", "OUT", "0", "1G")
        t.vsrc("Vcm", "INP", "0", str(a["vcm"]))
        t.res("Rsh", "OUT", "INN", "1m")
        t.inst(sym_ref(LIBNAME, a['cell']), "x1", {"VDD": "VDD", "IBIAS": "IBIAS", "OUT": "OUT", "VSS": "VSSN",
                                                     "INP": "INP", "INN": "INN", "EN": "EN"})
        t.vsrc("Ven", "EN", "VSSN", "0")
        t.code("s1", ".op\n.save all")
        t.write()
    write_intent(key, a)


def _fetp(**kw):
    from schgen import FET_DEFAULT
    p = dict(FET_DEFAULT)
    p.update({k: str(v) for k, v in kw.items()})
    p.update(model="pfet_01v8")
    p["as"] = p.pop("as_")
    return p


def spec(sid, text, measure, tb, min=None, max=None, **kw):
    s = {"measure": measure}
    if min is not None:
        s["min"] = min
    if max is not None:
        s["max"] = max
    s["testbench"] = tb
    s.update(kw)
    return {"id": sid, "kind": "spec", "text": text, "spec": s, "source": {"by": "agent:vrf-amps"}}


AC = {"type": "ac", "sweep": "dec", "points": 50, "fstart": 1, "fstop": "1G"}
AC20 = {"type": "ac", "sweep": "dec", "points": 20, "fstart": 1, "fstop": "1G"}
OP = {"type": "op"}


def write_intent(key, a):
    pre = f"tb_ana_{key}_vrf"
    lg, off, cm, ps, tr = (f"{pre}_{s}" for s in ("lg", "off", "cm", "ps", "tr"))
    lo, hi = a["small"]
    llo, lhi = a["large"]
    d = lhi - llo
    items = [
        spec("lg_a0", "loop gain T = OUT/ERR at DC (dB)", "dc_gain_db", lg, min=0, output="OUT", input="ERR",
             analysis=AC),
        spec("lg_fu", "loop-gain unity frequency (Hz)", "unity_gain_freq_hz", lg, min=0, output="OUT",
             input="ERR", analysis=AC),
        spec("lg_pm", "loop-gain phase margin (deg)", "phase_margin_deg", lg, min=0, output="OUT", input="ERR",
             analysis=AC),
        spec("cl_pk", "closed-loop follower peaking (dB)", "pk", lg, max=100, analysis=AC,
             meas=".meas ac pk MAX vdb(OUT)"),
        spec("off", "follower offset v(INN) - v(INP) at VCM (V)", "voff", off, min=-1, max=1,
             analysis={"type": "dc", "source": "Vcm", "start": a["vcm"] - 0.01, "stop": a["vcm"] + 0.01,
                       "step": 0.01},
             meas=f".meas dc voff FIND par('v({'INN' if a['inn'] else 'OUT'})-v(INP)') AT={a['vcm']}"),
        spec("idd", "supply current incl. IBIAS (A)", "-idd", off, min=0,
             analysis={"type": "tran", "step": "1n", "stop": "200n"},
             meas=".meas tran idd AVG i(Vdd) FROM=100n TO=200n"),
    ]
    devs = {"ota_5t": ["xm1", "xm2", "xm5", "xm3", "xm4"],
            "ota_miller": ["xm1", "xm2", "xm5", "xm3", "xm4", "xm6", "xm7"],
            "ota_fc": ["xm1", "xm2", "xmt", "xm3", "xm4", "xm5", "xm6", "xm7", "xm8", "xm9", "xm10"],
            "vbuf": ["xm1", "xm2", "xm5", "xm3", "xm4", "xm6", "xm7"]}[key]
    for dv in devs:
        items.append(spec(f"gm_{dv}", f"{dv} gm (S)", f"x1.{dv}.gm", off, min=0, analysis=OP))
        items.append(spec(f"sat_{dv}", f"{dv} vds - vdsat (V)", f"x1.{dv}.vds_minus_vdsat", off, min=0,
                          analysis=OP))
    if a["inn"]:
        items.append(spec("acm", "common-mode gain at 10 Hz (dB)", "acm", cm, max=100, analysis=AC20,
                          meas=".meas ac acm FIND vdb(OUT) AT=10"))
    items += [
        spec("aps", "closed-loop supply gain at 10 Hz (dB) = -PSRR", "aps", ps, max=100, analysis=AC20,
             meas=".meas ac aps FIND vdb(OUT) AT=10"),
        spec("aps1m", "closed-loop supply gain at 1 MHz (dB)", "aps1m", ps, max=100, analysis=AC20,
             meas=".meas ac aps1m FIND vdb(OUT) AT=1e6"),
        spec("ov_up", "small-step overshoot, rising (fraction of the step)", "(vmx - vfu)/" + f"{hi - lo:g}", tr,
             max=10, analysis={"type": "tran", "step": "0.5n", "stop": "7u"},
             meas=[".meas tran vmx MAX v(OUT) FROM=0.5u TO=1.5u", ".meas tran vfu FIND v(OUT) AT=1.49u"]),
        spec("ov_dn", "small-step overshoot, falling (fraction)", "(vfd - vmn)/" + f"{hi - lo:g}", tr,
             max=10, analysis={"type": "tran", "step": "0.5n", "stop": "7u"},
             meas=[".meas tran vmn MIN v(OUT) FROM=1.5u TO=2.5u", ".meas tran vfd FIND v(OUT) AT=2.49u"]),
        spec("sr_up", "slew rate rising 20..80 % (V/s)", f"{0.6 * d:g}/tsr", tr, min=0,
             analysis={"type": "tran", "step": "0.5n", "stop": "7u"},
             meas=f".meas tran tsr TRIG v(OUT) VAL={llo + 0.2 * d:g} RISE=1 TD=2.9u "
                  f"TARG v(OUT) VAL={llo + 0.8 * d:g} RISE=1 TD=2.9u"),
        spec("sr_dn", "slew rate falling 80..20 % (V/s)", f"{0.6 * d:g}/tsf", tr, min=0,
             analysis={"type": "tran", "step": "0.5n", "stop": "7u"},
             meas=f".meas tran tsf TRIG v(OUT) VAL={llo + 0.8 * d:g} FALL=1 TD=4.9u "
                  f"TARG v(OUT) VAL={llo + 0.2 * d:g} FALL=1 TD=4.9u"),
        spec("lov_up", "large-step overshoot rising (V)", "lvmx - lvfu", tr, max=10,
             analysis={"type": "tran", "step": "0.5n", "stop": "7u"},
             meas=[".meas tran lvmx MAX v(OUT) FROM=3u TO=5u", ".meas tran lvfu FIND v(OUT) AT=4.99u"]),
        spec("lov_dn", "large-step undershoot falling (V)", "lvfd - lvmn", tr, max=10,
             analysis={"type": "tran", "step": "0.5n", "stop": "7u"},
             meas=[".meas tran lvmn MIN v(OUT) FROM=5u TO=7u", ".meas tran lvfd FIND v(OUT) AT=6.99u"]),
    ]
    if key == "ota_fc":   # cross-check of the offset on the ana-sig AC testbench (DC loop via 1 GH + Vsh)
        items.append(spec("off_x", "offset on tb_ana_ota_fc: v(INN) - v(INP) (V)", "v(INN) - 0.5",
                          "tb_ana_ota_fc", min=-1, max=1, analysis=OP))
    if key == "ota_miller":
        items.append(spec("off_x", "offset on tb_ana_ota_miller: v(INN) - v(INP) (V)", "v(INN) - 0.9",
                          "tb_ana_ota_miller", min=-1, max=1, analysis=OP))
    if a["en"]:
        pd = f"{pre}_pd"
        tr2 = {"type": "tran", "step": "1n", "stop": "200n"}
        items += [
            spec("pd_idd", "EN=0: VDD current (A)", "-pidd", pd, max=1, analysis=tr2,
                 meas=".meas tran pidd AVG i(Vdd) FROM=100n TO=200n"),
            spec("pd_iss", "EN=0: VSS current (A)", "piss", pd, max=1, analysis=tr2,
                 meas=".meas tran piss AVG i(Vss) FROM=100n TO=200n"),
            spec("pd_ib", "EN=0: bias source current (A)", "-pib", pd, max=1, analysis=tr2,
                 meas=".meas tran pib AVG i(Vddb) FROM=100n TO=200n"),
            spec("pd_vib", "EN=0: IBIAS node (V)", "v(IBIAS)", pd, max=2, analysis=OP),
            spec("pd_vo1", "EN=0: o1 (V)", "v(x1.o1)", pd, max=2, analysis=OP),
            spec("pd_vnb", "EN=0: nb (V)", "v(x1.nb)", pd, max=2, analysis=OP),
            spec("pd_vtail", "EN=0: tail (V)", "v(x1.tail)", pd, max=2, analysis=OP),
            spec("pd_vout", "EN=0: OUT (V)", "v(OUT)", pd, max=2, analysis=OP),
        ]
        for dv in ("xm5", "xm6", "xm7", "xm8", "xm1", "xm3"):
            items.append(spec(f"pd_id_{dv}", f"EN=0: {dv} id (A)", f"x1.{dv}.id", pd, max=1, analysis=OP))
    doc = {"version": 1, "notes": f"vrf-amps verification specs for {a['cell']} (loose limits: read the values).",
           "ports": {}, "items": items}
    write_cell_file(LIB, lg, ".intent.yaml", yaml.safe_dump(doc, sort_keys=False, width=110))


if __name__ == "__main__":
    for k in (sys.argv[1:] or list(AMPS)):
        gen(k)
        print("generated", k)
