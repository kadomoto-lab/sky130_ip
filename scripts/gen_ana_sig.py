"""ana-sig generator: SKY130 analog signal-path cells of sky130_ana_ip, their symbols, intents and testbenches.

    pixi run python ~/undine-projects/sky130_ip/scripts/gen_ana_sig.py [cell ...]     # default: all

Each cell function writes <cell>/<cell>.sch, .sym, .intent.yaml and its tb_ana_<cell>*/ testbenches (cell folders).
"""
from __future__ import annotations

import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from gen_ana_sig_lib import (AC, CELLS, LIB, Sch, Tb, cell, finish, inv, make, nand2, nor2,  # noqa: E402,F401
                             pmos_bias_src, spec)


def ota_ac_tb(tb, dut, ports_map, vcm="0.9", cl="1p", extra=None, vout=None):
    """Open-loop AC testbench: DC loop closed through 1 GH, AC drive on INP, INN AC-grounded by 1 F.
    vout: the output's DC level when it differs from vcm (a level shift in the loop)."""
    t = Tb(tb)
    t.vsrc("Vdd", "VDD", "0", "1.8")
    t.isrc("Ib", "VDD", "IBIAS", "10u")
    t.vsrc("Vin", "INP", "0", f"DC {vcm} AC 1")
    if vout is None:
        t.ind("Lfb", "OUT", "INN", "1G")
    else:
        t.ind("Lfb", "OUT", "fb", "1G")
        t.vsrc("Vsh", "fb", "INN", f"{float(vout) - float(vcm):.4g}")
    t.cap("Cfb", "INN", "0", "1")
    t.cap("CL", "OUT", "0", cl)
    for k, (p, m, v) in (extra or {}).items():
        t.vsrc(k, p, m, v)
    t.dut(dut, "x1", ports_map)
    t.code("s1", ".ac dec 20 1 1G\n.save all")
    t.write()


def follower_tbs(cell_, pm, vcm, cl, vout=None, rl=None, inn=True, en=False):
    """Closed-loop checks used by the amplifier specs (rev. 3, after the vrf-amps review).

    tb_<cell>_fl: the real unity-gain follower (vout: a B source shifts INN by vout - vcm at DC only, AC INN = OUT).
      An E source gives ERR = V(INP) - V(INN), so dc_gain_db / unity_gain_freq_hz with output=OUT input=ERR is the
      loop gain T = OUT / ERR (it includes the CM gain: a gain-based CM-range check). Vcm (net VCMDC) sets the input
      level; op analyses give the offset v(INN) - v(INP) (with check_specs mismatch: its sigma) and vds - vdsat.
    tb_<cell>_cmg (inn only): INN follows OUT at DC through 1 G, follows INP at AC through 1 F: V(OUT) / V(INP)
      at low frequency is the common-mode gain."""
    def base(name):
        t = Tb(name)
        t.vsrc("Vdd", "VDD", "0", "1.8")
        t.isrc("Ib", "VDD", "IBIAS", "10u")
        t.vsrc("Vcm", "VCMDC", "0", str(vcm))
        t.cap("CL", "OUT", "0", cl)
        if rl:
            t.res("RL", "OUT", "0", rl)
        return t
    pins = dict(pm)
    t = base(f"tb_{cell_}_fl")
    t.vsrc("Vin", pins["INP" if inn else "VIN"], "VCMDC", "DC 0 AC 1")
    if inn:
        if vout is None:
            t.res("Rsh", "OUT", "INN", "1m")
        else:
            t.bsrc("Bsh", "INN", "0", f"V(OUT) - {vout} + V(VCMDC)")
        t.inst("devices/vcvs.sym", "Eerr", {"p": "ERR", "m": "0", "cp": "INP", "cm": "INN"}, value="1")
    else:
        t.inst("devices/vcvs.sym", "Eerr", {"p": "ERR", "m": "0", "cp": "VIN", "cm": "OUT"}, value="1")
    t.dut(cell_, "x1", pins)
    t.code("s1", ".ac dec 50 1 1G\n.save all")
    t.write()
    if inn:
        t = base(f"tb_{cell_}_cmg")
        t.vsrc("Vin", "INP", "VCMDC", "DC 0 AC 1")
        if vout is None:
            t.res("Rfb", "OUT", "INN", "1G")
        else:
            t.bsrc("Bsh", "fbs", "0", f"V(OUT) - {vout} + V(VCMDC)")
            t.res("Rfb", "fbs", "INN", "1G")
        t.cap("Cfb", "INN", "INP", "1")
        t.dut(cell_, "x1", pins)
        t.code("s1", ".ac dec 20 1 1G\n.save all")
        t.write()


