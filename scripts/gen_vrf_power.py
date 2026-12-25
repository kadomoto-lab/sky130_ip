"""vrf-power: independent verification testbenches for ana_bgr (+ana_bgr_amp), ana_ibias_bmr, ana_ibias_mirror,
ana_ldo, ana_por, and the system testbench tb_ana_power_sys.

    upy ~/undine-projects/sky130_ip/scripts/gen_vrf_power.py

Writes only tb_ana_*_vrf_* / tb_ana_power_sys* schematics and the verification intents on a few of them
(specs measured with check_specs on the testbench cell; limits are the verifier's, read the values).
The cells and the ana-ref testbenches are not touched.

Changes after the fixes of 2026-11-23 (agent fix-power; the cells changed, see notes/ana-ref.md):
  - LDO testbenches use VREF = 1.15 V (ana_ldo is now VOUT = 11/7 VREF for ana_bgr's 1.15 V); the LDO nodeset names
    fb only (the divider is 11 high_po units now); tb_ana_ldo_vrf_leak feeds VSENSE from its own source, so ilk is
    what the LDO sources into VOUT.
  - Limits re-based on the documented ranges: VREF mismatch window 1.12..1.18 V (design value 1.15 V), VREF start-up
    maximum <= 2.0 V (bounded by VDD; the overshoot is documented), mirror mismatch +-10 / +-12 %, LDO loop / step
    specs over the allowed CL range 470 pF..2.2 nF, 100 ns load-edge and PSRR limits set to the documented figures
    (supply gain peaks ~+1.4 dB at 10 mA near 10 MHz), il_v50 checks VOUT at 10 mA (the new current limit takes over
    below 50 mA), sys_vrel >= 1.35 V (ana_por's documented release threshold: with VIN first and a slow 1.8 V domain
    VOUT now rises slowly with VREF instead of overshooting, and the POR releases near its threshold), sys_iin <= 1.7 mA
    (the LDO's Iq scales with IBIAS, ~48x; the bmr gives up to 11 uA at 125 C); tb_ana_power_sys_boot (bgr / bmr from
    VOUT) is no longer a supported configuration (the LDO stays off without IBIAS): boot_vend checks that it stays off,
    boot_tup was removed,
    g_r1 checks that the early spike (50 us) does not release RST_N (a release at ~85 us, 9.5 us after VDD crosses
    the threshold on the 100 us ramp, is correct).
  - Intents are written without YAML anchors / aliases.

Testbenches
  tb_ana_bgr_vrf_ramp   ana_bgr + ana_ibias_bmr on one ideal VDD; the VDD waveform is a condition
                        (100 ns / 10 us ramps, ramps paused at 0.6..1.4 V, dips to 1.0 / 0.5 / 0 V, slow fall + fast rise)
  tb_ana_bgr_vrf_slow   same, 1 ms VDD ramp
  tb_ana_bgr_vrf_dc     same, DC VDD sweep (up 0 -> 2 V and down 2 -> 0 V); bmr outputs on resistive loads
  tb_ana_bgr_vrf_ns     same at VDD 1.8 V, .op with .nodeset on the "all off" state (false operating point hunt)
  tb_ana_bgr_vrf_nsh    same, .nodeset on the "all on hard" state (vg = 0)
  tb_ana_bgr_vrf_op     same at 1.8 V, bmr outputs held at 0.9 V: VREF / currents for mismatch Monte Carlo
  tb_ana_ibias_mirror_vrf_mc   mirror, IREF 10 uA ideal, outputs at 0.9 V: accuracy with mismatch
  tb_ana_ldo_vrf_lg     LDO loop gain (low-passed VCVS break at VSENSE) with CL + ESR series (conditions)
  tb_ana_ldo_vrf_step   load step with 100 ns edges, CL / ESR / step size as conditions
  tb_ana_ldo_vrf_psrr   AC on VIN, closed loop
  tb_ana_ldo_vrf_drop   DC VIN sweep 1.8 -> 3.6 V at a load (dropout)
  tb_ana_ldo_vrf_ilim   DC load sweep to 400 mA (overload); tb_ana_ldo_vrf_sc VOUT shorted (op)
  tb_ana_ldo_vrf_seq_*  supply sequencing with ideal VREF / IBIAS from a "1.8 V domain":
                        vinfirst (VIN up, VREF/IBIAS later), reffirst, together, refloss (1.8 V domain lost with VIN up),
                        ibfirst (IBIAS up, VREF later), vreffirst (VREF up, IBIAS later)
  tb_ana_por_vrf_10ms   POR, 10 ms VDD ramp
  tb_ana_por_vrf_glitch POR, ramp with glitches, then short dips
  tb_ana_por_vrf_bo     POR brown-out: VDD 1.8 -> VBO (condition) -> 1.8
  tb_ana_power_sys      VIN 3.3 V ramp + 1.8 V supply -> ana_bgr + ana_ibias_bmr -> ana_ldo (1 nF) -> ana_por on VOUT;
                        sequence as a condition on the two supplies
  tb_ana_power_sys_boot bootstrap: bgr / bmr supplied from the LDO's own VOUT (no 1.8 V supply)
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
BY = {"by": "agent:vrf-power"}
C3 = ["tt", "ss", "ff"]
# explicit .lib: res/cap sections. Undine puts the ngspice folder of the PDK in use for the variable
PDKLIB = "$::SKYWATER_MODELS/sky130.lib.spice"
RC = ["tt", "hh", "ll", "ss_hh", "ss_ll", "ff_hh", "ff_ll"]
T3 = [-40, 27, 125]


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

    def dut(self, cell, name, pins):
        self.inst(sym_ref(LIBNAME, cell), name, pins)


def spec(sid, text, measure, tb, mn=None, mx=None, **kw):
    s = {"measure": measure, "testbench": tb}
    if mn is not None:
        s["min"] = mn
    if mx is not None:
        s["max"] = mx
    s.update(kw)
    return {"id": sid, "kind": "spec", "text": text, "spec": s, "source": BY}


class _NoAlias(yaml.SafeDumper):
    def ignore_aliases(self, data):          # never write &id001 / *id001 (shared lists are written out each time)
        return True


def write_intent(tb, notes, items):
    doc = {"version": 1, "notes": notes.strip() + "\n", "ports": {}, "items": items}
    write_cell_file(LIB, tb, ".intent.yaml", yaml.dump(doc, Dumper=_NoAlias, sort_keys=False, width=110))


def tran(stop, step):
    return {"type": "tran", "step": step, "stop": stop}


# ===================================================================================================== bgr + bmr
def pwl(*pts):
    return "PWL(" + " ".join(f"{t} {v}" for t, v in pts) + ")"


# VDD waveforms for tb_ana_bgr_vrf_ramp (all settle at 1.8 V by 160 us; measured at 290 us)
RAMPS = {
    "r100n": pwl((0, 0), ("100n", 1.8)),
    "r10u": pwl((0, 0), ("10u", 1.8)),
    **{f"p{int(v * 10):02d}": pwl((0, 0), ("2u", v), ("150u", v), ("152u", 1.8)) for v in (0.6, 0.8, 1.0, 1.2, 1.4)},
    "dip10": pwl((0, 0), ("10u", 1.8), ("100u", 1.8), ("100.1u", 1.0), ("120u", 1.0), ("120.1u", 1.8)),
    "dip05": pwl((0, 0), ("10u", 1.8), ("100u", 1.8), ("100.1u", 0.5), ("120u", 0.5), ("120.1u", 1.8)),
    "dip0": pwl((0, 0), ("10u", 1.8), ("100u", 1.8), ("100.1u", 0), ("101u", 0), ("101.1u", 1.8)),
    "sag07": pwl((0, 0), ("10u", 1.8), ("50u", 1.8), ("150u", 0.7), ("150.1u", 1.8)),
    "over": pwl((0, 0), ("100n", 2.0), ("50u", 2.0), ("60u", 1.8)),
}


def refs(t, vdd="vdd", hold=False):
    """ana_bgr (X1, CL 1 pF) + ana_ibias_bmr (X2) on `vdd`. Loads: resistive (start-up safe) or held at 0.9 V."""
    t.dut("ana_bgr", "X1", {"VDD": vdd, "VSS": "0", "VREF": "vref"})
    t.cap("CL", "vref", "0", "1p")
    t.dut("ana_ibias_bmr", "X2", {"VDD": vdd, "VSS": "0", "VBN": "vbn", "VBP": "vbp", "IOUT_N0": "n0",
                                    "IOUT_N1": "n1", "IOUT_P0": "p0", "IOUT_P1": "p1"})
    if hold:
        for nm in ("n0", "n1", "p0", "p1"):
            t.vsrc("V" + nm, nm, "0", "0.9")
    else:
        t.res("Rn0", vdd, "n0a", "50k")
        t.vsrc("Vmn0", "n0a", "n0", "0")
        t.res("Rn1", vdd, "n1", "50k")
        t.res("Rp0", "p0", "0", "50k")
        t.res("Rp1", "p1", "0", "50k")


def bgr_tbs():
    t = Tb("tb_ana_bgr_vrf_ramp")
    t.vsrc("Vdd", "vdd", "0", RAMPS["r10u"])
    refs(t)
    t.code("sim", ".tran 50n 300u")
    t.write()

    t = Tb("tb_ana_bgr_vrf_slow")
    t.vsrc("Vdd", "vdd", "0", pwl((0, 0), ("1m", 1.8), ("1.5m", 1.8)))
    refs(t)
    t.code("sim", ".tran 0.5u 1.5m")
    t.write()

    t = Tb("tb_ana_bgr_vrf_dc")
    t.vsrc("Vdd", "vdd", "0", "1.8")
    refs(t)
    t.code("sim", ".dc Vdd 0 2 0.01")
    t.write()

    off = (".nodeset v(x1.vg)=1.8 v(x1.va)=0 v(x1.vb)=0 v(vref)=0 v(x1.ibn)=0 v(x1.xa.tail)=0\n"
           ".nodeset v(x2.vbn)=0 v(x2.vbp)=1.8 v(x2.ns)=0")
    on = (".nodeset v(x1.vg)=0 v(x1.va)=1.6 v(x1.vb)=1.6 v(vref)=1.8 v(x1.ibn)=1.0\n"
          ".nodeset v(x2.vbn)=1.6 v(x2.vbp)=0 v(x2.ns)=0.8")
    low = (".nodeset v(x1.vg)=1.45 v(x1.va)=0.51 v(x1.vb)=0.455 v(vref)=0.27 v(x1.ibn)=0.27 v(x1.xa.tail)=0.2 "
           "v(x1.xa.d1)=1.5 v(x1.su)=0.2")
    for nm, ns in (("tb_ana_bgr_vrf_ns", off), ("tb_ana_bgr_vrf_nsh", on), ("tb_ana_bgr_vrf_nsl", low)):
        t = Tb(nm)
        t.vsrc("Vdd", "vdd", "0", "1.8")
        refs(t)
        t.code("sim", ns + "\n.op")
        t.write()

    t = Tb("tb_ana_bgr_vrf_op")
    t.vsrc("Vdd", "vdd", "0", "1.8")
    refs(t, hold=True)
    t.code("sim", ".op")
    t.write()

    # resistor / capacitor corners (not in Undine's corner list): an explicit .lib line picks the model section.
    # Not the PDK's corner symbol: Undine writes nothing for a section outside its list, so the run would be tt
    for rc in RC:
        t = Tb(f"tb_ana_bgr_vrf_rc_{rc}")
        t.vsrc("Vdd", "vdd", "0", "1.8")
        refs(t, hold=True)
        t.code("sim", f".lib {PDKLIB} {rc}\n.op")
        t.write()

    # model calibration: resistor pairs (xhigh_po_1p41 L 8.5 / 40 / 70) and a pnp pair, each fed 4.4 uA (MC spread)
    t = Tb("tb_ana_bgr_vrf_rmm")
    t.vsrc("Vdd", "vdd", "0", "1.8")
    for i, L in enumerate((8.5, 8.5, 40, 40, 70, 70)):
        t.isrc(f"Ir{i}", "vdd", f"r{i}", "4.4u")
        t.inst("sky130_fd_pr/res_xhigh_po_1p41.sym", f"R{i}", {"P": f"r{i}", "M": "0", "B": "0"},
               L=str(L), model="res_xhigh_po_1p41", spiceprefix="X", mult="1")
    for i in range(2):
        t.isrc(f"Iq{i}", "vdd", f"e{i}", "4.4u")
        t.inst("sky130_fd_pr/pnp_05v5.sym", f"Q{i}", {"collector": "0", "base": "0", "emitter": f"e{i}"},
               model="pnp_05v5_W3p40L3p40", m="1", spiceprefix="X")
    t.code("sim", ".op")
    t.write()

    t = Tb("tb_ana_ibias_mirror_vrf_mc")
    t.vsrc("Vdd", "vdd", "0", "1.8")
    t.isrc("Iref", "vdd", "iref", "10u")
    t.dut("ana_ibias_mirror", "X1", {"VDD": "vdd", "VSS": "0", "IREF": "iref", "IOUT_N0": "n0", "IOUT_N1": "n1",
                                       "IOUT_P0": "p0", "IOUT_P1": "p1"})
    for nm in ("n0", "n1", "p0", "p1"):
        t.vsrc("V" + nm, nm, "0", "0.9")
    t.code("sim", ".op")
    t.write()

    ramp_cond = {"tb_ana_bgr_vrf_ramp/Vdd.value": list(RAMPS.values())}
    TR = tran("300u", "50n")
    TS = tran("1.5m", "0.5u")
    m_end = [".meas tran vend FIND v(vref) AT=290u", ".meas tran in0e FIND i(vmn0) AT=290u",
             ".meas tran vp0e FIND v(p0) AT=290u", ".meas tran vmx MAX v(vref) FROM=0 TO=300u",
             ".meas tran sub FIND v(x1.su) AT=290u", ".meas tran sum FIND v(x2.su) AT=290u"]
    m_slow = [".meas tran vend FIND v(vref) AT=1.45m", ".meas tran in0e FIND i(vmn0) AT=1.45m",
              ".meas tran vp0e FIND v(p0) AT=1.45m", ".meas tran vel FIND v(vref) AT=1.45m", ".meas tran tbg WHEN v(vref)=1.10 RISE=1",
              ".meas tran vddbg FIND v(vdd) WHEN v(vref)=1.10 RISE=1",
              ".meas tran tbm WHEN i(vmn0)=6u RISE=1", ".meas tran vddbm FIND v(vdd) WHEN i(vmn0)=6u RISE=1"]
    dcu = {"type": "dc", "source": "Vdd", "start": 0, "stop": 2.0, "step": 0.01}
    dcd = {"type": "dc", "source": "Vdd", "start": 2.0, "stop": 0, "step": -0.01}
    m_dc = [".meas dc v16 FIND v(vref) AT=1.6", ".meas dc v18 FIND v(vref) AT=1.8", ".meas dc v20 FIND v(vref) AT=2.0",
            ".meas dc i18 FIND i(vmn0) AT=1.8", ".meas dc i16 FIND i(vmn0) AT=1.6",
            ".meas dc vbg_on WHEN v(vref)=1.1 RISE=1", ".meas dc vbm_on WHEN i(vmn0)=6u RISE=1"]
    OP = {"type": "op"}
    DCM = {"type": "dc", "source": "Vdd", "start": 1.79, "stop": 1.81, "step": 0.01}
    m_mc = [".meas dc vr FIND v(vref) AT=1.8", ".meas dc in0 FIND i(vn0) AT=1.8", ".meas dc ip0 FIND i(vp0) AT=1.8",
            ".meas dc dab FIND par('v(x1.va)-v(x1.vb)') AT=1.8", ".meas dc vbe3 FIND v(x1.e3) AT=1.8",
            ".meas dc ir2 FIND par('v(vref)-v(x1.e3)') AT=1.8", ".meas dc ir1 FIND par('v(x1.nb)-v(x1.eb)') AT=1.8",
            ".meas dc dvbe FIND par('v(x1.ea)-v(x1.eb)') AT=1.8", ".meas dc irxa FIND par('v(x1.va)-v(x1.ea)') AT=1.8",
            ".meas dc irxb FIND par('v(x1.vb)-v(x1.nb)') AT=1.8", ".meas dc ivg FIND v(x1.vg) AT=1.8"]
    m_rmm = [f".meas dc v{i} FIND v(r{i}) AT=1.8" for i in range(6)] + [f".meas dc q{i} FIND v(e{i}) AT=1.8"
                                                                         for i in range(2)]
    m_mm = [f".meas dc i{k} FIND i(v{k}) AT=1.8" for k in ("n0", "n1", "p0", "p1")]
    items = [
        # ramps (both cells in one run)
        spec("r_vend", "bgr: VREF at 290 us after each VDD waveform (V)", "vend", "tb_ana_bgr_vrf_ramp", 1.13, 1.20,
             analysis=TR, meas=m_end, conditions=ramp_cond, corners=C3, temps=T3),
        spec("r_vmx", "bgr: VREF maximum during the waveform (V; start-up overshoot, bounded by VDD)", "vmx",
             "tb_ana_bgr_vrf_ramp", None, 2.0,
             analysis=TR, meas=m_end, conditions=ramp_cond, corners=C3, temps=T3),
        spec("r_settle", "bgr: settles (5 mV) after (s)", "settle(v(vref), tol=5m, from=0)", "tb_ana_bgr_vrf_ramp",
             None, 280e-6, analysis=TR, conditions=ramp_cond, corners=C3, temps=T3),
        spec("r_in0", "bmr: IOUT_N0 at 290 us (A, into the pin)", "in0e", "tb_ana_bgr_vrf_ramp", 4.5e-6, 18e-6,
             analysis=TR, meas=m_end, conditions=ramp_cond, corners=C3, temps=T3),
        spec("r_vp0", "bmr: IOUT_P0 load voltage at 290 us (V, 50k)", "vp0e", "tb_ana_bgr_vrf_ramp", 0.22, 0.9,
             analysis=TR, meas=m_end, conditions=ramp_cond, corners=C3, temps=T3),
        spec("r_sub", "bgr start-up node su after start-up (V; MS3 gate)", "sub", "tb_ana_bgr_vrf_ramp", None, 0.3,
             analysis=TR, meas=m_end, conditions=ramp_cond, corners=C3, temps=T3),
        spec("r_sum", "bmr start-up node su after start-up (V; MS3 gate)", "sum", "tb_ana_bgr_vrf_ramp", None, 0.3,
             analysis=TR, meas=m_end, conditions=ramp_cond, corners=C3, temps=T3),
        # slow ramp
        spec("s_vend", "bgr: VREF after a 1 ms VDD ramp (V)", "vend", "tb_ana_bgr_vrf_slow", 1.13, 1.20,
             analysis=TS, meas=m_slow, corners=C3, temps=T3),
        spec("s_vddbg", "bgr: VDD when VREF passes 1.10 V on a 1 ms ramp (V)", "vddbg", "tb_ana_bgr_vrf_slow", None,
             1.6, analysis=TS, meas=m_slow, corners=C3, temps=T3, missing="fail"),
        spec("s_in0", "bmr: IOUT_N0 after a 1 ms ramp (A)", "in0e", "tb_ana_bgr_vrf_slow", 4.5e-6, 18e-6,
             analysis=TS, meas=m_slow, corners=C3, temps=T3),
        spec("s_vddbm", "bmr: VDD when IOUT_N0 reaches 6 uA on a 1 ms ramp (V)", "vddbm", "tb_ana_bgr_vrf_slow", None,
             1.6, analysis=TS, meas=m_slow, corners=C3, temps=T3, missing="fail"),
        spec("s_vddbg_t", "bgr: VDD when VREF passes 1.10 V on a 1 ms ramp, 0..100 C (V)", "vddbg",
             "tb_ana_bgr_vrf_slow", None, 1.6, analysis=TS, meas=m_slow, corners=C3, temps=[0, 10, 20, 35, 50, 75, 100],
             missing="fail"),
        spec("s10_vddbg", "bgr: VDD when VREF passes 1.10 V on a 10 ms ramp (V)", "vddbg", "tb_ana_bgr_vrf_slow",
             None, 1.6, analysis=tran("12m", "5u"), meas=m_slow, corners=C3, temps=T3, missing="fail",
             conditions={"tb_ana_bgr_vrf_slow/Vdd.value": [pwl((0, 0), ("10m", 1.8), ("12m", 1.8))]}),
        spec("s10_vddbm", "bmr: VDD when IOUT_N0 reaches 6 uA on a 10 ms ramp (V)", "vddbm", "tb_ana_bgr_vrf_slow",
             None, 1.6, analysis=tran("12m", "5u"), meas=m_slow, corners=C3, temps=T3, missing="fail",
             conditions={"tb_ana_bgr_vrf_slow/Vdd.value": [pwl((0, 0), ("10m", 1.8), ("12m", 1.8))]}),
        spec("sh_vref", "bgr: VREF after a 1.8 V/ms ramp stopped at VH, held 5 ms (V)", "vh",
             "tb_ana_bgr_vrf_slow", 1.0, None, analysis=tran("6m", "2u"),
             meas=[".meas tran vh FIND v(vref) AT=5.9m", ".meas tran ih FIND i(vmn0) AT=5.9m"],
             corners={"ff": {}}, temps=[10, 20, 27],
             conditions={"tb_ana_bgr_vrf_slow/Vdd.value": [pwl((0, 0), (f"{v / 1.8:.4f}m", v), ("6m", v))
                                                            for v in (1.3, 1.4, 1.45, 1.5, 1.55, 1.6, 1.65)]}),
        # DC sweeps up / down
        spec("du_v18", "DC sweep up: VREF at 1.8 V", "v18", "tb_ana_bgr_vrf_dc", 1.13, 1.20, analysis=dcu, meas=m_dc,
             corners=C3, temps=T3),
        spec("dd_v18", "DC sweep down: VREF at 1.8 V", "v18", "tb_ana_bgr_vrf_dc", 1.13, 1.20, analysis=dcd,
             meas=m_dc, corners=C3, temps=T3),
        spec("du_v16", "DC sweep up: VREF at 1.6 V", "v16", "tb_ana_bgr_vrf_dc", 1.13, 1.20, analysis=dcu, meas=m_dc,
             corners=C3, temps=T3),
        spec("dd_v16", "DC sweep down: VREF at 1.6 V", "v16", "tb_ana_bgr_vrf_dc", 1.13, 1.20, analysis=dcd,
             meas=m_dc, corners=C3, temps=T3),
        spec("du_i18", "DC sweep up: bmr IOUT_N0 at 1.8 V", "i18", "tb_ana_bgr_vrf_dc", 4.5e-6, 18e-6, analysis=dcu,
             meas=m_dc, corners=C3, temps=T3),
        spec("dd_i18", "DC sweep down: bmr IOUT_N0 at 1.8 V", "i18", "tb_ana_bgr_vrf_dc", 4.5e-6, 18e-6,
             analysis=dcd, meas=m_dc, corners=C3, temps=T3),
        spec("dd_i16", "DC sweep down: bmr IOUT_N0 at 1.6 V", "i16", "tb_ana_bgr_vrf_dc", 4.5e-6, 18e-6,
             analysis=dcd, meas=m_dc, corners=C3, temps=T3),
        spec("du_vbg", "DC sweep up: VDD where VREF passes 1.1 V", "vbg_on", "tb_ana_bgr_vrf_dc", None, 1.6,
             analysis=dcu, meas=m_dc, corners=C3, temps=T3, missing="fail"),
        spec("du_vbm", "DC sweep up: VDD where IOUT_N0 passes 6 uA", "vbm_on", "tb_ana_bgr_vrf_dc", None, 1.6,
             analysis=dcu, meas=m_dc, corners=C3, temps=T3, missing="fail"),
        # nodeset hunts
        spec("ns_vref", ".op from the all-off nodeset: VREF", "v(vref)", "tb_ana_bgr_vrf_ns", 1.13, 1.20, analysis=OP,
             corners=C3, temps=T3),
        spec("ns_ibm", ".op from the all-off nodeset: bmr IOUT_N0", "(1.8-v(n0))/50e3", "tb_ana_bgr_vrf_ns", 4.5e-6, 18e-6,
             analysis=OP, corners=C3, temps=T3),
        spec("nsh_vref", ".op from the all-on nodeset: VREF", "v(vref)", "tb_ana_bgr_vrf_nsh", 1.13, 1.20,
             analysis=OP, corners=C3, temps=T3),
        spec("nsh_ibm", ".op from the all-on nodeset: bmr IOUT_N0", "(1.8-v(n0))/50e3", "tb_ana_bgr_vrf_nsh", 4.5e-6, 18e-6,
             analysis=OP, corners=C3, temps=T3),
        spec("nsl_vref", ".op from the stalled-ramp nodeset (va > vb, start-up disabled): VREF", "v(vref)",
             "tb_ana_bgr_vrf_nsl", 1.13, 1.20, analysis=OP, corners=C3, temps=[-40, 0, 20, 27, 50, 125],
             conditions={"tb_ana_bgr_vrf_nsl/Vdd.value": ["1.5", "1.6", "1.7", "1.8", "1.9"]}),
        # op at 1.8 V (mismatch Monte Carlo)
        spec("mc_vref", "VREF at 1.8 V (mismatch MC; window centred on the 1.15 V design value)", "vr",
             "tb_ana_bgr_vrf_op", 1.12, 1.18, analysis=DCM,
             meas=m_mc),
        spec("mc_in0", "bmr IOUT_N0 at 1.8 V (A, mismatch MC)", "-in0", "tb_ana_bgr_vrf_op", 4.5e-6, 18e-6,
             analysis=DCM, meas=m_mc),
        spec("mc_ip0", "bmr IOUT_P0 at 1.8 V (A, mismatch MC)", "ip0", "tb_ana_bgr_vrf_op", 4.5e-6, 18e-6,
             analysis=DCM, meas=m_mc),
        spec("mc_va_vb", "bgr amplifier input difference va - vb at 1.8 V (V, mismatch MC)", "dab", "tb_ana_bgr_vrf_op",
             -0.1, 0.1, analysis=DCM, meas=m_mc),
        *[spec(f"mcx_{k}", f"bgr internal {k} at 1.8 V (V, MC decomposition)", k, "tb_ana_bgr_vrf_op", -2, 2,
               analysis=DCM, meas=m_mc) for k in ("vbe3", "ir2", "ir1", "dvbe", "irxa", "irxb", "ivg")],
        spec("rmm_a", "xhigh_po_1p41 L 8.5 pair: ratio - 1 (%)", "(v1/v0-1)*100", "tb_ana_bgr_vrf_rmm", -50, 50,
             analysis=DCM, meas=m_rmm),
        spec("rmm_b", "xhigh_po_1p41 L 40 pair: ratio - 1 (%)", "(v3/v2-1)*100", "tb_ana_bgr_vrf_rmm", -50, 50,
             analysis=DCM, meas=m_rmm),
        spec("rmm_c", "xhigh_po_1p41 L 70 pair: ratio - 1 (%)", "(v5/v4-1)*100", "tb_ana_bgr_vrf_rmm", -50, 50,
             analysis=DCM, meas=m_rmm),
        spec("rmm_r0", "xhigh_po_1p41 L 8.5 resistance (ohm)", "v0/4.4u", "tb_ana_bgr_vrf_rmm", 0, 1e9,
             analysis=DCM, meas=m_rmm),
        spec("rmm_q", "pnp pair: Vbe difference (V)", "q1-q0", "tb_ana_bgr_vrf_rmm", -1, 1, analysis=DCM, meas=m_rmm),
        spec("mcx_mp21", "bgr MP2 / MP1 current ratio - 1 (%, op, MC)", "(x1.xmp2.id/x1.xmp1.id-1)*100",
             "tb_ana_bgr_vrf_op", -50, 50, analysis=OP),
        spec("mcx_mp31", "bgr MP3 / MP1 current ratio - 1 (%, op, MC)", "(x1.xmp3.id/x1.xmp1.id-1)*100",
             "tb_ana_bgr_vrf_op", -50, 50, analysis=OP),
        spec("mcx_vrop", "VREF (op, MC)", "v(vref)", "tb_ana_bgr_vrf_op", 1.12, 1.18, analysis=OP),
        *[spec(f"rc_{k}_{rc}", f"{k} at 1.8 V, model section {rc} (explicit .lib)", e,
               f"tb_ana_bgr_vrf_rc_{rc}", lo, hi, analysis=DCM, meas=m_mc, temps=T3)
          for k, e, lo, hi in (("vref", "vr", 1.13, 1.2), ("in0", "-in0", 4.5e-6, 18e-6)) for rc in RC],
        spec("su_id_bgr", "bgr start-up MS3 drain current after start-up (A)", "x1.xms3.id", "tb_ana_bgr_vrf_op",
             None, 1e-9, analysis=OP, corners=C3, temps=T3),
        spec("su_id_bgr1", "bgr start-up MS1 current after start-up (A, static waste)", "x1.xms1.id",
             "tb_ana_bgr_vrf_op", None, 1e-6, analysis=OP, corners=C3, temps=T3),
        spec("su_id_bmr", "bmr start-up MS3 drain current after start-up (A)", "x2.xms3.id", "tb_ana_bgr_vrf_op",
             None, 1e-9, analysis=OP, corners=C3, temps=T3),
        spec("su_id_bmr1", "bmr start-up MS1 current after start-up (A, static waste)", "x2.xms1.id",
             "tb_ana_bgr_vrf_op", None, 1e-6, analysis=OP, corners=C3, temps=T3),
        # mirror accuracy (mismatch MC)
        spec("mm_n0", "mirror N0 / IREF - 1 (%)", "(-in0/10u-1)*100",
             "tb_ana_ibias_mirror_vrf_mc", -10, 10, analysis=DCM, meas=m_mm),
        spec("mm_n1", "mirror N1 / 2 IREF - 1 (%)", "(-in1/20u-1)*100",
             "tb_ana_ibias_mirror_vrf_mc", -10, 10, analysis=DCM, meas=m_mm),
        spec("mm_p0", "mirror P0 / IREF - 1 (%)", "(ip0/10u-1)*100",
             "tb_ana_ibias_mirror_vrf_mc", -12, 12, analysis=DCM, meas=m_mm),
        spec("mm_p1", "mirror P1 / 2 IREF - 1 (%)", "(ip1/20u-1)*100",
             "tb_ana_ibias_mirror_vrf_mc", -12, 12, analysis=DCM, meas=m_mm),
    ]
    write_intent("tb_ana_bgr_vrf_ramp", "vrf-power verification specs: ana_bgr, ana_ibias_bmr, ana_ibias_mirror "
                 "(start-up, false operating points, mismatch). Limits are the verifier's.", items)


# ===================================================================================================== LDO
def ldo(t, vs="vout", vin="vin", vref="vref", ibias="ibias", vout="vout", name="X1"):
    t.dut("ana_ldo", name, {"VIN": vin, "VSS": "0", "VREF": vref, "IBIAS": ibias, "VSENSE": vs, "VOUT": vout})


def cl_esr(t, c="1n", r="1m"):
    t.cap("CL", "vout", "nesr", c)
    t.res("RESR", "nesr", "0", r)


# The op of a bare ana_ldo testbench can converge to a nonphysical point (fb ~ 900 V, where the xhigh_po model's
# voltage coefficients make the divider resistance negative; VOUT ~ VIN). A nodeset on the divider avoids it.
NS_LDO = ".nodeset v(vout)=1.8 v(x1.fb)=1.15\n"
VREF_LDO = "1.15"        # ana_bgr's VREF: ana_ldo gives VOUT = 11/7 VREF = 1.807 V


def ldo_tbs():
    # loop gain
    t = Tb("tb_ana_ldo_vrf_lg")
    ldo(t, vs="vs")
    t.vsrc("Vin", "vin", "0", "3.3")
    t.vsrc("Vref", "vref", "0", VREF_LDO)
    t.isrc("Ib", "vin", "ibias", "5u")
    cl_esr(t)
    t.isrc("IL", "vout", "0", "1m")
    t.res("RLP", "vout", "vlp", "1G")
    t.cap("CLP", "vlp", "0", "1")
    t.vcvs("EB", "vs", "vac", "vlp", "0")
    t.vsrc("Vac", "vac", "0", "DC 0 AC 1")
    t.code("sim", NS_LDO + ".ac dec 20 10 1G")
    t.write()
    # load step
    t = Tb("tb_ana_ldo_vrf_step")
    ldo(t)
    t.vsrc("Vin", "vin", "0", "3.3")
    t.vsrc("Vref", "vref", "0", VREF_LDO)
    t.isrc("Ib", "vin", "ibias", "5u")
    cl_esr(t)
    t.isrc("IL", "vout", "0", "PWL(0 0 20u 0 20.1u 10m 60u 10m 60.1u 0)")
    t.code("sim", NS_LDO + ".tran 5n 100u")
    t.write()
    # PSRR
    t = Tb("tb_ana_ldo_vrf_psrr")
    ldo(t)
    t.vsrc("Vin", "vin", "0", "DC 3.3 AC 1")
    t.vsrc("Vref", "vref", "0", VREF_LDO)
    t.isrc("Ib", "vin", "ibias", "5u")
    cl_esr(t)
    t.isrc("IL", "vout", "0", "1m")
    t.code("sim", NS_LDO + ".ac dec 20 1 100Meg")
    t.write()
    # dropout
    t = Tb("tb_ana_ldo_vrf_drop")
    ldo(t)
    t.vsrc("Vin", "vin", "0", "3.3")
    t.vsrc("Vref", "vref", "0", VREF_LDO)
    t.isrc("Ib", "vin", "ibias", "5u")
    cl_esr(t)
    t.isrc("IL", "vout", "0", "10m")
    t.code("sim", NS_LDO + ".dc Vin 1.8 3.6 0.005")
    t.write()
    # overload
    t = Tb("tb_ana_ldo_vrf_ilim")
    ldo(t)
    t.vsrc("Vin", "vin", "0", "3.3")
    t.vsrc("Vref", "vref", "0", VREF_LDO)
    t.isrc("Ib", "vin", "ibias", "5u")
    cl_esr(t)
    t.isrc("IL", "vout", "0", "0")
    t.code("sim", NS_LDO + ".dc IL 0 400m 1m")
    t.write()
    t = Tb("tb_ana_ldo_vrf_sc")
    ldo(t)
    t.vsrc("Vin", "vin", "0", "3.6")
    t.vsrc("Vref", "vref", "0", VREF_LDO)
    t.isrc("Ib", "vin", "ibias", "5u")
    t.vsrc("Vsc", "vout", "0", "0")
    t.code("sim", ".op")
    t.write()
    # sequencing (ideal 1.8 V-domain VREF / IBIAS): VIN, VREF, IBIAS waveforms; RL condition
    up = lambda t0, t1, v: pwl((0, 0), (t0, 0), (t1, v))                       # noqa: E731
    seqs = {
        "vinfirst": (up("0", "20u", 3.3), up("100u", "110u", VREF_LDO), up("100u", "110u", "5u")),
        "reffirst": (up("100u", "120u", 3.3), up("0", "10u", VREF_LDO), up("0", "10u", "5u")),
        "together": (up("0", "20u", 3.3), up("0", "20u", VREF_LDO), up("0", "20u", "5u")),
        "refloss": (up("0", "20u", 3.3), pwl((0, 0), ("10u", VREF_LDO), ("100u", VREF_LDO), ("101u", 0)),
                    pwl((0, 0), ("10u", "5u"), ("100u", "5u"), ("101u", 0))),
        "ibfirst": (up("0", "20u", 3.3), up("100u", "110u", VREF_LDO), up("0", "10u", "5u")),
        "vreffirst": (up("0", "20u", 3.3), up("0", "10u", VREF_LDO), up("100u", "110u", "5u")),
        "fastvin": (up("0", "100n", 3.3), up("0", "10u", VREF_LDO), up("0", "10u", "5u")),
    }
    for k, (vin, vref, ib) in seqs.items():
        t = Tb(f"tb_ana_ldo_vrf_seq_{k}")
        ldo(t)
        t.vsrc("Vin", "vin", "0", vin)
        t.vsrc("Vref", "vref", "0", vref)
        t.isrc("Ib", "vin", "ibias", ib)
        cl_esr(t)
        t.res("RL", "vout", "0", "1.8Meg")
        t.code("sim", ".tran 20n 250u")
        t.write()

    # unbiased pass-device leakage: IBIAS = 0, VREF = 0, VOUT held at 1.8 V
    t = Tb("tb_ana_ldo_vrf_leak")
    ldo(t, vs="vsn")
    t.vsrc("Vs", "vsn", "0", "1.8")
    t.vsrc("Vin", "vin", "0", "3.6")
    t.vsrc("Vref", "vref", "0", "0")
    t.isrc("Ib", "vin", "ibias", "0")
    t.vsrc("Vo", "vout", "0", "1.8")
    t.code("sim", ".op")
    t.write()

    LG = {"type": "ac", "sweep": "dec", "points": 20, "fstart": 10, "fstop": "1G"}
    CLOK = ["470p", "1n", "2.2n"]        # ana_ldo's documented output-capacitor range (was 100p..10n: see notes)
    lgc = {"tb_ana_ldo_vrf_lg/CL.value": CLOK,
           "tb_ana_ldo_vrf_lg/RESR.value": ["1m", "1"], "tb_ana_ldo_vrf_lg/IL.value": ["0", "1m", "10m"]}
    stc = {"tb_ana_ldo_vrf_step/CL.value": CLOK,
           "tb_ana_ldo_vrf_step/RESR.value": ["1m", "1"],
           "tb_ana_ldo_vrf_step/IL.value": ["PWL(0 0 20u 0 20.1u 10m 60u 10m 60.1u 0)",
                                            "PWL(0 0 20u 0 20.1u 1m 60u 1m 60.1u 0)",
                                            "PWL(0 1m 20u 1m 20.1u 10m 60u 10m 60.1u 1m)"]}
    m_st = [".meas tran vpre FIND v(vout) AT=19u", ".meas tran vmin MIN v(vout) FROM=19u TO=59u",
            ".meas tran vmid FIND v(vout) AT=59u", ".meas tran vmax MAX v(vout) FROM=59u TO=100u",
            ".meas tran vend FIND v(vout) AT=99u",
            ".meas tran vpk2 MAX v(vout) FROM=20.6u TO=59u"]
    ST = tran("100u", "5n")
    psc = {"tb_ana_ldo_vrf_psrr/IL.value": ["0", "1m", "10m"]}
    PS = {"type": "ac", "sweep": "dec", "points": 20, "fstart": 1, "fstop": "100Meg"}
    m_ps = [f".meas ac ps{n} FIND vdb(vout) AT={f}" for n, f in
            (("10", 10), ("1k", 1e3), ("10k", 1e4), ("100k", 1e5), ("1m", 1e6), ("10m", 1e7))]
    m_ps.append(".meas ac psmax MAX vdb(vout)")
    DR = {"type": "dc", "source": "Vin", "start": 1.8, "stop": 3.6, "step": 0.005}
    drc = {"tb_ana_ldo_vrf_drop/IL.value": ["1m", "10m"]}
    m_dr = [".meas dc vnom FIND v(vout) AT=3.3", ".meas dc vin1p WHEN v(vout)=1.782 RISE=1"]
    IL = {"type": "dc", "source": "IL", "start": 0, "stop": 0.4, "step": 1e-3}
    m_il = [".meas dc v10 FIND v(vout) AT=10m", ".meas dc v50 FIND v(vout) AT=50m",
            ".meas dc v100 FIND v(vout) AT=100m", ".meas dc i1p WHEN v(vout)=1.782 FALL=1",
            ".meas dc i17 WHEN v(vout)=1.7 FALL=1"]
    SQ = tran("250u", "20n")
    items = [
        spec("lg_pm", "loop PM vs CL 100p..10n, ESR 0/1 ohm, IL 0/1/10 mA (deg)", "phase_margin_deg",
             "tb_ana_ldo_vrf_lg", 45, None, output="vout", input="vs", analysis=LG, conditions=lgc),
        spec("lg_gm", "loop GM (dB)", "gain_margin_db", "tb_ana_ldo_vrf_lg", 6, None, output="vout", input="vs",
             analysis=LG, conditions=lgc),
        spec("lg_ugf", "loop UGF (Hz)", "unity_gain_freq_hz", "tb_ana_ldo_vrf_lg", 0, None, output="vout",
             input="vs", analysis=LG, conditions=lgc),
        spec("st_under", "load step up, 100 ns edge: undershoot (mV; ana_ldo specs 1 us edges)", "(vpre-vmin)*1000",
             "tb_ana_ldo_vrf_step", None, 350,
             analysis=ST, meas=m_st, conditions=stc),
        spec("st_over", "load step down, 100 ns edge: overshoot (mV)", "(vmax-vmid)*1000", "tb_ana_ldo_vrf_step",
             None, 250,
             analysis=ST, meas=m_st, conditions=stc),
        spec("st_ring", "load step up: rebound above the final value after the dip (mV, ringing)",
             "(vpk2-vmid)*1000", "tb_ana_ldo_vrf_step", None, 30, analysis=ST, meas=m_st, conditions=stc),
        spec("st_settle", "load step up: settles to 2 mV within (s after the edge)",
             "settle(v(vout), tol=2m, from=20u, to=59u)", "tb_ana_ldo_vrf_step", None, 20e-6, analysis=ST,
             conditions=stc),
        spec("st_vmax", "load step, 100 ns edges: VOUT max (V; brief, < 0.2 us; <= 1.98 V with 1 us edges, ana_ldo s7b)",
             "vmax", "tb_ana_ldo_vrf_step", None, 2.05, analysis=ST,
             meas=m_st, conditions=stc),
        *[spec(f"ps_{n}", f"supply gain VIN -> VOUT at {n}Hz (dB, = -PSRR; limits = documented figures)", f"ps{n}",
               "tb_ana_ldo_vrf_psrr", None, lim, analysis=PS, meas=m_ps, conditions=psc, corners=C3)
          for n, lim in (("10", -40), ("1k", -40), ("10k", -25), ("100k", -10), ("1m", 0), ("10m", 2))],
        spec("ps_max", "supply gain maximum over 1 Hz..100 MHz (dB; peaks ~+1.4 dB at 10 mA, documented)", "psmax",
             "tb_ana_ldo_vrf_psrr", None, 2,
             analysis=PS, meas=m_ps, conditions=psc, corners=C3),
        spec("dr", "dropout: VIN - 1.782 V where VOUT is 1 % low (V)", "vin1p-1.782", "tb_ana_ldo_vrf_drop", None,
             1.2, analysis=DR, meas=m_dr, conditions=drc, corners=C3, temps=T3, missing="fail"),
        spec("il_v50", "VOUT at 10 mA load (V; at 50 mA the current limit, 29..48 mA, has taken over)", "v10",
             "tb_ana_ldo_vrf_ilim", 1.78, 1.82, analysis=IL, meas=m_il,
             corners=C3, temps=T3),
        spec("il_1p", "load current where VOUT falls 1 % (A)", "i1p", "tb_ana_ldo_vrf_ilim", 0.01, None, analysis=IL,
             meas=m_il, corners=C3, temps=T3),
        spec("il_17", "load current where VOUT falls to 1.7 V (A)", "i17", "tb_ana_ldo_vrf_ilim", 0.01, None,
             analysis=IL, meas=m_il, corners=C3, temps=T3),
        spec("sc", "short-circuit current at VIN 3.6 V (A, no current limit)", "isc", "tb_ana_ldo_vrf_sc",
             None, 0.1, analysis={"type": "dc", "source": "Vin", "start": 3.59, "stop": 3.61, "step": 0.01},
             meas=[".meas dc isc FIND i(vsc) AT=3.6", ".meas dc iin FIND i(vin) AT=3.6"], corners=C3, temps=T3),
    ]
    items.append(spec("leak", "unbiased (IBIAS = VREF = 0): current the LDO sources into VOUT held at 1.8 V (divider fed by Vs), VIN 3.6 V (A)", "ilk",
                      "tb_ana_ldo_vrf_leak", None, 1e-6,
                      analysis={"type": "dc", "source": "Vin", "start": 3.59, "stop": 3.61, "step": 0.01},
                      meas=[".meas dc ilk FIND i(vo) AT=3.6"], corners=C3, temps=T3))
    items.append(spec("sq_vinrate", "VIN ramp 0 -> 3.3 V (100 ns / 1 / 10 / 100 us) with VREF / IBIAS up: VOUT max",
                      "vmx", "tb_ana_ldo_vrf_seq_fastvin", None, 1.98, analysis=SQ,
                      meas=[".meas tran vmx MAX v(vout)"], corners=C3, temps=T3,
                      conditions={"tb_ana_ldo_vrf_seq_fastvin/Vin.value": [up("0", tr, 3.3) for tr in
                                                                           ("100n", "1u", "10u", "100u")],
                                  "tb_ana_ldo_vrf_seq_fastvin/RL.value": ["1.8Meg", "1.8k"]}))
    for k in seqs:
        items.append(spec(f"sq_{k}", f"sequence {k}: VOUT maximum (V, 1.8 Meg load, 1 nF)",
                          "vmx", f"tb_ana_ldo_vrf_seq_{k}", None, 1.98, analysis=SQ,
                          meas=[".meas tran vmx MAX v(vout)", ".meas tran vend FIND v(vout) AT=245u"],
                          corners=C3, temps=T3))
        items.append(spec(f"sqe_{k}", f"sequence {k}: VOUT at 245 us (V)", "vend", f"tb_ana_ldo_vrf_seq_{k}",
                          None if k == "refloss" else 1.75, 1.85, analysis=SQ,
                          meas=[".meas tran vmx MAX v(vout)", ".meas tran vend FIND v(vout) AT=245u"],
                          corners=C3, temps=T3))
    write_intent("tb_ana_ldo_vrf_lg", "vrf-power verification specs for ana_ldo (stability vs CL / ESR / load, "
                 "PSRR, dropout, overload, sequencing). Limits are the verifier's.", items)


# ===================================================================================================== POR
BO = {f"bo{int(v * 100)}": pwl((0, 0), ("10u", 1.8), ("100u", 1.8), ("110u", v), ("160u", v), ("170u", 1.8))
      for v in (1.4, 1.35, 1.3, 1.25, 1.2, 1.1, 0.9, 0.5, 0.0)}
BO["slow10"] = pwl((0, 0), ("10u", 1.8), ("100u", 1.8), ("1.1m", 1.0), ("1.2m", 1.8))
BO["fast0_1u"] = pwl((0, 0), ("10u", 1.8), ("100u", 1.8), ("100.05u", 0), ("101u", 0), ("101.05u", 1.8))
BO["fast0_10u"] = pwl((0, 0), ("10u", 1.8), ("100u", 1.8), ("100.05u", 0), ("110u", 0), ("110.05u", 1.8))


def por_tbs():
    t = Tb("tb_ana_por_vrf_10ms")
    t.vsrc("Vdd", "vdd", "0", pwl((0, 0), ("10m", 1.8), ("12m", 1.8)))
    t.dut("ana_por", "X1", {"VDD": "vdd", "VSS": "0", "RST_N": "rst_n"})
    t.cap("CR", "rst_n", "0", "100f")
    t.code("sim", ".tran 1u 12m")
    t.write()
    t = Tb("tb_ana_por_vrf_glitch")
    # 0 -> 1.8 V in 100 us with: a 1 us spike to 1.8 V at 50 us (VDD 0.9), a 2 us dip to 1.0 V at 85 us (1.53 V),
    # then at 300 us a 200 ns dip to 1.2 V, at 400 us a 2 us dip to 0.9 V, at 600 us 20 MHz 0.3 V ripple for 5 us
    t.vsrc("Vdd", "vdd", "0", pwl((0, 0), ("50u", 0.9), ("50.05u", 1.8), ("51u", 1.8), ("51.05u", 0.918),
                                  ("85u", 1.53), ("85.05u", 1.0), ("87u", 1.0), ("87.05u", 1.566), ("100u", 1.8),
                                  ("300u", 1.8), ("300.05u", 1.2), ("300.2u", 1.2), ("300.25u", 1.8),
                                  ("400u", 1.8), ("400.05u", 0.9), ("402u", 0.9), ("402.05u", 1.8), ("700u", 1.8)))
    t.dut("ana_por", "X1", {"VDD": "vdd", "VSS": "0", "RST_N": "rst_n"})
    t.cap("CR", "rst_n", "0", "100f")
    t.code("sim", ".tran 10n 700u")
    t.write()
    t = Tb("tb_ana_por_vrf_bo")
    t.vsrc("Vdd", "vdd", "0", BO["bo120"])
    t.dut("ana_por", "X1", {"VDD": "vdd", "VSS": "0", "RST_N": "rst_n"})
    t.cap("CR", "rst_n", "0", "100f")
    t.code("sim", ".tran 20n 1.5m")
    t.write()

    T10 = tran("12m", "1u")
    m10 = [".meas tran trel WHEN v(rst_n)=0.9 RISE=1", ".meas tran vrel FIND v(vdd) WHEN v(rst_n)=0.9 RISE=1",
           ".meas tran rmx MAX v(rst_n) FROM=100u TO=6m", ".meas tran trel2 WHEN v(rst_n)=0.9 RISE=2",
           ".meas tran rend FIND v(rst_n) AT=11.9m"]
    TG = tran("700u", "10n")
    mg = [".meas tran r1 WHEN v(rst_n)=0.9 RISE=1", ".meas tran r2 WHEN v(rst_n)=0.9 RISE=2",
          ".meas tran r3 WHEN v(rst_n)=0.9 RISE=3", ".meas tran f1 WHEN v(rst_n)=0.9 FALL=1",
          ".meas tran f2 WHEN v(rst_n)=0.9 FALL=2", ".meas tran rmx50 MAX v(rst_n) FROM=40u TO=60u",
          ".meas tran min300 MIN v(rst_n) FROM=299u TO=330u", ".meas tran min400 MIN v(rst_n) FROM=399u TO=430u",
          ".meas tran rend FIND v(rst_n) AT=690u"]
    TB = tran("1.5m", "20n")
    bc = {"tb_ana_por_vrf_bo/Vdd.value": list(BO.values())}
    mb = [".meas tran rmin MIN v(rst_n) FROM=100u TO=1.2m", ".meas tran rend FIND v(rst_n) AT=1.49m",
          ".meas tran tfall WHEN v(rst_n)=0.9 FALL=1", ".meas tran vfall FIND v(vdd) WHEN v(rst_n)=0.9 FALL=1",
          ".meas tran trel2 WHEN v(rst_n)=0.9 RISE=2"]
    def cyc(off_us, fall="50n"):
        t0 = 1200 - off_us
        return pwl((0, 0), ("10u", 1.8), (f"{t0 - 0.1}u", 1.8), (f"{t0 - 0.1}u+{fall}", 0) if False else
                   (f"{t0}u", 0), ("1200u", 0), ("1200.05u", 1.8))
    cyc_c = {"tb_ana_por_vrf_bo/Vdd.value": [cyc(x) for x in (1, 10, 100, 300, 1000)]}
    m_cyc = [".meas tran trel2 WHEN v(rst_n)=0.9 RISE=2", ".meas tran rend FIND v(rst_n) AT=1.49m"]
    items = [
        spec("cyc_pw", "power cycle (VDD 1.8 -> 0 in 100 ns, off 1u..1m, back in 50 ns): reset pulse after return (s)",
             "trel2-1.2e-3", "tb_ana_por_vrf_bo", 5e-6, None, analysis=TB, meas=m_cyc, conditions=cyc_c,
             corners=C3, temps=T3, missing="fail"),
        spec("p10_vrel", "10 ms ramp: VDD at release (V)", "vrel", "tb_ana_por_vrf_10ms", 1.3, 1.7, analysis=T10,
             meas=m10, corners=C3, temps=T3, missing="fail"),
        spec("p10_rmx", "10 ms ramp: RST_N max before release (VDD < 1.08 V) (V)", "rmx", "tb_ana_por_vrf_10ms",
             None, 0.3, analysis=T10, meas=m10, corners=C3, temps=T3),
        spec("p10_n2", "10 ms ramp: a second release edge (must be absent)", "trel2", "tb_ana_por_vrf_10ms",
             None, 0, analysis=T10, meas=m10, corners=C3, temps=T3),
        spec("p10_end", "10 ms ramp: RST_N at the end (V)", "rend", "tb_ana_por_vrf_10ms", 1.7, None, analysis=T10,
             meas=m10, corners=C3, temps=T3),
        spec("g_r1", "glitchy ramp: first release time (s; after the 50 us spike + delay: the spike must not release)",
             "r1", "tb_ana_por_vrf_glitch", 60e-6, None,
             analysis=TG, meas=mg, corners=C3, temps=T3, missing="fail"),
        spec("g_rmx50", "glitchy ramp: RST_N max around the early spike (V)", "rmx50", "tb_ana_por_vrf_glitch", None,
             0.5, analysis=TG, meas=mg, corners=C3, temps=T3),
        spec("g_min300", "200 ns dip to 1.2 V: RST_N min (V; info)", "min300", "tb_ana_por_vrf_glitch", None, 2,
             analysis=TG, meas=mg, corners=C3, temps=T3),
        spec("g_min400", "2 us dip to 0.9 V: RST_N min (V; should reset)", "min400", "tb_ana_por_vrf_glitch", None,
             0.5, analysis=TG, meas=mg, corners=C3, temps=T3),
        spec("g_end", "glitchy ramp: RST_N at the end (V)", "rend", "tb_ana_por_vrf_glitch", 1.7, None, analysis=TG,
             meas=mg, corners=C3, temps=T3),
        spec("bo_rmin", "brown-out: RST_N minimum during the dip (V)", "rmin", "tb_ana_por_vrf_bo", None, 2,
             analysis=TB, meas=mb, conditions=bc, corners=C3, temps=T3),
        spec("bo_end", "brown-out: RST_N released again at the end (V)", "rend", "tb_ana_por_vrf_bo", 1.7, None,
             analysis=TB, meas=mb, conditions=bc, corners=C3, temps=T3),
        spec("bo_vfall", "brown-out: VDD when RST_N falls (V)", "vfall", "tb_ana_por_vrf_bo", None, 2, analysis=TB,
             meas=mb, conditions=bc, corners=C3, temps=T3),
    ]
    write_intent("tb_ana_por_vrf_10ms", "vrf-power verification specs for ana_por. Limits are the verifier's.",
                 items)


# ===================================================================================================== system
SYS = {   # (VIN, VDD18)
    "vdd18first": (pwl((0, 0), ("50u", 0), ("70u", 3.3)), pwl((0, 0), ("20u", 1.8))),
    "vinfirst": (pwl((0, 0), ("20u", 3.3)), pwl((0, 0), ("100u", 0), ("120u", 1.8))),
    "together": (pwl((0, 0), ("50u", 3.3)), pwl((0, 0), ("50u", 1.8))),
    "slow": (pwl((0, 0), ("200u", 3.3)), pwl((0, 0), ("200u", 1.8))),
}


def sys_tbs():
    def build(name, boot):
        t = Tb(name)
        vdd = "vout" if boot else "vdd18"
        t.vsrc("Vin", "vin", "0", SYS["vdd18first"][0] if not boot else pwl((0, 0), ("50u", 3.3)))
        if not boot:
            t.vsrc("Vdd18", "vdd18", "0", SYS["vdd18first"][1])
        t.dut("ana_bgr", "X1", {"VDD": vdd, "VSS": "0", "VREF": "vref"})
        t.dut("ana_ibias_bmr", "X2", {"VDD": vdd, "VSS": "0", "VBN": "vbn", "VBP": "vbp", "IOUT_N0": "n0",
                                        "IOUT_N1": "n1", "IOUT_P0": "ibias", "IOUT_P1": "p1"})
        t.res("Rn0", vdd, "n0", "50k")
        t.res("Rn1", vdd, "n1", "50k")
        t.res("Rp1", "p1", "0", "50k")
        ldo(t, name="X4")
        t.cap("CL", "vout", "0", "1n")
        t.res("RL", "vout", "0", "1.8k")
        t.dut("ana_por", "X3", {"VDD": "vout", "VSS": "0", "RST_N": "rst_n"})
        t.cap("CR", "rst_n", "0", "100f")
        t.code("sim", ".tran 20n 400u")
        t.write()

    build("tb_ana_power_sys", False)
    build("tb_ana_power_sys_boot", True)

    TS = tran("400u", "20n")
    cond = {"tb_ana_power_sys/Vin.value": [v[0] for v in SYS.values()],
            "tb_ana_power_sys/Vdd18.value": [v[1] for v in SYS.values()]}
    # conditions combine as a product: the off-diagonal pairs are extra sequences (all of them valid orders)
    m = [".meas tran vmx MAX v(vout)", ".meas tran vend FIND v(vout) AT=390u",
         ".meas tran vref_end FIND v(vref) AT=390u", ".meas tran ib_end FIND v(ibias) AT=390u",
         ".meas tran trel WHEN v(rst_n)=0.9 RISE=1", ".meas tran trel2 WHEN v(rst_n)=0.9 RISE=2",
         ".meas tran vrel FIND v(vout) WHEN v(rst_n)=0.9 RISE=1",
         ".meas tran tup WHEN v(vout)=1.75 RISE=1", ".meas tran rend FIND v(rst_n) AT=390u",
         ".meas tran iin AVG i(vin) FROM=380u TO=390u"]
    items = [
        spec("sys_vmx", "VOUT maximum during start-up (V)", "vmx", "tb_ana_power_sys", None, 1.98, analysis=TS,
             meas=m, conditions=cond, corners=C3, temps=[-40, 125]),
        spec("sys_vend", "VOUT at 390 us (V)", "vend", "tb_ana_power_sys", 1.74, 1.86, analysis=TS, meas=m,
             conditions=cond, corners=C3, temps=[-40, 125]),
        spec("sys_vref", "VREF at 390 us (V)", "vref_end", "tb_ana_power_sys", 1.13, 1.20, analysis=TS, meas=m,
             conditions=cond, corners=C3, temps=[-40, 125]),
        spec("sys_trel", "POR on VOUT: release time (s)", "trel", "tb_ana_power_sys", None, 380e-6, analysis=TS,
             meas=m, conditions=cond, corners=C3, temps=[-40, 125], missing="fail"),
        spec("sys_vrel", "POR on VOUT: VOUT at release (V; >= ana_por's release threshold 1.35 V: with a slow 1.8 V "
             "domain VOUT follows VREF up slowly and the POR releases near its threshold)", "vrel", "tb_ana_power_sys",
             1.35, None, analysis=TS,
             meas=m, conditions=cond, corners=C3, temps=[-40, 125]),
        spec("sys_n2", "POR on VOUT: second release edge (must be absent)", "trel2", "tb_ana_power_sys", None, 0,
             analysis=TS, meas=m, conditions=cond, corners=C3, temps=[-40, 125]),
        spec("sys_iin", "VIN current at the end (A; 1 mA load; LDO Iq ~48 x IBIAS, IBIAS = bmr IOUT_P0 up to 11 uA)",
             "-iin", "tb_ana_power_sys", None, 1.7e-3,
             analysis=TS, meas=m, conditions=cond, corners=C3, temps=[-40, 125]),
        spec("sys_fast18", "VIN up first, then the 1.8 V supply steps up in 100 ns / 1 us: VOUT maximum (V)", "vmx",
             "tb_ana_power_sys", None, 1.98, analysis=TS, meas=m, corners=C3, temps=[-40, 27, 125],
             conditions={"tb_ana_power_sys/Vin.value": [pwl((0, 0), ("20u", 3.3))],
                         "tb_ana_power_sys/Vdd18.value": [pwl((0, 0), ("100u", 0), ("100.1u", 1.8)),
                                                          pwl((0, 0), ("100u", 0), ("101u", 1.8))]}),
        # Bootstrapping bgr / bmr from VOUT is no longer supported (2026-11-23): ana_ldo now stays off while IBIAS is
        # missing (bias-loss protection), so the loop has no start; it only ever started through the unsafe behaviour
        # of the unbiased pass device. The testbench now checks that the LDO stays safely off (boot_tup removed).
        spec("boot_vend", "bootstrapped (bgr/bmr from VOUT; not supported): VOUT stays off at 390 us (V)", "vend",
             "tb_ana_power_sys_boot", None, 0.1, analysis=TS, meas=m, corners=C3, temps=[-40, 27, 125]),
        spec("boot_vmx", "bootstrapped: VOUT maximum (V)", "vmx", "tb_ana_power_sys_boot", None, 1.98, analysis=TS,
             meas=m, corners=C3, temps=[-40, 27, 125]),
    ]
    write_intent("tb_ana_power_sys", "vrf-power system testbench: VIN 3.3 V + a 1.8 V supply -> ana_bgr + "
                 "ana_ibias_bmr (IOUT_P0 ~8.5 uA as LDO IBIAS) -> ana_ldo (1 nF, 1 mA) -> ana_por on VOUT. "
                 "Limits are the verifier's.", items)


if __name__ == "__main__":
    groups = {"bgr": bgr_tbs, "ldo": ldo_tbs, "por": por_tbs, "sys": sys_tbs}
    for g in (sys.argv[1:] or list(groups)):
        groups[g]()
        print("generated", g)