def fl_specs(cell_, sid, text, kind, vcm=None, lim=None, dev=None, node="INN", **kw):
    """Spec items on tb_<cell>_fl / _cmg. kind: lg (loop gain dB), fu (loop-gain unity freq), sat (dev vds-vdsat),
    off (v(node) - v(VCMDC): input offset; node INN, or OUT for a buffer), acm (CM gain at 10 Hz, dB)."""
    tb = f"tb_{cell_}_fl"
    cond = {"conditions": {f"{tb}/Vcm.value": [str(vcm)]}} if vcm is not None else {}
    OPA = {"type": "op"}
    AC50 = {"type": "ac", "sweep": "dec", "points": 50, "fstart": 1, "fstop": "1G"}
    if kind == "lg":
        return spec(sid, text, "dc_gain_db", tb, min=lim, output="OUT", input="ERR", analysis=AC50, **cond, **kw)
    if kind == "fu":
        return spec(sid, text, "unity_gain_freq_hz", tb, min=lim, output="OUT", input="ERR", analysis=AC50,
                    **cond, **kw)
    if kind == "sat":
        return spec(sid, text, f"x1.{dev}.vds_minus_vdsat", tb, min=lim, analysis=OPA, **cond, **kw)
    if kind == "off":
        return spec(sid, text, f"v({node}) - v(VCMDC)", tb, min=-lim, max=lim, analysis=OPA, **cond, **kw)
    if kind == "acm":
        tbc = f"tb_{cell_}_cmg"
        c2 = {"conditions": {f"{tbc}/Vcm.value": [str(vcm)]}} if vcm is not None else {}
        return spec(sid, text, "acm", tbc, max=lim, analysis=AC, meas=".meas ac acm FIND vdb(OUT) AT=10", **c2, **kw)
    raise ValueError(kind)


# --------------------------------------------------------------------------------------------- 5T OTA
# rev. 3 (after the vrf-amps review): wide std-Vt pair W48 L1.5 (weak inversion: low Vgs), LVT pMOS mirror W16 L2,
# tail W32 L2 (was std-Vt W8 L1 pair, W12 L1.5 mirror, tail W4 L1): the tail keeps its headroom down to VCM 0.7 V and
# the CM range is now specified by the follower loop gain at its ends (s5/s6), not by the static follower error.
OT5 = dict(w5=32, l5=2, w1=48, l1=1.5, m1="nfet_01v8", w3=16, l3=2, m3="pfet_01v8_lvt")


@cell
def gen_ana_ota_5t():
    P = {"VDD": ("iopin", "supply", "N"), "INP": ("ipin", "signal_in", "W"), "INN": ("ipin", "signal_in", "W"),
         "IBIAS": ("ipin", "bias_in", "W"), "OUT": ("opin", "signal_out", "E"), "VSS": ("iopin", "ground", "S")}
    s = make("ana_ota_5t", P)
    o = OT5
    s.nfet("M5D", d="IBIAS", g="IBIAS", s="VSS", W=o["w5"] / 2, L=o["l5"])
    s.nfet("M5", d="tail", g="IBIAS", s="VSS", W=o["w5"], L=o["l5"])
    s.nfet("M1", d="x", g="INP", s="tail", W=o["w1"], L=o["l1"], model=o["m1"])
    s.nfet("M2", d="OUT", g="INN", s="tail", W=o["w1"], L=o["l1"], model=o["m1"])
    s.pfet("M3", d="x", g="x", s="VDD", W=o["w3"], L=o["l3"], model=o["m3"])
    s.pfet("M4", d="OUT", g="x", s="VDD", W=o["w3"], L=o["l3"], model=o["m3"])
    tb = "tb_ana_ota_5t"
    c = "ana_ota_5t"
    notes = ("Five-transistor OTA, nMOS input pair, pMOS current-mirror load, single-ended output.\n"
             "Bias: IBIAS takes 10 uA sunk into the cell (from a pMOS current source / VDD); the tail is 2 x IBIAS "
             "(20 uA). Supply 1.8 V. Intended for loads of ~1 pF (specs at 1 pF); larger loads lower the UGBW "
             "and raise the phase margin (dominant output pole).\n"
             "Input common-mode range 0.7 .. 1.4 V (all corners, -40..125 C): the follower loop gain stays >= 36 dB "
             "(>= 35 dB at 1.4 V), i.e. follower gain error < ~1.8 %; the tail M5 is saturated from 0.75 V. Below "
             "0.7 V the tail drops into triode and the loop gain and bandwidth fall (~30 dB and ~7 MHz at 0.6 V, "
             "ss -40 C); do not use it below ~0.65 V.\n"
             "Offset: systematic < 4 mV; random (Monte Carlo, tt, 40 runs) sigma 1.6 mV. CM gain <= -22 dB.\n"
             "Specs s5..s11 use tb_ana_ota_5t_fl (real follower, loop gain T = OUT/ERR) and tb_ana_ota_5t_cmg.")
    items = [
        spec("s1", "Open-loop DC gain at least 40 dB (1 pF load, VCM 0.9 V)", "dc_gain_db", tb, min=40,
             output="OUT", analysis=AC),
        spec("s2", "Unity-gain bandwidth at least 15 MHz with 1 pF", "unity_gain_freq_hz", tb, min=15e6,
             output="OUT", analysis=AC),
        spec("s3", "Phase margin at least 60 deg with 1 pF", "phase_margin_deg", tb, min=60, output="OUT",
             analysis=AC),
        spec("s4", "Supply current (incl. the 10 uA IBIAS) at most 40 uA", "-idd", tb, max=40e-6,
             analysis={"type": "tran", "step": "1n", "stop": "200n"},
             meas=".meas tran idd AVG i(Vdd) FROM=100n TO=200n"),
        fl_specs(c, "s5", "CM range low end: follower loop gain T = OUT/ERR at least 36 dB at VCM 0.7 V (1 pF)", "lg",
                 vcm=0.7, lim=36),
        fl_specs(c, "s6", "CM range high end: follower loop gain at least 35 dB at VCM 1.4 V", "lg", vcm=1.4, lim=35),
        fl_specs(c, "s7", "Tail M5 saturated (vds - vdsat >= 0) at VCM 0.75 V", "sat", vcm=0.75, lim=0, dev="xm5"),
        fl_specs(c, "s8", "Input device M1 saturated with >= 0.1 V margin at VCM 1.4 V", "sat", vcm=1.4, lim=0.1,
                 dev="xm1"),
        fl_specs(c, "s9", "Follower loop-gain unity frequency at least 15 MHz at VCM 0.7 V (1 pF)", "fu", vcm=0.7,
                 lim=15e6),
        fl_specs(c, "s10", "Follower input offset v(INN) - v(INP) within +-8 mV at VCM 0.9 V (systematic < 4 mV; "
                 "run check_specs with mismatch: sigma ~1.6 mV, so the limit is ~4 sigma from the mean)", "off",
                 lim=8e-3),
        fl_specs(c, "s11", "Common-mode gain at 10 Hz at most -20 dB (VCM 0.9 V)", "acm", lim=-20),
    ]
    finish(s, P, notes, items)
    pm = {"VDD": "VDD", "INP": "INP", "INN": "INN", "IBIAS": "IBIAS", "OUT": "OUT", "VSS": "0"}
    ota_ac_tb(tb, "ana_ota_5t", pm)
    follower_tbs(c, pm, 0.9, "1p")


# --------------------------------------------------------------------------------------------- Miller op-amp
@cell
def gen_ana_ota_miller():
    P = {"VDD": ("iopin", "supply", "N"), "INP": ("ipin", "signal_in", "W"), "INN": ("ipin", "signal_in", "W"),
         "IBIAS": ("ipin", "bias_in", "W"), "EN": ("ipin", "signal_in", "W"), "OUT": ("opin", "signal_out", "E"),
         "VSS": ("iopin", "ground", "S")}
    s = make("ana_ota_miller", P)
    # bias and enable
    inv(s, "XI1", "EN", "ENB")
    s.nfet("M8", d="IBIAS", g="nb", s="VSS", W=MIL["w8"], L=1)  # bias diode (closed by M9)
    s.nfet("M9", d="IBIAS", g="EN", s="nb", W=1, L=0.15)
    s.nfet("M10", d="nb", g="ENB", s="VSS", W=0.42, L=0.15)
    # first stage
    s.nfet("M5", d="tail", g="nb", s="VSS", W=2 * MIL["w8"], L=1)
    s.nfet("M1", d="x", g="INN", s="tail", W=MIL["w1"], L=MIL["l1"], model=MIL["m1"])
    s.nfet("M2", d="o1", g="INP", s="tail", W=MIL["w1"], L=MIL["l1"], model=MIL["m1"])
    s.pfet("M3", d="x", g="x", s="VDD", W=MIL["w3"], L=MIL["l3"], model=MIL["m3"])
    s.pfet("M4", d="o1", g="x", s="VDD", W=MIL["w3"], L=MIL["l3"], model=MIL["m3"])
    s.pfet("M11", d="o1", g="EN", s="VDD", W=0.42, L=0.15)      # off: second stage gate to VDD
    # second stage
    s.pfet("M6", d="OUT", g="o1", s="VDD", W=MIL["w6"], L=MIL["l6"], model=MIL["m3"])
    s.nfet("M7", d="OUT", g="nb", s="VSS", W=MIL["r7"] * MIL["w8"], L=1)
    s.inst("sky130_fd_pr/res_high_po_0p35.sym", "RZ", {"P": "o1", "M": "cz", "B": "VSS"},
           L=MIL["lrz"], model="res_high_po_0p35", spiceprefix="X", mult="1")
    s.inst("sky130_fd_pr/cap_mim_m3_1.sym", "CC", {"c0": "cz", "c1": "OUT"},
           W=MIL["wc"], L=MIL["wc"], MF="1", model="cap_mim_m3_1", spiceprefix="X")
    tb, tbpd, tbst, tbsw = ("tb_ana_ota_miller", "tb_ana_ota_miller_pd", "tb_ana_ota_miller_step",
                            "tb_ana_ota_miller_swing")
    notes = ("Two-stage Miller-compensated op-amp: nMOS input pair with pMOS mirror load, pMOS common-source second "
             "stage, Miller capacitor (MIM, ~1.6 pF) with a poly nulling resistor.\n"
             "Bias: IBIAS takes 10 uA sunk into the cell (from a pMOS current source). Tail 20 uA, output stage "
             "80 uA. Supply 1.8 V. EN = 1 operates; EN = 0 powers down (bias line grounded, second stage off, "
             "OUT high impedance, IBIAS node released so the external source saturates).\n"
             "Specs at CL = 5 pF (also stable at 2 pF), VCM = 0.9 V; output swing ~0.2 .. 1.6 V.\n"
             "Rev. 3 (after the vrf-amps review): LVT nMOS pair W8 L1, LVT pMOS mirror W18 L3 and LVT second stage, "
             "bias devices at W/L 8 (low Vdsat). Input CM range 0.7 .. 1.3 V (all corners, -40..125 C): the real "
             "follower loop gain T = OUT/ERR is >= 45 dB at 0.7 V, >= 70 dB at 0.9 V, >= 60 dB at 1.3 V, and the "
             "tail is saturated from 0.75 V. The CM gain is about 0..+3 dB (CMRR ~ the open-loop gain, >= 65 dB), "
             "so the follower loop gain is set by s10, not by s1 alone.\n"
             "Offset: systematic < 1 mV; random (Monte Carlo, tt, 40 runs) sigma 2.7 mV (was 5.8 mV with the "
             "W4 L0.5 pair and W6 L1 mirror; the LVT pMOS mirror dominates).")
    stepan = {"type": "tran", "step": "1n", "stop": "2u"}
    items = [
        spec("s1", "Open-loop DC gain at least 60 dB (5 pF, VCM 0.9 V)", "dc_gain_db", tb, min=60, output="OUT",
             analysis=AC),
        spec("s2", "Unity-gain bandwidth at least 10 MHz with 5 pF", "unity_gain_freq_hz", tb, min=10e6,
             output="OUT", analysis=AC),
        spec("s3", "Phase margin at least 55 deg with 5 pF", "phase_margin_deg", tb, min=55, output="OUT",
             analysis=AC),
        spec("s4", "Phase margin at least 55 deg with 2 pF", "phase_margin_deg", tb, min=55, output="OUT",
             analysis=AC, conditions={"tb_ana_ota_miller/CL.value": ["2p"]}),
        spec("s5", "Supply current when enabled (incl. 10 uA IBIAS) at most 160 uA", "-idd", tb, max=160e-6,
             analysis={"type": "tran", "step": "1n", "stop": "200n"},
             meas=".meas tran idd AVG i(Vdd) FROM=100n TO=200n"),
        spec("s6", "Supply current of the cell when EN = 0 at most 100 nA", "-idd", tbpd, max=100e-9,
             analysis={"type": "tran", "step": "1n", "stop": "200n"},
             meas=".meas tran idd AVG i(Vdd) FROM=100n TO=200n"),
        spec("s7", "Unity-gain follower, 0.5 V step (0.7 -> 1.2 V, 5 pF): settles to 1 % (5 mV) within 300 ns", "tset",
             tbst, max=300e-9, analysis=stepan, measure_note=None) ,
    ]
    items[-1]["spec"].pop("measure_note")
    items[-1]["spec"]["measure"] = "settle(v(OUT), tol=5m, from=1u, to=2u)"
    swan = {"type": "dc", "source": "Vin", "start": 0, "stop": 1.8, "step": 0.01}
    items.append(spec("s8", "Output swing low: inverting gain -1 (100 k / 100 k, 5 pF), OUT within 10 mV of 0.2 V",
                      "vo_lo", tbsw, min=0.19, max=0.21, analysis=swan, meas=".meas dc vo_lo FIND v(OUT) AT=1.6"))
    items.append(spec("s9", "Output swing high: OUT within 10 mV of 1.6 V", "vo_hi", tbsw, min=1.59, max=1.61,
                      analysis=swan, meas=".meas dc vo_hi FIND v(OUT) AT=0.2"))
    c = "ana_ota_miller"
    items += [
        fl_specs(c, "s10", "Real follower loop gain T = OUT/ERR (includes the CM gain) at least 70 dB at VCM 0.9 V "
                 "(5 pF)", "lg", lim=70),
        fl_specs(c, "s11", "CM range low end: follower loop gain at least 45 dB at VCM 0.7 V", "lg", vcm=0.7, lim=45),
        fl_specs(c, "s12", "CM range high end: follower loop gain at least 60 dB at VCM 1.3 V", "lg", vcm=1.3,
                 lim=60),
        fl_specs(c, "s13", "Tail M5 saturated (vds - vdsat >= 0) at VCM 0.75 V", "sat", vcm=0.75, lim=0, dev="xm5"),
        fl_specs(c, "s14", "Follower input offset v(INN) - v(INP) within +-10 mV at VCM 0.9 V (systematic < 1 mV; "
                 "run check_specs with mismatch: sigma ~2.7 mV, so the limit is ~3.7 sigma)", "off", lim=10e-3),
        fl_specs(c, "s15", "Common-mode gain at 10 Hz at most +6 dB (VCM 0.9 V; with s1 >= 60 dB a CMRR of at "
                 "least ~55 dB, typically ~70 dB)", "acm", lim=6),
    ]
    finish(s, P, notes, items)
    pm = {"VDD": "VDD", "INP": "INP", "INN": "INN", "IBIAS": "IBIAS", "EN": "VDD", "OUT": "OUT", "VSS": "0"}
    ota_ac_tb(tb, "ana_ota_miller", pm, cl="5p")
    follower_tbs(c, pm, 0.9, "5p")
    t = Tb(tbpd)
    t.vsrc("Vdd", "VDD", "0", "1.8")
    t.vsrc("Vdd2", "VDDB", "0", "1.8")
    pmos_bias_src(t, "B", "IBIAS", "VDDB")
    t.vsrc("Vin", "INP", "0", "0.9")
    t.cap("CL", "OUT", "0", "5p")
    t.dut("ana_ota_miller", "x1", {**pm, "INN": "OUT", "EN": "0"})
    t.code("s1", ".tran 1n 200n\n.save all")
    t.write()
    t = Tb(tbst)
    t.vsrc("Vdd", "VDD", "0", "1.8")
    t.isrc("Ib", "VDD", "IBIAS", "10u")
    t.vsrc("Vin", "INP", "0", "PWL(0 0.7 1u 0.7 1.002u 1.2 2u 1.2)")
    t.cap("CL", "OUT", "0", "5p")
    t.dut("ana_ota_miller", "x1", {**pm, "INN": "OUT"})
    t.code("s1", ".tran 1n 2u\n.save all")
    t.write()
    t = Tb(tbsw)
    t.vsrc("Vdd", "VDD", "0", "1.8")
    t.isrc("Ib", "VDD", "IBIAS", "10u")
    t.vsrc("Vcm", "INP", "0", "0.9")
    t.vsrc("Vin", "VIN", "0", "0.9")
    t.res("Rin", "VIN", "INN", "100k")
    t.res("Rf", "INN", "OUT", "100k")
    t.cap("CL", "OUT", "0", "5p")
    t.dut("ana_ota_miller", "x1", pm)
    t.code("s1", ".dc Vin 0 1.8 0.01\n.save all")
    t.write()



# --------------------------------------------------------------------------------------------- folded cascode
# rev. 3 (after the vrf-amps review): pair W64 L2 (was W16 L0.5), sinks / IBIAS mirror and pMOS mirror at L2 (was L1)
FC = dict(wi=64, li=2, wn=5, ln=2, wnc=8, wp=8, lp=2, wpc=16)


@cell
def gen_ana_ota_fc():
    P = {"VDD": ("iopin", "supply", "N"), "INP": ("ipin", "signal_in", "W"), "INN": ("ipin", "signal_in", "W"),
         "IBIAS": ("ipin", "bias_in", "W"), "OUT": ("opin", "signal_out", "E"), "VSS": ("iopin", "ground", "S")}
    s = make("ana_ota_fc", P)
    # bias network from IBIAS (10 uA sunk)
    s.nfet("MB0", d="IBIAS", g="IBIAS", s="VSS", W=2 * FC["ln"], L=FC["ln"])  # nb = IBIAS node
    s.nfet("MB1", d="vbp", g="IBIAS", s="VSS", W=2 * FC["ln"], L=FC["ln"])    # 10 uA into the pMOS diode
    s.pfet("MB2", d="vbp", g="vbp", s="VDD", W=4, L=1)
    s.nfet("MB3", d="vbpc", g="IBIAS", s="VSS", W=2 * FC["ln"], L=FC["ln"])   # 10 uA into the weak pMOS diode
    s.pfet("MB4", d="vbpc", g="vbpc", s="VDD", W=1, L=1)
    s.pfet("MB5", d="vbnc", g="vbp", s="VDD", W=4, L=1)                  # 10 uA into the weak nMOS diode
    s.nfet("MB6", d="vbnc", g="vbnc", s="VSS", W=0.5, L=1)
    # input pair (LVT pMOS) and tail
    s.pfet("MT", d="tail", g="vbp", s="VDD", W=12, L=1)
    s.pfet("M1", d="fn", g="INP", s="tail", W=FC["wi"], L=FC["li"], model="pfet_01v8_lvt")
    s.pfet("M2", d="fp", g="INN", s="tail", W=FC["wi"], L=FC["li"], model="pfet_01v8_lvt")
    # folding sinks and nMOS cascodes
    s.nfet("M3", d="fn", g="IBIAS", s="VSS", W=FC["wn"] * FC["ln"], L=FC["ln"])
    s.nfet("M4", d="fp", g="IBIAS", s="VSS", W=FC["wn"] * FC["ln"], L=FC["ln"])
    s.nfet("M5", d="a", g="vbnc", s="fn", W=FC["wnc"], L=1)
    s.nfet("M6", d="OUT", g="vbnc", s="fp", W=FC["wnc"], L=1)
    # low-voltage cascode pMOS mirror on top
    s.pfet("M7", d="pa", g="a", s="VDD", W=FC["wp"] * FC["lp"], L=FC["lp"])
    s.pfet("M8", d="pb", g="a", s="VDD", W=FC["wp"] * FC["lp"], L=FC["lp"])
    s.pfet("M9", d="a", g="vbpc", s="pa", W=FC["wpc"], L=1)
    s.pfet("M10", d="OUT", g="vbpc", s="pb", W=FC["wpc"], L=1)
    tb, tb0, tbcm = "tb_ana_ota_fc", "tb_ana_ota_fc_vcm0", "tb_ana_ota_fc_vcm08"
    notes = ("Folded-cascode OTA with an LVT pMOS input pair (input range includes ground), nMOS folding sinks with "
             "nMOS cascodes, low-voltage cascode pMOS mirror load; single-ended output.\n"
             "Bias: IBIAS takes 10 uA sunk into the cell (from a pMOS source); the cascode biases are generated "
             "inside. Tail 30 uA, folding sinks 25 uA, output branches 10 uA each; supply 1.8 V. Specs at CL = 2 pF.\n"
             "Input CM range: -0.1 V .. 0.8 V (all corners, -40..125 C): the loop gain (OUT/ERR, output held at 0.9 V) "
             "stays >= 55 dB and the input pair stays saturated at -0.1 V (s7..s9). Output swing ~0.35 .. 1.45 V.\n"
             "Rev. 3 (after the vrf-amps review): input pair W64 L2 (was W16 L0.5), folding sinks and their bias "
             "mirror at L2 (was L1), pMOS mirror W16 L2 (was W8 L1): the random offset sigma fell from 12.1 mV to "
             "3.1 mV (Monte Carlo, tt, 40 runs; the small LVT pMOS pair dominated); systematic offset < 0.3 mV. "
             "The pair's n-well stays on VDD: its body effect raises |Vt|, which helps the low end of the CM range "
             "(M1 saturated while VCM + |Vt| > the folding node); at the high end (0.8 V, ss -40 C) the tail "
             "source is at the edge of saturation, the loop gain still >= 60 dB.")
    items = [
        spec("s1", "Open-loop DC gain at least 60 dB (2 pF, VCM 0.5 V, OUT 0.9 V)", "dc_gain_db", tb, min=60,
             output="OUT", analysis=AC),
        spec("s2", "Unity-gain bandwidth at least 10 MHz with 2 pF", "unity_gain_freq_hz", tb, min=10e6,
             output="OUT", analysis=AC),
        spec("s3", "Phase margin at least 60 deg with 2 pF", "phase_margin_deg", tb, min=60, output="OUT",
             analysis=AC),
        spec("s4", "DC gain at least 55 dB with the inputs at ground (VCM 0 V, OUT 0.9 V)", "dc_gain_db", tb0,
             min=55, output="OUT", analysis=AC),
        spec("s5", "Supply current (incl. the 10 uA IBIAS) at most 100 uA", "-idd", tb, max=100e-6,
             analysis={"type": "tran", "step": "1n", "stop": "200n"},
             meas=".meas tran idd AVG i(Vdd) FROM=100n TO=200n"),
        spec("s6", "DC gain at least 55 dB at the top of the input range (VCM 0.8 V, OUT 0.9 V)", "dc_gain_db",
             tbcm, min=55, output="OUT", analysis=AC),
    ]
    c = "ana_ota_fc"
    items += [
        fl_specs(c, "s7", "CM range low end: loop gain T = OUT/ERR (unity feedback, OUT held at 0.9 V by a DC level "
                 "shift) at least 55 dB at VCM -0.1 V", "lg", vcm=-0.1, lim=55),
        fl_specs(c, "s8", "Input pair M1 saturated with >= 30 mV margin at VCM -0.1 V", "sat", vcm=-0.1, lim=0.03,
                 dev="xm1"),
        fl_specs(c, "s9", "CM range high end: loop gain at least 55 dB at VCM 0.8 V", "lg", vcm=0.8, lim=55),
        fl_specs(c, "s10", "Input offset v(INN) - v(INP) within +-12 mV at VCM 0.5 V (systematic < 0.3 mV; run "
                 "check_specs with mismatch: sigma ~3.1 mV, so the limit is ~3.7 sigma)", "off", lim=12e-3),
        fl_specs(c, "s11", "Common-mode gain at 10 Hz at most -10 dB (VCM 0.5 V)", "acm", lim=-10),
    ]
    finish(s, P, notes, items)
    pm = {"VDD": "VDD", "INP": "INP", "INN": "INN", "IBIAS": "IBIAS", "OUT": "OUT", "VSS": "0"}
    ota_ac_tb(tb, "ana_ota_fc", pm, vcm="0.5", cl="2p", vout="0.9")
    ota_ac_tb(tb0, "ana_ota_fc", pm, vcm="0", cl="2p", vout="0.9")
    ota_ac_tb(tbcm, "ana_ota_fc", pm, vcm="0.8", cl="2p", vout="0.9001")
    follower_tbs("ana_ota_fc", pm, 0.5, "2p", vout=0.9)


# --------------------------------------------------------------------------------------------- unity-gain buffer
# rev. 3 (after the vrf-amps review): see the notes of gen_ana_vbuf. w1, w3, w6, w8 are total widths. The devices are
# drawn with the fingers of the layout (W = finger width, mult = fingers): the models depend on the finger width.
VB = dict(w1=24, l1=1, w3=24, l3=2, w6=240, l6=1, w8=8, lrz=3, wc=40)


@cell
def gen_ana_vbuf():
    P = {"VDD": ("iopin", "supply", "N"), "VIN": ("ipin", "signal_in", "W"), "IBIAS": ("ipin", "bias_in", "W"),
         "OUT": ("opin", "signal_out", "E"), "VSS": ("iopin", "ground", "S")}
    s = make("ana_vbuf", P)
    s.nfet("M8", d="IBIAS", g="IBIAS", s="VSS", W=VB["w8"], L=1)
    s.nfet("M5", d="tail", g="IBIAS", s="VSS", W=VB["w8"], L=1, mult=2)
    s.nfet("M1", d="x", g="OUT", s="tail", W=VB["w1"] // 4, L=VB["l1"], mult=4, model="nfet_01v8_lvt")
    s.nfet("M2", d="o1", g="VIN", s="tail", W=VB["w1"] // 4, L=VB["l1"], mult=4, model="nfet_01v8_lvt")
    s.pfet("M3", d="x", g="x", s="VDD", W=VB["w3"] // 4, L=VB["l3"], mult=4, model="pfet_01v8_lvt")
    s.pfet("M4", d="o1", g="x", s="VDD", W=VB["w3"] // 4, L=VB["l3"], mult=4, model="pfet_01v8_lvt")
    s.pfet("M6", d="OUT", g="o1", s="VDD", W=VB["w6"] // 12, L=VB["l6"], mult=12, model="pfet_01v8_lvt")
    s.nfet("M7", d="OUT", g="IBIAS", s="VSS", W=VB["w8"], L=1, mult=10)
    s.inst("sky130_fd_pr/res_high_po_0p35.sym", "RZ", {"P": "o1", "M": "cz", "B": "VSS"},
           L=VB["lrz"], model="res_high_po_0p35", spiceprefix="X", mult="1")
    s.inst("sky130_fd_pr/cap_mim_m3_1.sym", "CC", {"c0": "cz", "c1": "OUT"},
           W=VB["wc"], L=VB["wc"], MF="1", model="cap_mim_m3_1", spiceprefix="X")
    tb, tbol, tbst = "tb_ana_vbuf", "tb_ana_vbuf_ol", "tb_ana_vbuf_step"
    notes = ("Unity-gain voltage buffer: two-stage Miller op-amp (LVT nMOS input pair, pMOS common-source output "
             "stage that sources the load current, 100 uA class-A nMOS sink) wired as a follower inside the cell.\n"
             "Bias: IBIAS takes 10 uA sunk into the cell (from a pMOS source). Supply 1.8 V, quiescent 126 uA "
             "(tt 27 C; 122 .. 129 uA over tt/ss/ff, -40..125 C).\n"
             "Load: designed for 10 kOhm || 10 pF to VSS (the pMOS stage sources up to ~0.5 mA). Input / output "
             "range 0.6 .. 1.5 V (all corners, -40..125 C, 10 k || 10 pF): the loop gain stays >= 40 dB, i.e. "
             "incremental gain within 1 % of unity, and the output device M6 stays saturated (s9..s12). At 0.5 V "
             "the tail is in triode: loop gain ~35 dB (gain ~2 % low) and ~3 MHz loop bandwidth at ss -40 C; below "
             "that the error grows quickly.\n"
             "Rev. 3 (after the vrf-amps review): LVT pair W24 L1 (was W8), LVT mirror W24 L2 (was W12 L1), output "
             "pMOS W240 (was W120), bias devices W8 / W16 / W80 (was W2 / W4 / W20). Offset: systematic < 1.5 mV; "
             "random (Monte Carlo, tt, 120 runs) sigma 2.0 mV (was 3.9 mV).\n"
             "The devices are drawn with the fingers of the layout (M7 is 10 x W8, an exact 10:1 mirror of M8): the "
             "models depend on the finger width, so one wide device gives a different current.")
    dcan = {"type": "dc", "source": "Vin", "start": 0, "stop": 1.8, "step": 0.005}
    stepan = {"type": "tran", "step": "1n", "stop": "3u"}
    items = [
        spec("s1", "Systematic offset at VIN 0.9 V (10 k || 10 pF) within +-3 mV: |OUT - VIN|", "abs(voff)", tb,
             max=3e-3, analysis=dcan, meas=".meas dc voff FIND par('v(OUT)-v(VIN)') AT=0.9"),
        spec("s2", "Output swing low: follower error below 10 mV down to VIN 0.5 V", "abs(elo)", tb, max=0.01,
             analysis=dcan, meas=".meas dc elo FIND par('v(OUT)-v(VIN)') AT=0.5"),
        spec("s3", "Output swing high: follower error below 10 mV up to VIN 1.5 V", "abs(ehi)", tb, max=0.01,
             analysis=dcan, meas=".meas dc ehi FIND par('v(OUT)-v(VIN)') AT=1.5"),
        spec("s4", "Settling of a 0.6 -> 1.2 V step to 0.1 % (1.2 mV) within 1 us (10 k || 10 pF)",
             "settle(v(OUT), tol=1.2m, from=1u, to=2u)", tbst, max=1e-6, analysis=stepan),
        spec("s5", "Settling of a 1.2 -> 0.6 V step to 0.1 % within 1 us", "settle(v(OUT), tol=1.2m, from=2u, to=3u)",
             tbst, max=1e-6, analysis=stepan),
        spec("s6", "Closed-loop AC peaking at most 1.5 dB (10 k || 10 pF; phase margin > ~55 deg)", "pk", tbol,
             max=1.5, analysis=AC, meas=".meas ac pk MAX vdb(OUT)"),
        spec("s7", "Closed-loop -3 dB bandwidth at least 2 MHz (10 k || 10 pF)", "f_3db_hz", tbol, min=2e6,
             output="OUT", analysis=AC),
        spec("s8", "Quiescent supply current (without the load current; incl. 10 uA IBIAS) at most 200 uA",
             "-idd-irl", tbst, max=200e-6, analysis=stepan,
             meas=[".meas tran idd AVG i(Vdd) FROM=0.5u TO=0.9u", ".meas tran irl AVG i(Vrl) FROM=0.5u TO=0.9u"]),
    ]
    c = "ana_vbuf"
    items += [
        fl_specs(c, "s9", "Range low end: loop gain T = OUT/(VIN - OUT) at least 40 dB at VIN 0.6 V (10 k || 10 pF; "
                 "incremental gain within 1 %)", "lg", vcm=0.6, lim=40),
        fl_specs(c, "s10", "Range high end: loop gain at least 40 dB at VIN 1.5 V", "lg", vcm=1.5, lim=40),
        fl_specs(c, "s11", "Loop gain at least 55 dB at VIN 0.9 V", "lg", lim=55),
        fl_specs(c, "s12", "Output device M6 saturated with >= 20 mV margin at VIN 1.5 V (sourcing 150 uA into "
                 "10 k + the 100 uA sink)", "sat", vcm=1.5, lim=0.02, dev="xm6"),
        fl_specs(c, "s13", "Offset v(OUT) - v(VIN) within +-8 mV at VIN 0.9 V (systematic < 1.5 mV; run check_specs "
                 "with mismatch: sigma ~2.0 mV, so the limit is ~4 sigma)", "off", lim=8e-3, node="OUT"),
        fl_specs(c, "s14", "Tail M5 saturated (vds - vdsat >= 0) at VIN 0.7 V", "sat", vcm=0.7, lim=0, dev="xm5"),
    ]
    finish(s, P, notes, items)
    pm = {"VDD": "VDD", "VIN": "VIN", "IBIAS": "IBIAS", "OUT": "OUT", "VSS": "0"}
    follower_tbs(c, pm, 0.9, "10p", rl="10k", inn=False)
    for name, vin in ((tb, "0.9"), (tbst, "PWL(0 0.6 1u 0.6 1.005u 1.2 2u 1.2 2.005u 0.6 3u 0.6)"),
                      (tbol, "DC 0.9 AC 1")):
        t = Tb(name)
        t.vsrc("Vdd", "VDD", "0", "1.8")
        t.isrc("Ib", "VDD", "IBIAS", "10u")
        t.vsrc("Vin", "VIN", "0", vin)
        t.cap("CL", "OUT", "0", "10p")
        t.res("RL", "OUT", "OUTR" if name == tbst else "0", "10k")
        if name == tbst:          # the load current is measured by a 0 V source
            t.vsrc("Vrl", "OUTR", "0", "0")
        t.dut("ana_vbuf", "x1", pm)
        t.code("s1", {tb: ".dc Vin 0 1.8 0.005", tbst: ".tran 1n 3u", tbol: ".ac dec 20 1 1G"}[name] + "\n.save all")
        t.write()


# ana_comp_strongarm / ana_comp_hyst: moved to gen_ana_sig_comp.py (fix-logicsw, 2026-11-23; registered there with
# final_cell, imported via gen_ana_sig_sw). Do not re-add them here: an @cell copy here is ignored.

# rev. 3 (after the vrf-amps review): LVT pair W8 L1 (was std W4 L0.5), LVT mirror W18 L3 (was std W6 L1: high |Vt|
# put x at ~0.6 V and capped the CM range near 1.1 V; the larger area halves the offset sigma), LVT M6, bias devices
# W8 / W16 / W64 at L1 (was W2 / W4 / W20: lower Vdsat, tail saturated from VCM 0.75 V), output sink 80 uA.
MIL = dict(w1=8, l1=1, m1="nfet_01v8_lvt", w3=18, l3=3, m3="pfet_01v8_lvt", w6=60, l6=1, w8=8, r7=8, lrz=4, wc=28)

if __name__ == "__main__":
    import gen_ana_sig_sw  # noqa: F401  (registers its cells)
    import gen_ana_sig_dac  # noqa: F401
    import gen_ana_sig_pll  # noqa: F401
    want = sys.argv[1:] or list(CELLS)
    for c in want:
        CELLS[c]()
        print("wrote", c)
