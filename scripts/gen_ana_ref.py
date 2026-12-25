"""ana-ref generator: bias, references, regulator, POR, oscillators of sky130_ana_ip (schematic, symbol, intent, tbs).

    pixi run python ~/undine-projects/sky130_ip/scripts/gen_ana_ref.py [cell ...]

Without arguments every cell of this group is written.
"""
from __future__ import annotations

import sys

from ana_ref_common import (LIB, Sch, cap, ctx, dut, intent, isrc, mim, pnp, res, resi, spec, sym_ref, symbol,
                            vsrc)

CELLS = {}


def cell(fn):
    CELLS[fn.__name__] = fn
    return fn


CORNERS3 = ["tt", "ss", "ff"]


# =====================================================================================================================
# 1. ana_ibias_bmr: beta-multiplier (constant-gm) reference
# =====================================================================================================================
@cell
def ana_ibias_bmr():
    c = "ana_ibias_bmr"
    s = Sch(c, LIB)
    ports = [("VDD", "iopin"), ("VSS", "iopin"), ("VBN", "opin"), ("VBP", "opin"),
             ("IOUT_N0", "opin"), ("IOUT_N1", "opin"), ("IOUT_P0", "opin"), ("IOUT_P1", "opin")]
    for n, k in ports:
        s.port(n, k)
    # core: PMOS 1:1 mirror on top, NMOS 1:4 with the source resistor
    s.pfet("MP1", d="VBN", g="VBP", s="VDD", b="VDD", W=8, L=4, mult=2)
    s.pfet("MP2", d="VBP", g="VBP", s="VDD", b="VDD", W=8, L=4, mult=2)
    s.nfet("MN1", d="VBN", g="VBN", s="VSS", b="VSS", W=8, L=4)
    s.nfet("MN2", d="VBP", g="VBN", s="ns", b="VSS", W=8, L=4, mult=4)
    res(s, "R1", "ns", "VSS", L=8, kind="high_po_0p35")
    # start-up: su high while VBN is low pulls VBP down; a running core pulls su to VSS
    s.pfet("MS1", d="su", g="VSS", s="VDD", b="VDD", W=0.42, L=20)
    s.nfet("MS2", d="su", g="VBN", s="VSS", b="VSS", W=4, L=1)
    s.nfet("MS3", d="VBP", g="su", s="VSS", b="VSS", W=0.42, L=1)
    # outputs: 1x copies (long L)
    s.nfet("MON0", d="IOUT_N0", g="VBN", s="VSS", b="VSS", W=8, L=4)
    s.nfet("MON1", d="IOUT_N1", g="VBN", s="VSS", b="VSS", W=8, L=4)
    s.pfet("MOP0", d="IOUT_P0", g="VBP", s="VDD", b="VDD", W=8, L=4, mult=2)
    s.pfet("MOP1", d="IOUT_P1", g="VBP", s="VDD", b="VDD", W=8, L=4, mult=2)
    s.write()
    sides = symbol(c, ports)

    # ---- testbench: DC sweep of VDD with the outputs held at 0.9 V
    tb = "tb_ana_ibias_bmr"
    t = Sch(tb, LIB)
    dut(t, c, "X1", {"VDD": "vdd", "VSS": "0", "VBN": "vbn", "VBP": "vbp", "IOUT_N0": "n0", "IOUT_N1": "n1",
                     "IOUT_P0": "p0", "IOUT_P1": "p1"})
    vsrc(t, "Vdd", "vdd", "0", "1.8")
    vsrc(t, "Vn0", "n0", "0", "0.9")
    vsrc(t, "Vn1", "n1", "0", "0.9")
    vsrc(t, "Vp0", "p0", "0", "0.9")
    vsrc(t, "Vp1", "p1", "0", "0.9")
    t.code("sim", "\n".join([
        ".dc Vdd 1.5 2.1 0.01",
        ".meas dc in0 FIND i(vn0) AT=1.8",
        ".meas dc in1 FIND i(vn1) AT=1.8",
        ".meas dc ip0 FIND i(vp0) AT=1.8",
        ".meas dc ip1 FIND i(vp1) AT=1.8",
        ".meas dc in0_lo FIND i(vn0) AT=1.6",
        ".meas dc in0_hi FIND i(vn0) AT=2.0",
        ".meas dc ip0_lo FIND i(vp0) AT=1.6",
        ".meas dc ip0_hi FIND i(vp0) AT=2.0",
        ".meas dc vbn18 FIND v(vbn) AT=1.8",
        ".meas dc vbp18 FIND v(vbp) AT=1.8",
        ".meas dc idd FIND i(vdd) AT=1.8",
    ]))
    t.write()

    # ---- start-up testbench: VDD ramps 0 -> 1.8 V in 10 us (fast) ...
    tb2 = "tb_ana_ibias_bmr_start"
    t = Sch(tb2, LIB)
    dut(t, c, "X1", {"VDD": "vdd", "VSS": "0", "VBN": "vbn", "VBP": "vbp", "IOUT_N0": "n0", "IOUT_N1": "n1",
                     "IOUT_P0": "p0", "IOUT_P1": "p1"})
    vsrc(t, "Vdd", "vdd", "0", "PWL(0 0 10u 1.8)")
    resi(t, "Rn0", "vdd", "n0a", "50k")
    vsrc(t, "Vmn0", "n0a", "n0", "0")
    resi(t, "Rn1", "vdd", "n1", "50k")
    resi(t, "Rp0", "p0", "0", "50k")
    resi(t, "Rp1", "p1", "0", "50k")
    t.code("sim", "\n".join([
        ".tran 20n 60u",
        ".meas tran vn0_end FIND v(n0) AT=60u",
        ".meas tran vp0_end FIND v(p0) AT=60u",
        ".meas tran tstart_n WHEN i(vmn0)=6u RISE=1",
        ".meas tran tstart_p WHEN v(p0)=0.3 RISE=1",
    ]))
    t.write()

    notes = """
Self-biased beta-multiplier (constant-gm) current reference for 1.8 V. Core (all L = 4 um): PMOS 1:1 mirror (MP1/MP2) over an NMOS
1:4 pair (MN1 diode, MN2 x4 with source resistor R1, high_po 0.35 x 8 um ~ 9.3 kOhm). I = 2/(beta_n R^2)(1-1/sqrt(4))^2,
~9 uA at tt/27 C; it rises with temperature (constant gm: mobility falls). Start-up: MS1 (weak, L = 20 um) pulls su high
while VBN is low, MS3 then pulls VBP down to start the core; a running core pulls su to VSS (MS3 off).
Outputs: IOUT_N0/1 sink ~1x the core current (connect to a load at >= 0.3 V), IOUT_P0/1 source ~1x (load at <= 1.4 V).
VBN / VBP are the gate biases (NMOS W/L = 8/4 and PMOS W/L = 8/4 x2 (mult=2) give 1x): mirror them in other blocks with
the same L. Supply current ~5x Iref with every output loaded. No enable.
SPREAD (the absolute current is set by R1, high_po): MOSFET corners tt/ss/ff and -40..125 C give 6.8..11.3 uA; the
PDK's resistor sections are not in Undine's corner list: with an explicit .lib on hh / ll / ss_hh .. ff_ll the range
is 5.4 uA (ff_hh, -40 C) .. 14.8 uA (ss_ll, 125 C), i.e. ~0.65..1.75x the nominal 8.5 uA. Device mismatch (40-run MC,
tt 27 C): IOUT_N0 sigma 0.42 uA (4.9 %), IOUT_P0 sigma 0.36 uA. Blocks biased from it (ana_ldo IBIAS, ana_ibias_mirror
IREF) must tolerate that range; it is a bias source, not a precision current.
"""
    items = [
        spec("s1", "IOUT_N0 sink current 6..14 uA at VDD 1.8 V (tt/ss/ff, 27 C)", "-in0", tb, 6e-6, 14e-6,
             corners=CORNERS3),
        spec("s2", "IOUT_P0 source current 6..14 uA at VDD 1.8 V (tt/ss/ff, 27 C)", "ip0", tb, 6e-6, 14e-6,
             corners=CORNERS3),
        spec("s3", "IOUT_N0 within 4.5..18 uA over -40..125 C (tt/ss/ff)", "-in0", tb, 4.5e-6, 18e-6,
             corners=CORNERS3, temps=[-40, 27, 125]),
        spec("s4", "IOUT_N0 change for VDD 1.6 -> 2.0 V under 5 % of its 1.8 V value", "abs(in0_hi-in0_lo)/abs(in0)*100",
             tb, None, 5, corners=CORNERS3),
        spec("s5", "IOUT_P0 change for VDD 1.6 -> 2.0 V under 8 % of its 1.8 V value", "abs(ip0_hi-ip0_lo)/abs(ip0)*100",
             tb, None, 8, corners=CORNERS3),
        spec("s6", "starts up from a 10 us VDD ramp: IOUT_N0 sinks 6 uA from its 50k load within 30 us", "tstart_n",
             tb2, None, 30e-6, corners=CORNERS3, temps=[-40, 27, 125], missing="fail"),
        spec("s7", "starts up from a 10 us VDD ramp: IOUT_P0 sources 6 uA into its 50k load within 30 us", "tstart_p",
             tb2, None, 30e-6, corners=CORNERS3, temps=[-40, 27, 125], missing="fail"),
        spec("s8", "supply current at 1.8 V (every output loaded) under 70 uA", "-idd", tb, None, 70e-6,
             corners=CORNERS3),
        spec("s9", "IOUT_N0 6..14 uA with device mismatch (27 C); judge with check_specs mismatch {runs: 40} at "
             "tt / ss / ff (sigma ~4.9 %)", "-in0", tb, 6e-6, 14e-6, corners=CORNERS3),
    ]
    intent(c, ports, sides, notes, items,
           kinds={"VBN": "signal_out", "VBP": "signal_out"})


# =====================================================================================================================
# 2. ana_ibias_mirror: cascoded bias distribution from one reference current
# =====================================================================================================================
@cell
def ana_ibias_mirror():
    c = "ana_ibias_mirror"
    s = Sch(c, LIB)
    ports = [("VDD", "iopin"), ("VSS", "iopin"), ("IREF", "ipin"),
             ("IOUT_N0", "opin"), ("IOUT_N1", "opin"), ("IOUT_P0", "opin"), ("IOUT_P1", "opin")]
    for n, k in ports:
        s.port(n, k)
    WN, LN, WNC, LNC = 8, 2, 8, 0.5          # NMOS mirror / cascode
    WP, LP, WPC, LPC = 24, 3, 16, 1.5          # PMOS mirror / cascode
    # NMOS input: low-voltage cascode diode (MN0 gate on the IREF node, above its cascode MNC0)
    s.nfet("MN0", d="xn0", g="IREF", s="VSS", W=WN, L=LN)
    s.nfet("MNC0", d="IREF", g="vcn", s="xn0", W=WNC, L=LNC)
    # NMOS outputs: 1x and 2x
    s.nfet("MN1", d="xn1", g="IREF", s="VSS", W=WN, L=LN)
    s.nfet("MNC1", d="IOUT_N0", g="vcn", s="xn1", W=WNC, L=LNC)
    s.nfet("MN2", d="xn2", g="IREF", s="VSS", W=WN, L=LN, mult=2)
    s.nfet("MNC2", d="IOUT_N1", g="vcn", s="xn2", W=WNC, L=LNC, mult=2)
    # NMOS copy that feeds the PMOS input diode (1x)
    s.nfet("MN3", d="xn3", g="IREF", s="VSS", W=WN, L=LN)
    s.nfet("MNC3", d="vbp", g="vcn", s="xn3", W=WNC, L=LNC)
    # PMOS input: low-voltage cascode diode
    s.pfet("MP0", d="xp0", g="vbp", s="VDD", W=WP, L=LP, model="pfet_01v8_lvt")
    s.pfet("MPC0", d="vbp", g="vcp", s="xp0", W=WPC, L=LPC, model="pfet_01v8_lvt")
    # PMOS outputs: 1x and 2x
    s.pfet("MP1", d="xp1", g="vbp", s="VDD", W=WP, L=LP, model="pfet_01v8_lvt")
    s.pfet("MPC1", d="IOUT_P0", g="vcp", s="xp1", W=WPC, L=LPC, model="pfet_01v8_lvt")
    s.pfet("MP2", d="xp2", g="vbp", s="VDD", W=WP, L=LP, mult=2, model="pfet_01v8_lvt")
    s.pfet("MPC2", d="IOUT_P1", g="vcp", s="xp2", W=WPC, L=LPC, mult=2, model="pfet_01v8_lvt")
    # cascode gate biases: weak diodes (W/L 1/6 of the mirror) at 1/2 the current
    s.pfet("MP4", d="xp4", g="vbp", s="VDD", W=WP / 2, L=LP, model="pfet_01v8_lvt")
    s.pfet("MPC4", d="vcn", g="vcp", s="xp4", W=WPC / 2, L=LPC, model="pfet_01v8_lvt")
    s.nfet("MNB", d="vcn", g="vcn", s="VSS", W=1.35, L=4)
    s.nfet("MN5", d="xn5", g="IREF", s="VSS", W=WN / 2, L=LN)
    s.nfet("MNC5", d="vcp", g="vcn", s="xn5", W=WNC / 2, L=LNC)
    s.pfet("MPB", d="vcp", g="vcp", s="VDD", W=1.5, L=3, model="pfet_01v8_lvt")
    s.write()
    sides = symbol(c, ports)

    for side in ("n", "p"):
        tb = "tb_ana_ibias_mirror" + ("" if side == "n" else "_p")
        t = Sch(tb, LIB)
        dut(t, c, "X1", {"VDD": "vdd", "VSS": "0", "IREF": "iref", "IOUT_N0": "n0", "IOUT_N1": "n1",
                         "IOUT_P0": "p0", "IOUT_P1": "p1"})
        vsrc(t, "Vdd", "vdd", "0", "1.8")
        isrc(t, "Iref", "vdd", "iref", "10u")
        for nm in ("n0", "n1", "p0", "p1"):
            vsrc(t, "V" + nm, nm, "0", "0.9")
        if side == "n":
            lines = [".dc Vn0 0 1.8 0.01",
                     ".meas dc i0 FIND i(vn0) AT=0.9", ".meas dc i1 FIND i(vn1) AT=0.9",
                     ".meas dc ip0 FIND i(vp0) AT=0.9", ".meas dc ip1 FIND i(vp1) AT=0.9",
                     ".meas dc ilo FIND i(vn0) AT=0.4", ".meas dc ihi FIND i(vn0) AT=1.8",
                     ".meas dc ia FIND i(vn0) AT=0.6", ".meas dc ib FIND i(vn0) AT=1.4",
                     ".meas dc idd FIND i(vdd) AT=0.9"]
        else:
            lines = [".dc Vp0 0 1.8 0.01",
                     ".meas dc i0 FIND i(vp0) AT=0.9",
                     ".meas dc ilo FIND i(vp0) AT=1.3", ".meas dc ihi FIND i(vp0) AT=0",
                     ".meas dc ia FIND i(vp0) AT=0.4", ".meas dc ib FIND i(vp0) AT=1.2"]
        t.code("sim", "\n".join(lines))
        t.write()

    tbn, tbp = "tb_ana_ibias_mirror", "tb_ana_ibias_mirror_p"
    notes = """
Bias distribution: a reference current IREF (nominal 10 uA) is sourced INTO the IREF pin (e.g. from ana_ibias_bmr
IOUT_P0). Low-voltage (wide-swing) cascode mirrors: NMOS W/L 8/2 with 8/0.5 cascodes, PMOS (pfet_01v8_lvt) 24/3 with
16/1.5 cascodes, both input diodes with the gate on the top of their cascode. Cascode gates come from weak diodes
(MNB 1.35/4, MPB 1.5/3 lvt) fed with IREF/2. Outputs: IOUT_N0 sinks 1x, IOUT_N1 sinks 2x (keep them >= 0.4 V),
IOUT_P0 sources 1x, IOUT_P1 sources 2x (keep them <= VDD - 0.5 V). Quiescent current ~3x IREF besides the outputs.
The headroom margins are set for 10 uA; IREF 5..15 uA keeps the devices saturated.
ACCURACY: the specs s1..s4 are the systematic error (0.04..1.4 %). Device mismatch adds a random error (40-run MC, tt
27 C): IOUT_N0 sigma 2.2 %, IOUT_N1 2.1 %, IOUT_P0 3.1 %, IOUT_P1 3.0 %, i.e. about +-7 % (N) / +-9 % (P) at 3 sigma
(specs s9 / s10, judged with mismatch). For better matching scale W and L of the mirror devices up together.
"""
    items = [
        spec("s1", "IOUT_N0 = IREF within 3 % at 0.9 V (IREF 10 uA)", "abs(-i0/10e-6-1)*100", tbn, None, 3,
             corners=CORNERS3, temps=[-40, 27, 125]),
        spec("s2", "IOUT_N1 = 2 IREF within 3 %", "abs(-i1/20e-6-1)*100", tbn, None, 3, corners=CORNERS3,
             temps=[-40, 27, 125]),
        spec("s3", "IOUT_P0 = IREF within 4 %", "abs(i0/10e-6-1)*100", tbp, None, 4, corners=CORNERS3,
             temps=[-40, 27, 125]),
        spec("s4", "IOUT_P1 = 2 IREF within 4 %", "abs(ip1/20e-6-1)*100", tbn, None, 4, corners=CORNERS3,
             temps=[-40, 27, 125]),
        spec("s5", "IOUT_N0 output resistance (0.6..1.4 V) at least 20 MOhm", "0.8/(abs(ib-ia)+1e-13)", tbn, 20e6, None,
             corners=CORNERS3),
        spec("s6", "IOUT_P0 output resistance (0.4..1.2 V) at least 20 MOhm", "0.8/(abs(ib-ia)+1e-13)", tbp, 20e6, None,
             corners=CORNERS3),
        spec("s7", "IOUT_N0 compliance: at 0.4 V within 2 % of its 0.9 V value", "abs(ilo/i0-1)*100", tbn, None, 2,
             corners=CORNERS3, temps=[-40, 27, 125]),
        spec("s8", "IOUT_P0 compliance: at 1.3 V within 2 % of its 0.9 V value", "abs(ilo/i0-1)*100", tbp, None, 2,
             corners=CORNERS3, temps=[-40, 27, 125]),
        spec("s9", "IOUT_N0 = IREF within 10 % with device mismatch (~4.5 sigma); judge with check_specs mismatch "
             "{runs: 40} (sigma ~2.2 %)", "abs(-i0/10e-6-1)*100", tbn, None, 10, corners=CORNERS3),
        spec("s10", "IOUT_P0 = IREF within 12 % with device mismatch (~4 sigma); judge with mismatch {runs: 40} "
             "(sigma ~3.1 %)", "abs(i0/10e-6-1)*100", tbp, None, 12, corners=CORNERS3),
    ]
    intent(c, ports, sides, notes, items, kinds={"IREF": "bias_in"})


# =====================================================================================================================
# 3. ana_bgr (+ its amplifier ana_bgr_amp) and 8. ana_temp_sense: PTAT core with an amplifier
# =====================================================================================================================
@cell
def ana_bgr_amp():
    """NMOS-input 5T OTA for the bandgap / PTAT cores; tail current mirrored from IBN (an NMOS gate bias)."""
    c = "ana_bgr_amp"
    s = Sch(c, LIB)
    ports = [("VDD", "iopin"), ("VSS", "iopin"), ("INP", "ipin"), ("INN", "ipin"), ("IBN", "ipin"), ("OUT", "opin")]
    for n, k in ports:
        s.port(n, k)
    s.nfet("M1", d="d1", g="INP", s="tail", W=8, L=4, mult=2)
    s.nfet("M2", d="OUT", g="INN", s="tail", W=8, L=4, mult=2)
    s.pfet("M3", d="d1", g="d1", s="VDD", W=16, L=8, model="pfet_01v8_lvt")
    s.pfet("M4", d="OUT", g="d1", s="VDD", W=16, L=8, model="pfet_01v8_lvt")
    s.nfet("M5", d="tail", g="IBN", s="VSS", W=8, L=2, mult=2)
    s.write()
    sides = symbol(c, ports)
    notes = """
Internal amplifier of ana_vref_div (ana_bgr and ana_temp_sense now carry their own larger, lower-offset copies of this
topology): NMOS input pair (W/L 8/4 x2) with a PMOS lvt mirror load (16/8) and an
NMOS tail (8/2 x2) mirrored from IBN, the gate of an NMOS diode W/L 8/2 (tail = 2x the diode current). Input common
mode 0.75..1.3 V at VDD 1.6..2.0 V; OUT sits at about VDD - 0.75 V when it drives pfet_01v8_lvt gates. Not meant as a
general-purpose OTA (see ana-sig's ana_ota_* cells).
"""
    intent(c, ports, sides, notes, [ctx("x1", "Used only inside ana_vref_div; specs are on that cell")],
           kinds={"IBN": "bias_in"})


# ana_bgr core (2026-11-23, fix-power; the former shared _ptat_core with RXA / RXB level shifts is gone: ana_bgr
# and ana_temp_sense each have their own core now): no level-shift
# resistors in the dVbe loop, 1:24 pnp ratio, large-area current sources and an internal low-offset amplifier.
BGR_WP, BGR_LP, BGR_MP = 8, 8, 8       # core current sources pfet_01v8_lvt W / L / mult (MP5: mult 2)
BGR_N = 24                             # Q2 : Q1 emitter ratio (dVbe = Vt ln 24 ~ 83 mV)
BGR_R1_L = 13.1                        # xhigh_po_1p41 ~18.8 kOhm: I = Vt ln 24 / (R1 + RXB) ~ 4.4 uA
BGR_RX_L = 3                           # RXA / RXB: ~4.3 kOhm each (~19 mV; they also help the DC solver)
BGR_R2_L = 67.5                        # output resistor: sets the TC (VREF ~ 1.15 V, zero-TC point)
BGR_SIG = "7.5"                        # VREF mismatch sigma (mV, 40-run MC, tt 27 C)


def _bgr_core(s):
    lvt = "pfet_01v8_lvt"
    for name, d, m in (("MP1", "va", BGR_MP), ("MP2", "vb", BGR_MP), ("MP3", "VREF", BGR_MP), ("MP5", "VREF", 2)):
        s.pfet(name, d=d, g="vg", s="VDD", W=BGR_WP, L=BGR_LP, mult=m, model=lvt)
    res(s, "RXA", "va", "ea", L=BGR_RX_L, kind="xhigh_po_1p41")
    pnp(s, "Q1", "VSS", "VSS", "ea", m=1)
    res(s, "RXB", "vb", "nb", L=BGR_RX_L, kind="xhigh_po_1p41")
    res(s, "R1", "nb", "eb", L=BGR_R1_L, kind="xhigh_po_1p41")
    pnp(s, "Q2", "VSS", "VSS", "eb", m=BGR_N)
    res(s, "R2", "VREF", "e3", L=BGR_R2_L, kind="xhigh_po_1p41")
    pnp(s, "Q3", "VSS", "VSS", "e3", m=1)
    # amplifier bias from VREF (supply independent): RB into the MN4 diode, tail 2x; MP5 supplies RB's current
    res(s, "RB", "VREF", "ibn", L=100, kind="xhigh_po_0p35")
    s.nfet("MN4", d="ibn", g="ibn", s="VSS", W=8, L=2)
    # amplifier (inline, large devices for a low offset): nfet_01v8_lvt pair (INP = vb, INN = va; input common mode
    # = Vbe + ~19 mV, 0.5..0.85 V over -40..125 C), pfet_01v8_lvt mirror load, NMOS tail
    s.nfet("MA1", d="ad1", g="vb", s="atail", W=8, L=4, mult=4, model="nfet_01v8_lvt")
    s.nfet("MA2", d="vg", g="va", s="atail", W=8, L=4, mult=4, model="nfet_01v8_lvt")
    s.pfet("MA3", d="ad1", g="ad1", s="VDD", W=4, L=16, mult=4, model=lvt)
    s.pfet("MA4", d="vg", g="ad1", s="VDD", W=4, L=16, mult=4, model=lvt)
    s.nfet("MA5", d="atail", g="ibn", s="VSS", W=8, L=2, mult=2)
    mim(s, "CC", "vg", "VDD", W=30, L=30)          # bottom plate on VDD, as in the layout
    # junctions on the resistor nodes (off devices: n+ to VSS, p+ to VDD): they keep the DC solver off the
    # nonphysical points where the xhigh_po voltage coefficients make a resistance negative (nodes at +-1000 V)
    for i, n in enumerate(("VREF", "e3", "va", "vb", "eb", "ea", "nb")):
        s.nfet(f"MK{i}", d=n, g="VSS", s="VSS", W=0.42, L=1)
    s.pfet("MKP", d="nb", g="VDD", s="VDD", W=0.42, L=1)
    # start-up: su is high while VREF is low and pulls vg down; once VREF is up (amplifier biased) MS2 pulls su low
    s.pfet("MS1", d="su", g="VSS", s="VDD", W=0.42, L=40)
    s.nfet("MS2", d="su", g="VREF", s="VSS", W=0.42, L=8)
    s.nfet("MS3", d="vg", g="su", s="VSS", W=0.42, L=2)


@cell
def ana_bgr():
    c = "ana_bgr"
    s = Sch(c, LIB)
    ports = [("VDD", "iopin"), ("VSS", "iopin"), ("VREF", "opin")]
    for n, k in ports:
        s.port(n, k)

    _bgr_core(s)
    s.write()
    sides = symbol(c, ports)

    pins = {"VDD": "vdd", "VSS": "0", "VREF": "vref"}
    tb = "tb_ana_bgr"                                        # temperature sweep at 1.8 V
    t = Sch(tb, LIB)
    dut(t, c, "X1", pins)
    vsrc(t, "Vdd", "vdd", "0", "1.8")
    cap(t, "CL", "vref", "0", "1p")
    t.code("sim", "\n".join([
        ".dc temp -40 125 5",
        ".meas dc vref27 FIND v(vref) AT=27",
        ".meas dc vmax MAX v(vref)",
        ".meas dc vmin MIN v(vref)",
        ".meas dc vm40 FIND v(vref) AT=-40",
        ".meas dc v125 FIND v(vref) AT=125",
        ".meas dc vam40 FIND v(x1.va) AT=-40",
        ".meas dc va125 FIND v(x1.va) AT=125",
    ]))
    t.write()
    tb2 = "tb_ana_bgr_line"                                  # VDD sweep
    t = Sch(tb2, LIB)
    dut(t, c, "X1", pins)
    vsrc(t, "Vdd", "vdd", "0", "1.8")
    t.code("sim", "\n".join([
        ".dc Vdd 1.4 2.1 0.01",
        ".meas dc v18 FIND v(vref) AT=1.8",
        ".meas dc v16 FIND v(vref) AT=1.6",
        ".meas dc v20 FIND v(vref) AT=2.0",
        ".meas dc idd FIND i(vdd) AT=1.8",
        ".meas dc dab FIND par('v(x1.va)-v(x1.vb)') AT=1.8",
    ]))
    t.write()
    tb3 = "tb_ana_bgr_psrr"
    t = Sch(tb3, LIB)
    dut(t, c, "X1", pins)
    vsrc(t, "Vdd", "vdd", "0", "DC 1.8 AC 1")
    cap(t, "CL", "vref", "0", "1p")
    t.code("sim", "\n".join([
        ".ac dec 10 1 100Meg",
        ".meas ac psrr_dc FIND vdb(vref) AT=10",
        ".meas ac psrr_1k FIND vdb(vref) AT=1k",
        ".meas ac psrr_100k FIND vdb(vref) AT=100k",
        ".meas ac psrr_max MAX vdb(vref)",
    ]))
    t.write()
    tb4 = "tb_ana_bgr_start"
    t = Sch(tb4, LIB)
    dut(t, c, "X1", pins)
    vsrc(t, "Vdd", "vdd", "0", "PWL(0 0 10u 1.8 150u 1.8 150.01u 1.9 200u 1.9)")
    cap(t, "CL", "vref", "0", "1p")
    t.code("sim", "\n".join([
        ".tran 20n 200u",
        ".meas tran tup WHEN v(vref)=1.10 RISE=1",
        ".meas tran vend FIND v(vref) AT=140u",
        ".meas tran vstep MAX v(vref) FROM=150u TO=200u",
        ".meas tran vpk MAX v(vref) FROM=0 TO=140u",
    ]))
    t.write()
    tb5 = "tb_ana_bgr_slow"                                  # 1 ms VDD ramp: VDD at which VREF is up
    t = Sch(tb5, LIB)
    dut(t, c, "X1", pins)
    vsrc(t, "Vdd", "vdd", "0", "PWL(0 0 1m 1.8 1.2m 1.8)")
    cap(t, "CL", "vref", "0", "1p")
    t.code("sim", "\n".join([
        ".tran 0.5u 1.2m",
        ".meas tran vddup FIND v(vdd) WHEN v(vref)=1.10 RISE=1",
        ".meas tran vend FIND v(vref) AT=1.15m",
    ]))
    t.write()

    T3 = [-40, 27, 125]
    notes = f"""
Bandgap voltage reference, ~1.15 V from a 1.8 V supply (works from 1.6 V). PTAT core: equal pfet_01v8_lvt current
sources (W/L {BGR_WP}/{BGR_LP} x{BGR_MP}, high area for matching) driven by an internal amplifier that forces the tops of
the two core branches equal: branch A = RXA + Q1 (pnp_05v5 3.4x3.4, 1x), branch B = RXB + R1 + Q2 ({BGR_N}x).
I = Vt ln {BGR_N} / R1 (~4.4 uA at 27 C). Output branch: VREF = Vbe(Q3) + I*R2 (R2/R1 sets the TC). All core resistors
xhigh_po 1.41 um (ratios only). RXA / RXB are small (~19 mV): the earlier version lifted the amplifier inputs with
0.26 V of I*R inside the dVbe loop, which multiplied the current-source mismatch (VREF sigma 49 mV); now the amplifier
has an nfet_01v8_lvt input pair that works at Vbe (0.5..0.85 V over -40..125 C).
Amplifier: lvt NMOS pair 8/4 x4, pfet_01v8_lvt mirror load 4/16 x4, tail 2x the MN4 diode; its bias comes from VREF
itself (RB ~580 kOhm into MN4), which makes it supply independent; MP5 supplies RB's ~1 uA. Compensation: 1.8 pF MIM
from vg to VDD. Start-up: MS1 (weak) pulls su high while VREF is low, MS3 pulls vg down; MS2 (gate on VREF) releases
it once VREF is up, i.e. once the amplifier is biased (a 1 ms VDD ramp starts at VDD 1.23..1.31 V, also with
mismatch). Small off devices (MK*) put junctions on the resistor nodes: they only keep the DC solver away from the
nonphysical solutions of the xhigh_po model (voltage coefficients make a resistance negative at ~1000 V).
VREF output resistance ~ R2 (~100 kOhm) at DC: drive only high-impedance inputs (a gate, a buffer, ana_ldo's VREF);
load it with at most a few pF. Supply current ~17 uA. First order (no curvature correction), untrimmed.
ACCURACY: tt/ss/ff (MOSFET corners) 1.149 / 1.155 / 1.143 V; TC 12..24 ppm/C; the PDK's resistor sections (hh/ll,
ss_hh .. ff_ll via an explicit .lib) give 1.137..1.155 V over -40..125 C. Device mismatch (check_specs mismatch, 40
runs): sigma {BGR_SIG} mV at tt 27 C (7.3 mV ff, 7.6 mV ss; amplifier input offset sigma 0.82 mV), so expect
1.15 V +-23 mV (3 sigma) untrimmed; the pnp_05v5 model has no mismatch in ngspice (add ~1 mV sigma of Vbe mismatch
for silicon). For better than +-2 % add a trim (e.g. tap R2; 5 bits over +-40 mV).
START-UP TRANSIENT: on a fast VDD ramp VREF overshoots towards VDD for ~2 us (100 ns ramp) to ~9 us (10 us ramp)
before the amplifier takes control (the amplifier bias comes from VREF); a consumer that must not see it (ana_ldo)
has its own soft start.
Note: the PDK tt/ss/ff corners vary only MOSFETs; resistor and BJT process spread are not in them.
"""
    items = [
        spec("s1", "VREF 1.12..1.18 V at 27 C, VDD 1.8 V (tt/ss/ff)", "vref27", tb, 1.12, 1.18, corners=CORNERS3),
        spec("s2", "temperature coefficient (box, -40..125 C) under 60 ppm/C (tt/ss/ff)",
             "(vmax-vmin)/vref27/165*1e6", tb, None, 60, corners=CORNERS3),
        spec("s3", "line regulation VDD 1.6..2.0 V under 5 mV/V (-40 / 27 C), under 12 mV/V at 125 C",
             "abs(v20-v16)/0.4*1000", tb2, None, 5, corners=CORNERS3, temps={-40: {}, 27: {}, 125: {"max": 12}}),
        spec("s4", "PSRR at 10 Hz better than 40 dB (vdb(vref) <= -40 dB)", "psrr_dc", tb3, None, -40,
             corners=CORNERS3),
        spec("s5", "PSRR at 100 kHz better than 20 dB", "psrr_100k", tb3, None, -20, corners=CORNERS3),
        spec("s6", "starts up from a 10 us VDD ramp: VREF above 1.10 V within 60 us", "tup", tb4, None, 60e-6,
             corners=CORNERS3, temps=T3, missing="fail"),
        spec("s7", "settled VREF after start-up 1.12..1.18 V", "vend", tb4, 1.12, 1.18, corners=CORNERS3, temps=T3),
        spec("s8", "supply current at 1.8 V under 25 uA", "-idd", tb2, None, 25e-6, corners=CORNERS3),
        spec("s9", f"VREF 1.12..1.18 V with device mismatch (VDD 1.8 V, 27 C); judge with check_specs mismatch "
             f"{{runs: 40}} at tt / ss / ff: every run inside (sigma ~{BGR_SIG} mV at tt)", "v18", tb2, 1.12, 1.18,
             corners=CORNERS3),
        spec("s10", "amplifier input offset |va - vb| under 4 mV with device mismatch (~5 sigma); judge with mismatch "
             "{runs: 40}", "abs(dab)*1000", tb2, None, 4, corners=CORNERS3),
        spec("s11", "1 ms VDD ramp: VREF passes 1.10 V before VDD reaches 1.5 V (also with mismatch {runs: 30})",
             "vddup", tb5, None, 1.5, corners=CORNERS3, temps=[-40, 0, 20, 27, 125], missing="fail"),
        spec("s12", "VREF after the 1 ms ramp 1.12..1.18 V", "vend", tb5, 1.12, 1.18, corners=CORNERS3, temps=T3),
        spec("s13", "amplifier input common mode (va) at -40 / 125 C stays 0.45..0.95 V (lvt NMOS pair headroom)",
             "min(vam40, va125)", tb, 0.45, None, corners=CORNERS3),
        spec("s14", "amplifier input common mode (va) under 0.95 V", "max(vam40, va125)", tb, None, 0.95,
             corners=CORNERS3),
    ]
    intent(c, ports, sides, notes, items)


@cell
def ana_temp_sense():
    """PTAT core of its own (not _ptat_core): no per-branch level-shift resistors. The pnp bases sit on a common node
    vbase (MP7 current into RXC), which lifts both amplifier inputs by the same voltage; mirror / resistor mismatch then
    enters only as (Vt + dVbe) / dVbe ~ 1.5x instead of (Vt + I*RX + dVbe) / dVbe ~ 6x."""
    c = "ana_temp_sense"
    s = Sch(c, LIB)
    ports = [("VDD", "iopin"), ("VSS", "iopin"), ("VPTAT", "opin")]
    for n, k in ports:
        s.port(n, k)
    W, L, M = TS_WP, TS_LP, TS_MP
    for name, d in (("MP1", "va"), ("MP2", "vb"), ("MP6", "vpt"), ("MP7", "vbase"), ("MP3", "vbg")):
        s.pfet(name, d=d, g="vg", s="VDD", W=W, L=L, mult=M, model="pfet_01v8_lvt")
    s.pfet("MP5", d="vbg", g="vg", s="VDD", W=W, L=L, mult=1, model="pfet_01v8_lvt")
    # core: Q1 1x at va, R1 + Q2 8x at vb; both bases on vbase
    pnp(s, "Q1", "VSS", "vbase", "va", m=1)
    res(s, "R1", "vb", "eb", L=TS_R1_L, kind="high_po_1p41")
    pnp(s, "Q2", "VSS", "vbase", "eb", m=TS_Q2M)
    res(s, "RXC", "vbase", "VSS", L=TS_RXC_L, kind="high_po_1p41")
    # amplifier (NMOS input pair: va / vb ~ 0.85..1.05 V over -40..125 C) and its bias from the bandgap node vbg
    # same topology as ana_bgr_amp, larger devices for a lower offset (it adds to dVbe directly)
    s.nfet("MA1", d="d1", g="vb", s="tail", W=16, L=8, mult=4)
    s.nfet("MA2", d="vg", g="va", s="tail", W=16, L=8, mult=4)
    s.pfet("MA3", d="d1", g="d1", s="VDD", W=8, L=16, mult=2, model="pfet_01v8_lvt")
    s.pfet("MA4", d="vg", g="d1", s="VDD", W=8, L=16, mult=2, model="pfet_01v8_lvt")
    s.nfet("MA5", d="tail", g="ibn", s="VSS", W=8, L=2, mult=2)
    res(s, "R2", "vbg", "e3", L=TS_R2_L, kind="high_po_1p41")
    pnp(s, "Q3", "VSS", "VSS", "e3", m=1)
    res(s, "RB", "vbg", "ibn", L=TS_RB_L, kind="high_po_0p35")
    s.nfet("MN4", d="ibn", g="ibn", s="VSS", W=8, L=2)
    mim(s, "CC", "VDD", "vg", W=30, L=30)
    # start-up: su high while the core is off (va low) pulls vg down
    s.pfet("MS1", d="su", g="VSS", s="VDD", W=0.42, L=40)
    s.nfet("MS2", d="su", g="va", s="VSS", W=2, L=1)
    s.nfet("MS3", d="vg", g="su", s="VSS", W=0.42, L=2)
    # PTAT voltage: MP6 into RT (internal node vpt, ~141 kOhm)
    res(s, "RT", "vpt", "VSS", L=TS_RT_L, kind="high_po_1p41")
    # unity-gain output buffer VPTAT = vpt: PMOS lvt input pair (bulk at the tail: lower |Vth|, headroom at 125 C / VDD
    # 1.6 V; VPTAT is 0.49..0.83 V), NMOS mirror, NMOS common-source output stage against a PTAT current source; all
    # bias currents are copies of the core current (gate vg): tail 2 units, output 6 units (~4.4 uA), and MB6 = 6 x MB3
    # at the same current density (no systematic offset). Miller compensation CCB + RZB.
    s.pfet("MB5", d="btail", g="vg", s="VDD", W=W, L=L, mult=2, model="pfet_01v8_lvt")
    s.pfet("MB1", d="bd1", g="VPTAT", s="btail", b="btail", W=4, L=16, mult=2, model="pfet_01v8_lvt")
    s.pfet("MB2", d="bo1", g="vpt", s="btail", b="btail", W=4, L=16, mult=2, model="pfet_01v8_lvt")
    s.nfet("MB3", d="bd1", g="bd1", s="VSS", W=4, L=8)
    s.nfet("MB4", d="bo1", g="bd1", s="VSS", W=4, L=8)
    s.nfet("MB6", d="VPTAT", g="bo1", s="VSS", W=4, L=8, mult=6)
    s.pfet("MB7", d="VPTAT", g="vg", s="VDD", W=W, L=L, mult=6, model="pfet_01v8_lvt")
    res(s, "RZB", "VPTAT", "bz", L=TS_RZB_L, kind="high_po_0p35")
    mim(s, "CCB", "bz", "bo1", W=TS_CCB_W, L=TS_CCB_W)
    s.write()
    sides = symbol(c, ports)

    pins = {"VDD": "vdd", "VSS": "0", "VPTAT": "vp"}
    tb = "tb_ana_temp_sense"
    t = Sch(tb, LIB)
    dut(t, c, "X1", pins)
    vsrc(t, "Vdd", "vdd", "0", "1.8")
    cap(t, "CL", "vp", "0", "1p")
    t.code("sim", "\n".join([
        ".dc temp -40 125 5",
        ".meas dc v27 FIND v(vp) AT=27",
        ".meas dc vm40 FIND v(vp) AT=-40",
        ".meas dc v125 FIND v(vp) AT=125",
        ".meas dc v0 FIND v(vp) AT=0",
        ".meas dc v85 FIND v(vp) AT=85",
        ".meas dc vm15 FIND v(vp) AT=-15",
        ".meas dc v55 FIND v(vp) AT=55",
        ".meas dc v100 FIND v(vp) AT=100",
        ".meas dc vam40 FIND v(x1.va) AT=-40",
        ".meas dc va125 FIND v(x1.va) AT=125",
    ]))
    t.write()
    tb2 = "tb_ana_temp_sense_line"
    t = Sch(tb2, LIB)
    dut(t, c, "X1", pins)
    vsrc(t, "Vdd", "vdd", "0", "1.8")
    t.code("sim", "\n".join([
        ".dc Vdd 1.4 2.1 0.01",
        ".meas dc v18 FIND v(vp) AT=1.8",
        ".meas dc v16 FIND v(vp) AT=1.6",
        ".meas dc v20 FIND v(vp) AT=2.0",
        ".meas dc idd FIND i(vdd) AT=1.8",
    ]))
    t.write()
    tb3 = "tb_ana_temp_sense_start"
    t = Sch(tb3, LIB)
    dut(t, c, "X1", pins)
    vsrc(t, "Vdd", "vdd", "0", "PWL(0 0 10u 1.8)")
    cap(t, "CL", "vp", "0", "1p")
    t.code("sim", "\n".join([
        ".tran 20n 100u",
        ".meas tran vend FIND v(vp) AT=90u",
    ]))
    t.write()
    tb4 = "tb_ana_temp_sense_load"                  # output resistance (+-1 uA) and a 10 MOhm load, 27 C
    t = Sch(tb4, LIB)
    for x, n in (("P", "vip"), ("N", "vin"), ("R", "vr"), ("0", "v0")):
        dut(t, c, "X" + x, {"VDD": "vdd", "VSS": "0", "VPTAT": n})
    vsrc(t, "Vdd", "vdd", "0", "1.8")
    isrc(t, "Iip", "0", "vip", "1u")
    isrc(t, "Iin", "vin", "0", "1u")
    resi(t, "RL", "vr", "0", "1Meg")
    t.code("sim", "\n".join([
        ".op",
    ]))
    t.write()

    tb5 = "tb_ana_temp_sense_buf"                   # buffer stability: 1 uA load step on VPTAT with CL (10 pF)
    t = Sch(tb5, LIB)
    dut(t, c, "X1", pins)
    vsrc(t, "Vdd", "vdd", "0", "1.8")
    cap(t, "CL", "vp", "0", "10p")
    isrc(t, "Iload", "vp", "0", "PWL(0 0 20u 0 20.01u 1u 40u 1u 40.01u 0)")
    t.code("sim", "\n".join([
        ".tran 10n 60u",
        ".meas tran v0 FIND v(vp) AT=19.9u",
        ".meas tran vmn MIN v(vp) FROM=20u TO=40u",
        ".meas tran v1 FIND v(vp) AT=39.9u",
        ".meas tran ovh MAX v(vp) FROM=20.2u TO=40u",
        ".meas tran vmx MAX v(vp) FROM=40u TO=60u",
        ".meas tran v2 FIND v(vp) AT=59.9u",
    ]))
    t.write()

    notes = f"""
PTAT voltage for an on-chip temperature monitor (1.8 V supply, 1.6..2.0 V), with a unity-gain output buffer.
Core: equal pfet_01v8_lvt current sources (W/L {TS_WP}/{TS_LP} x{TS_MP}: high overdrive for matching) into Q1 (pnp_05v5
3.4x3.4, 1x) and R1 + Q2 ({TS_Q2M}x). An amplifier (ana_bgr_amp topology with larger devices: NMOS 16/8 x4, lvt load
8/16 x2, for a low offset; biased from an internal bandgap node vbg through RB) forces va = vb, so I = Vt ln {TS_Q2M} / R1
(~4.4 uA at 27 C). The two pnp bases sit on a common node vbase (a current copy MP7 into RXC, ~0.3 V): it lifts both
amplifier inputs to ~0.85..1.05 V over -40..125 C without per-branch level-shift resistors (the earlier RXA / RXB
version multiplied mirror and resistor mismatch by ~6). MP6 into RT (~141 kOhm) gives vpt = (RT/R1) * Vt * ln {TS_Q2M};
the buffer (PMOS lvt input pair with bulk at the tail, NMOS common-source output, Miller ~3 pF; biased from the core
current) copies it to VPTAT. All resistors are high_po (positive voltage coefficient: no spurious DC solution; ratios
only). Start-up: MS1 (weak) / MS2 sense va, MS3 pulls vg down until the core runs. Supply current ~{TS_IDD} uA.
VPTAT ~0.625 V at 27 C (0.49 V at -40 C, 0.83 V at 125 C), slope ~ +2.063 mV/C, linear within ~1 mV (~0.4 C).
Read-out: T ~ 27 C + (VPTAT - 0.625 V) / 2.063 mV/C; with ana_bgr as the ADC reference, T follows from VPTAT/VREF.
OUTPUT: buffered, ~{TS_ZOUT} Ohm; a 1 MOhm load moves VPTAT by < 0.1 mV. It sources up to ~4 uA (load >= ~250 kOhm at
125 C) and is stable with 0..10 pF (overshoot < 10 % of the dip of a 1 uA load step); a 1 uA step into 10 pF dips
~16 mV and settles to 0.2 mV in ~3 us. For a switched-capacitor ADC, put a hold capacitor (>= ~10 pF, or ~100x the
sampling capacitor) on VPTAT and allow the settling time.
ACCURACY (mismatch Monte Carlo, 100 runs, tt; the PDK's tt/ss/ff corners vary only MOSFETs): {TS_MC}
"""
    S = TS_SLOPE
    items = [
        spec("s1", "VPTAT slope (-40..125 C) 1.8..2.4 mV/C (tt/ss/ff)", "(v125-vm40)/165*1000", tb, 1.8, 2.4,
             corners=CORNERS3),
        spec("s2", "VPTAT 0.54..0.68 V at 27 C (tt/ss/ff)", "v27", tb, 0.54, 0.68, corners=CORNERS3),
        spec("s3", "linearity: deviation at 0, 55, 100 C from the -40 / 125 C line under 3 mV (~1.5 C)",
             "max(abs(v0-vm40-(v125-vm40)*40/165), abs(v55-vm40-(v125-vm40)*95/165), "
             "abs(v100-vm40-(v125-vm40)*140/165))*1000", tb, None, 3, corners=CORNERS3),
        spec("s4", "VDD 1.6..2.0 V moves VPTAT by under 1 mV (~0.5 C)", "abs(v20-v16)*1000", tb2, None, 1,
             corners=CORNERS3, temps=[-40, 27, 125]),
        spec("s5", "starts up from a 10 us VDD ramp (VPTAT 0.54..0.68 V at 90 us, 27 C)", "vend", tb3, 0.54, 0.68,
             corners=CORNERS3),
        spec("s6", "supply current at 1.8 V under 40 uA", "-idd", tb2, None, 40e-6, corners=CORNERS3),
        spec("s7", "amplifier input common mode (va) 0.8..1.15 V at -40 and 125 C (NMOS pair headroom)",
             "min(vam40, va125)", tb, 0.8, None, corners=CORNERS3),
        spec("s8", "amplifier input common mode (va) under 1.15 V (current-source headroom at VDD 1.6 V)",
             "max(vam40, va125)", tb, None, 1.15, corners=CORNERS3),
        spec("s9", "output resistance (+-1 uA at VPTAT, 27 C) under 1 kOhm (buffered)", "abs(v(vip)-v(vin))/2e-6", tb4,
             None, 1e3, corners=CORNERS3),
        spec("s10", "a 1 MOhm load moves VPTAT by under 0.5 mV (27 C)", "abs(v(v0)-v(vr))*1000", tb4, None, 0.5,
             corners=CORNERS3),
        spec("s11", f"untrimmed VPTAT at 27 C within 0.625 V +-35 mV (+-17 C); judge with check_specs mismatch "
             f"{{runs: 100}} at tt (sigma ~{TS_SIG27} mV)", "abs(v27-0.625)*1000", tb, None, 35, corners=CORNERS3),
        spec("s12", f"slope -40..125 C within {S * 1e3:.4g} mV/C +-2 percent; judge with mismatch {{runs: 100}} at tt "
             f"(sigma ~{TS_SIGS} percent)", f"abs((v125-vm40)/165/{S:g}-1)*100", tb, None, 2, corners=CORNERS3),
        spec("s13", f"after a one-point offset trim at 27 C (nominal slope {S * 1e3:.4g} mV/C) the error at -40 / 125 C "
             f"is under 2 C; judge with mismatch {{runs: 100}} at tt (worst of 100 runs ~1.4 C)",
             f"max(abs((vm40-v27)/{S:g}+67), abs((v125-v27)/{S:g}-98))", tb, None, 2, corners=CORNERS3),
    ]
    items += [
        spec("s14", "buffer stable with 10 pF: after the dip from a 1 uA load step, the overshoot above the final value "
             "is under 20 % of the dip (no ringing)", "(ovh-v1)/(v0-vmn+1e-6)*100", tb5, None, 20,
             corners=CORNERS3, temps=[-40, 27, 125]),
        spec("s16", "transient dip of a 1 uA load step with 10 pF under 25 mV (size a hold capacitor for a sampling ADC)",
             "max(v0-vmn, vmx-v1)*1000", tb5, None, 25, corners=CORNERS3, temps=[-40, 27, 125]),
        spec("s15", "buffer settles to 0.2 mV within 5 us of the 1 uA load step (10 pF)",
             "settle(v(vp), tol=0.2m, from=20.01u, to=39.9u)", tb5, None, 5e-6, corners=CORNERS3, temps=[-40, 27, 125]),
    ]
    intent(c, ports, sides, notes, items)


TS_WP, TS_LP, TS_MP = 4, 8, 6   # core current sources (pfet_01v8_lvt), W / L / mult
TS_RXC_L = 216                  # common base lift
# all temp-sense resistors are high_po (1p41; RB 0p35): its voltage coefficient keeps R positive at any voltage, so the
# DC solver cannot land on a spurious state (xhigh_po turns negative at kV: a mismatch run once found VPTAT = -4.9 kV)
TS_R1_L, TS_RT_L, TS_R2_L, TS_RB_L = 80.6, 610, 431, 514
TS_RZB_L, TS_CCB_W = 30, 39        # buffer nulling resistor (high_po_0p35, ~34 kOhm) and Miller MIM (~3 pF)
TS_Q2M = 24                     # Q2 / Q1 area ratio: dVbe = Vt ln 24 (~82 mV)
TS_SLOPE = 2.063e-3             # nominal slope (V/C), tt
TS_IDD, TS_ZOUT = "31", "100"
TS_SIG27, TS_SIGS = "10", "0.57"
TS_MC = ("VPTAT(27 C) sigma 9.9 mV (~4.8 C untrimmed; range 0.604..0.651 V), slope sigma 0.57 percent "
         "(2.039..2.092 mV/C). A ONE-POINT OFFSET TRIM at a known temperature (e.g. 27 C, then nominal slope) leaves at "
         "most ~1.4 C error over -40..125 C (100 runs; incl. ~0.3 C non-linearity); for +-0.5 C use a two-point (offset + "
         "slope) trim. The earlier design (level-shift resistors, small mirrors, unbuffered) had 70 mV / 4.1 percent sigma "
         "and up to 12.5 C after a one-point trim; the remaining spread is mostly amplifier / buffer offset and mirror "
         "(MP1 / MP2 / MP6) mismatch.")


# =====================================================================================================================
# 4. ana_ldo: 3.3 V -> 1.8 V linear regulator (5 V devices), Miller-compensated, for ~1 nF on-chip output capacitance
# =====================================================================================================================
LDO_NT, LDO_NB = 4, 7          # feedback divider units (top / bottom): VOUT = (4 + 7) / 7 * VREF = 1.571 VREF
LDO_RU = 41                    # divider unit: high_po_0p35, L = 41 um (~40 kOhm; no voltage coefficient in the model)
LDO_VREF = "1.15"              # ana_bgr's VREF (tt, 27 C): the VREF the LDO testbenches use
LDO_NS = ".nodeset v(vout)=1.8 v(x1.fb)=1.15"     # keeps the DC solver off a nonphysical xhigh_po point
LDO_P = dict(SSW=2, SSC=70, LIMW=1, LIMR=2, PUL=345, CCW=62, BLM=32, MPM=300, BLC=40, BLR=500)


@cell
def ana_ldo():
    c = "ana_ldo"
    s = Sch(c, LIB)
    ports = [("VIN", "iopin"), ("VSS", "iopin"), ("VREF", "ipin"), ("IBIAS", "ipin"), ("VSENSE", "ipin"),
             ("VOUT", "opin")]
    for n, k in ports:
        s.port(n, k)
    N5, P5 = "nfet_g5v0d10v5", "pfet_g5v0d10v5"
    P = LDO_P
    # bias: IBIAS (5 uA in) -> MNB diode; MN1 -> MPB PMOS diode (pb)
    s.nfet("MNB", d="IBIAS", g="IBIAS", s="VSS", W=4, L=2, model=N5)
    s.nfet("MN1", d="pb", g="IBIAS", s="VSS", W=4, L=2, model=N5)
    s.pfet("MPB", d="pb", g="pb", s="VIN", b="VIN", W=8, L=2, model=P5)
    # bias-OK detector (VIN domain): MNOK sinks ~IBIAS from nok against RPU (~2 MOhm, ~1.6 uA). Without IBIAS nok is
    # high: en = 0 holds the pass gate (MPU) and the amplifier output (MPE) at VIN and resets the soft-start (MNSR).
    res(s, "RPU", "VIN", "nok", L=P["PUL"], kind="xhigh_po_0p35", b="VSS")
    s.nfet("MNOK", d="nok", g="IBIAS", s="VSS", W=4, L=2, model=N5)
    s.pfet("MPI", d="en", g="nok", s="VIN", b="VIN", W=1, L=1, model=P5)
    s.nfet("MNI", d="en", g="nok", s="VSS", W=1, L=1, model=N5)
    s.pfet("MPU", d="pg", g="en", s="VIN", b="VIN", W=2, L=0.5, model=P5)
    s.pfet("MPE", d="ea", g="en", s="VIN", b="VIN", W=1, L=1, model=P5)
    # error amplifier: PMOS input pair (VREF / feedback), NMOS mirror load cascoded with gates on VREF, 5 uA tail.
    # M2S (gate on the soft-start node ss) is a second reference input: the lower of VREF and ss wins.
    s.pfet("MPT", d="tail", g="pb", s="VIN", b="VIN", W=8, L=2, model=P5)
    s.pfet("M1", d="d1", g="fb", s="tail", b="VIN", W=16, L=4, mult=2, model=P5)
    s.pfet("M2", d="ea", g="VREF", s="tail", b="VIN", W=16, L=4, mult=2, model=P5)
    s.pfet("M2S", d="ea", g="ss", s="tail", b="VIN", W=16, L=4, mult=2, model=P5)
    s.nfet("M3C", d="d1", g="VREF", s="x3", W=4, L=3, mult=2, model=N5)
    s.nfet("M4C", d="ea", g="VREF", s="x4", W=4, L=3, mult=2, model=N5)
    s.nfet("M3", d="x3", g="d1", s="VSS", W=4, L=4, model=N5)
    s.nfet("M4", d="x4", g="d1", s="VSS", W=4, L=4, model=N5)
    # soft-start: MPSS (~1.2 uA from the pb mirror) charges CSS (MIM); MNSR discharges it while the bias is missing
    s.pfet("MPSS", d="ss", g="pb", s="VIN", b="VIN", W=P["SSW"], L=2, model=P5)
    mim(s, "CSS", "ss", "VSS", W=P["SSC"], L=P["SSC"])
    s.nfet("MNSR", d="ss", g="nok", s="VSS", W=1, L=1, model=N5)
    # PMOS source follower (60 uA) drives the pass gate
    s.pfet("MFB", d="pg", g="pb", s="VIN", b="VIN", W=8, L=2, mult=12, model=P5)
    s.pfet("MF", d="VSS", g="ea", s="pg", b="VIN", W=20, L=0.5, mult=12, model=P5)
    # pass device: 250 x 20 / 0.5 um
    s.pfet("MP", d="VOUT", g="pg", s="VIN", b="VIN", W=20, L=0.5, mult=P["MPM"], model=P5)
    # current limit: replica MPS (1/5000 of MP) against 2x IBIAS (MNR); above it MNL / MPL1 / MPL2 pull ea up
    s.pfet("MPS", d="xs", g="pg", s="VIN", b="VIN", W=P["LIMW"], L=0.5, model=P5)
    s.nfet("MNR", d="xs", g="IBIAS", s="VSS", W=4, L=2, mult=P["LIMR"], model=N5)
    s.nfet("MNL", d="lim", g="xs", s="VSS", W=1, L=1, model=N5)
    s.pfet("MPL1", d="lim", g="lim", s="VIN", b="VIN", W=1, L=1, model=P5)
    s.pfet("MPL2", d="ea", g="lim", s="VIN", b="VIN", W=1, L=1, mult=2, model=P5)
    # minimum load (bleed, ~160 uA) keeps the output pole above the loop bandwidth. Its gate gbl sits at the IBIAS
    # diode voltage through RBL and is AC-coupled to VOUT through CBL: a fast VOUT overshoot raises the bleed several
    # times (a fast dip lowers it) for a few us (dynamic bleed: smaller load-step excursions, higher no-load output pole)
    s.nfet("MBL", d="VOUT", g="gbl", s="VSS", W=4, L=2, mult=P["BLM"], model=N5)
    if P["BLC"] > 0:
        res(s, "RBL", "IBIAS", "gbl", L=P["BLR"], kind="high_po_0p35")
        mim(s, "CBL", "VOUT", "gbl", W=P["BLC"], L=P["BLC"])
    else:
        res(s, "RBL", "IBIAS", "gbl", L=1, kind="high_po_0p35")
    # feedback divider VSENSE -> fb = VSENSE * 7/11 (equal high_po units, ~40 kOhm each)
    chain = ["VSENSE"] + [f"rt{k}" for k in range(1, LDO_NT)] + ["fb"] + [f"rb{k}" for k in range(1, LDO_NB)] + ["VSS"]
    for k in range(LDO_NT + LDO_NB):
        res(s, f"RD{k}", chain[k], chain[k + 1], L=LDO_RU, kind="high_po_0p35")
    # Miller compensation VOUT -> ea with nulling resistor
    res(s, "RZ", "VOUT", "cz", L=3, kind="xhigh_po_0p35")
    mim(s, "CC", "cz", "ea", W=P["CCW"], L=P["CCW"])
    s.write()
    sides = symbol(c, ports, sides={"VSENSE": "E"})

    def pins(vs):
        return {"VIN": "vin", "VSS": "0", "VREF": "vref", "IBIAS": "ibias", "VSENSE": vs, "VOUT": "vout"}

    def common(t, vin="3.3", cl="1n"):
        vsrc(t, "Vin", "vin", "0", vin)
        vsrc(t, "Vref", "vref", "0", LDO_VREF)
        isrc(t, "Ib", "vin", "ibias", "5u")
        cap(t, "CL", "vout", "0", cl)

    tb = "tb_ana_ldo"                                   # DC: load sweep
    t = Sch(tb, LIB)
    dut(t, c, "X1", pins("vout"))
    common(t)
    isrc(t, "IL", "vout", "0", "0")
    t.code("sim", "\n".join([
        LDO_NS,
        ".dc IL 0 10.2m 0.1m",
        ".meas dc v0 FIND v(vout) AT=0",
        ".meas dc v1m FIND v(vout) AT=1m",
        ".meas dc v10m FIND v(vout) AT=10m",
        ".meas dc iq FIND i(vin) AT=0",
    ]))
    t.write()
    tb2 = "tb_ana_ldo_line"                             # DC: VIN sweep at 10 mA
    t = Sch(tb2, LIB)
    dut(t, c, "X1", pins("vout"))
    common(t)
    isrc(t, "IL", "vout", "0", "10m")
    t.code("sim", "\n".join([
        LDO_NS,
        ".dc Vin 2.8 3.7 0.01",
        ".meas dc v30 FIND v(vout) AT=3.0",
        ".meas dc v33 FIND v(vout) AT=3.3",
        ".meas dc v36 FIND v(vout) AT=3.6",
    ]))
    t.write()
    tb3 = "tb_ana_ldo_lg"                               # AC loop gain, loop broken at VSENSE
    t = Sch(tb3, LIB)
    dut(t, c, "X1", pins("vs"))
    common(t)
    isrc(t, "IL", "vout", "0", "1m")
    # loop break: vs = (vout low-passed at ~1e-10 Hz) + AC test source -> DC closed, AC open
    resi(t, "RLP", "vout", "vlp", "1G")
    cap(t, "CLP", "vlp", "0", "1")
    t.inst("devices/vcvs.sym", "EB", {"p": "vs", "m": "vac", "cp": "vlp", "cm": "0"}, value="1")
    vsrc(t, "Vac", "vac", "0", "DC 0 AC 1")
    t.code("sim", "\n".join([
        LDO_NS,
        ".ac dec 20 10 1G",
        ".meas ac g0 FIND vdb(vout) AT=10",
        ".meas ac ugf WHEN vdb(vout)=0 FALL=1",
    ]))
    t.write()
    tb4 = "tb_ana_ldo_step"                             # load step 0.1 -> 10 mA (1 us edges)
    t = Sch(tb4, LIB)
    dut(t, c, "X1", pins("vout"))
    common(t)
    isrc(t, "IL", "vout", "0", "PWL(0 100u 20u 100u 21u 10m 60u 10m 61u 100u)")
    t.code("sim", "\n".join([
        LDO_NS,
        ".tran 5n 110u",
        ".meas tran vpre FIND v(vout) AT=19u",
        ".meas tran vmin MIN v(vout) FROM=19u TO=59u",
        ".meas tran vmid FIND v(vout) AT=59u",
        ".meas tran vmax MAX v(vout) FROM=59u TO=110u",
        ".meas tran vend FIND v(vout) AT=109u",
        ".meas tran vtop MAX v(vout) FROM=19u TO=110u",
    ]))
    t.write()
    tb5 = "tb_ana_ldo_start"                            # VIN ramp 0 -> 3.3 V in 20 us, 10 mA load (resistive)
    t = Sch(tb5, LIB)
    dut(t, c, "X1", pins("vout"))
    vsrc(t, "Vin", "vin", "0", "PWL(0 0 20u 3.3)")
    vsrc(t, "Vref", "vref", "0", LDO_VREF)
    isrc(t, "Ib", "vin", "ibias", "5u")
    cap(t, "CL", "vout", "0", "1n")
    resi(t, "RL", "vout", "0", "180")
    t.code("sim", "\n".join([
        ".tran 20n 60u",
        ".meas tran vmaxs MAX v(vout)",
        ".meas tran vend FIND v(vout) AT=58u",
        ".meas tran tup WHEN v(vout)=1.75 RISE=1",
    ]))
    t.write()
    # supply sequencing with VREF / IBIAS from a 1.8 V domain (ideal sources, 1.8 MOhm load): VIN up first, the bias
    # arrives at 100 us and is lost again at 300 us while VIN stays up
    tb6 = "tb_ana_ldo_seq"
    t = Sch(tb6, LIB)
    dut(t, c, "X1", pins("vout"))
    vsrc(t, "Vin", "vin", "0", "PWL(0 0 20u 3.3)")
    vsrc(t, "Vref", "vref", "0", f"PWL(0 0 100u 0 110u {LDO_VREF} 300u {LDO_VREF} 301u 0)")
    isrc(t, "Ib", "vin", "ibias", "PWL(0 0 100u 0 110u 5u 300u 5u 301u 0)")
    cap(t, "CL", "vout", "0", "1n")
    resi(t, "RL", "vout", "0", "1.8Meg")
    t.code("sim", "\n".join([
        ".tran 20n 400u",
        ".meas tran vpre MAX v(vout) FROM=0 TO=100u",
        ".meas tran vmx MAX v(vout)",
        ".meas tran von FIND v(vout) AT=290u",
        ".meas tran tup WHEN v(vout)=1.75 RISE=1",
    ]))
    t.write()
    # VIN steps / ramps up while VREF / IBIAS are already up (ramp time and load are conditions)
    tb7 = "tb_ana_ldo_fastvin"
    t = Sch(tb7, LIB)
    dut(t, c, "X1", pins("vout"))
    vsrc(t, "Vin", "vin", "0", "PWL(0 0 10u 0 10.1u 3.3)")
    vsrc(t, "Vref", "vref", "0", LDO_VREF)
    isrc(t, "Ib", "vin", "ibias", "5u")
    cap(t, "CL", "vout", "0", "1n")
    resi(t, "RL", "vout", "0", "1.8Meg")
    t.code("sim", "\n".join([
        ".tran 20n 150u",
        ".meas tran vmx MAX v(vout)",
        ".meas tran vend FIND v(vout) AT=145u",
    ]))
    t.write()
    # unbiased (IBIAS = VREF = 0) with VOUT held at 1.8 V: what the LDO sources into VOUT (the divider is fed by Vs)
    tb8 = "tb_ana_ldo_leak"
    t = Sch(tb8, LIB)
    dut(t, c, "X1", pins("vsn"))
    vsrc(t, "Vin", "vin", "0", "3.6")
    vsrc(t, "Vref", "vref", "0", "0")
    isrc(t, "Ib", "vin", "ibias", "0")
    vsrc(t, "Vo", "vout", "0", "1.8")
    vsrc(t, "Vs", "vsn", "0", "1.8")
    t.code("sim", "\n".join([
        ".dc Vin 3.59 3.61 0.01",
        ".meas dc ilk FIND i(vo) AT=3.6",
        ".meas dc ipg FIND v(x1.pg) AT=3.6",
    ]))
    t.write()
    # overload: DC load sweep to 200 mA, and VOUT shorted at VIN 3.6 V
    tb9 = "tb_ana_ldo_ilim"
    t = Sch(tb9, LIB)
    dut(t, c, "X1", pins("vout"))
    common(t)
    isrc(t, "IL", "vout", "0", "0")
    t.code("sim", "\n".join([
        LDO_NS,
        ".dc IL 0 200m 0.5m",
        ".meas dc i1p WHEN v(vout)=1.782 FALL=1",
        ".meas dc v20m FIND v(vout) AT=20m",
    ]))
    t.write()
    tb10 = "tb_ana_ldo_sc"
    t = Sch(tb10, LIB)
    dut(t, c, "X1", pins("vout"))
    vsrc(t, "Vin", "vin", "0", "3.6")
    vsrc(t, "Vref", "vref", "0", LDO_VREF)
    isrc(t, "Ib", "vin", "ibias", "5u")
    vsrc(t, "Vsc", "vout", "0", "0")
    t.code("sim", "\n".join([
        ".dc Vin 2.99 3.61 0.01",
        ".meas dc isc FIND i(vsc) AT=3.6",
        ".meas dc isc30 FIND i(vsc) AT=3.0",
    ]))
    t.write()
    tb11 = "tb_ana_ldo_psrr"                            # AC on VIN, closed loop
    t = Sch(tb11, LIB)
    dut(t, c, "X1", pins("vout"))
    common(t, vin="DC 3.3 AC 1")
    isrc(t, "IL", "vout", "0", "1m")
    t.code("sim", "\n".join([
        LDO_NS,
        ".ac dec 20 1 100Meg",
        ".meas ac ps1k FIND vdb(vout) AT=1k",
        ".meas ac ps100k FIND vdb(vout) AT=100k",
        ".meas ac psmax MAX vdb(vout)",
    ]))
    t.write()

    IL3 = {f"{tb3}/IL.value": ["0", "1m", "10m"]}
    CLR = {f"{tb3}/CL.value": ["470p", "2.2n"], f"{tb3}/IL.value": ["0", "1m", "10m"]}
    T3 = [-40, 27, 125]
    notes = f"""
Linear regulator 3.3 V (VIN 3.0..3.6 V) -> 1.8 V, 0..10 mA, for VREF = ana_bgr (~1.15 V): VOUT = 11/7 x VREF
(1.807 V at VREF 1.150 V; the divider was 3/2 for a 1.2 V reference before 2026-11-23, which gave 1.73..1.76 V with the
real bandgap). Any VREF of 1.10..1.20 V works (VOUT = 1.571 VREF); VREF's untrimmed spread (ana_bgr: +-23 mV, 3 sigma)
gives VOUT +-36 mV: trim the bandgap if VOUT must be within 1 %. All devices are 5 V (g5v0d10v5) because they see
VIN. Needs IBIAS = 5 uA sourced INTO the IBIAS pin (an NMOS diode inside, ~1 V; ana_ibias_bmr IOUT_P0 from a 1.8 V
domain is fine; 3..9 uA works). VSENSE is the top of the internal feedback divider (11 equal high_po units, ~40 kOhm
each, tap at 7/11): connect it to VOUT (at the load for Kelvin sensing); it is a pin so the loop can be broken for a
loop-gain test.
Topology: PMOS-input error amplifier (5 uA tail, NMOS mirror load cascoded with gates on VREF) -> PMOS source follower
(60 uA, 12 x 20/0.5) -> PMOS pass device ({LDO_P["MPM"]} x 20/0.5 um). Internal compensation: Miller MIM
({LDO_P["CCW"]}x{LDO_P["CCW"]} um, ~{LDO_P["CCW"] ** 2 * 2e-3:.1f} pF) with a ~17 kOhm nulling resistor from VOUT to the
amplifier output, plus a {LDO_P["BLM"] * 5} uA internal minimum load (bleed) that keeps the output pole high enough at
no load; the bleed gate is AC-coupled to VOUT (CBL ~3 pF, RBL ~0.5 MOhm), so an overshoot raises the bleed for a few us.
OUTPUT CAPACITOR: 1 nF nominal, ALLOWED 0.47..2.2 nF (MOS / MIM decoupling at VOUT, ESR < 1 Ohm; not in the cell).
Below ~0.4 nF the gain margin at 10 mA vanishes (100 pF oscillates), above ~3 nF the no-load phase margin drops
under 45 deg (10 nF: ~25 deg). Specs s4c / s4d check both ends.
PROTECTION / SEQUENCING (added 2026-11-23):
- Bias-OK detector in the VIN domain: MNOK (a copy of the IBIAS diode) pulls nok low against RPU (~2 MOhm, ~1.6 uA).
  Without IBIAS (1.8 V domain off, late or lost while VIN is up) en = 0: MPU holds the pass gate at VIN, MPE holds the
  amplifier output high, MNSR empties the soft-start capacitor. The unbiased LDO then sources < 0.1 uA into VOUT up to
  125 C (it used to source 15..91 mA at 125 C and pushed VOUT to 2.2..3.1 V).
- Soft start: MPSS (~1.2 uA) charges CSS (~{LDO_P["SSC"] ** 2 * 2e-3:.0f} pF MIM); M2S is a second reference input of the
  amplifier, so the loop follows min(VREF, ss): VOUT ramps in ~10 us after VIN and IBIAS are present. VIN steps / ramps
  of 100 ns..10 us with the bias already up no longer overshoot (VOUT <= 1.88 V; it was 2.3..3.3 V), and the VREF
  start-up overshoot of ana_bgr does not reach VOUT. Any order of VIN and the 1.8 V domain is safe.
- Current limit: replica MPS (1/{LDO_P["MPM"] * 20 // LDO_P["LIMW"]} of the pass device) against 2 x IBIAS (MNR); above it
  MNL / MPL1 / MPL2 pull the amplifier output up. VOUT is 1 % low at 29..48 mA, the short-circuit current is
  42..62 mA (VIN 3.6 V; it was 0.23..0.50 A). The limit scales with IBIAS.
Quiescent current ~{(LDO_P["BLM"] * 5 + 60 + 5 + 10 + 4 + 2 + 1):.0f} uA at IBIAS 5 uA (bleed, follower, EA, bias, divider
~4 uA, detector / soft start); everything but the divider scales with IBIAS (~48 x IBIAS: ~0.5 mA with the 11 uA that
ana_ibias_bmr IOUT_P0 gives at 125 C).
KNOWN LIMITS: load edges: the specs use 1 us edges (0 <-> 10 mA from no load: VOUT <= 1.97 V); with 100 ns edges at
1 nF the undershoot is up to ~0.32 V and VOUT peaks up to ~2.02 V for < 0.2 us (ss 125 C): keep load edges >= ~1 us.
PSRR: ~45 dB up to 1 kHz, ~32 dB at 10 kHz, ~12..16 dB at 100 kHz, ~3 dB at 1 MHz; at 10 mA the supply gain peaks at
~+1.4 dB near 10 MHz (filter VIN for sensitive loads). Dropout ~0.2 V at tt 10 mA, up to ~1.1 V at ss -40 C, so
VIN >= 3.0 V is needed for 10 mA at ss / cold. No enable pin (the LDO is off while IBIAS is absent). IBIAS (and
VREF) must come from a domain that does not depend on VOUT: bootstrapping ana_bgr / ana_ibias_bmr from VOUT does
not start any more (it only ever started through the unbiased pass device).
Simulation: the testbenches carry a .nodeset on VOUT / fb; a bare .op of an LDO with xhigh_po dividers could converge to a
nonphysical point (the divider is high_po now, which has no voltage coefficient in the model).
"""
    items = [
        spec("s1", "VOUT 1.78..1.82 V at 1 mA, VIN 3.3 V, VREF 1.15 V (tt/ss/ff, -40..125 C)", "v1m", tb, 1.78, 1.82,
             corners=CORNERS3, temps=T3),
        spec("s2", "load regulation 0 -> 10 mA under 1 mV/mA", "(v0-v10m)/10*1000", tb, None, 1.0,
             corners=CORNERS3, temps=T3),
        spec("s3", "line regulation VIN 3.0 -> 3.6 V at 10 mA under 8 mV/V", "abs(v36-v30)/0.6*1000", tb2, None, 8,
             corners=CORNERS3, temps=T3),
        spec("s4", "loop phase margin over 45 deg at 0 / 1 / 10 mA (1 nF)", "phase_margin_deg", tb3, 45, None,
             corners=CORNERS3, temps=T3, conditions=IL3, output="vout", input="vs"),
        spec("s4b", "loop gain margin over 8 dB at 0 / 1 / 10 mA (1 nF)", "gain_margin_db", tb3, 8, None,
             corners=CORNERS3, temps=T3, conditions=IL3, output="vout", input="vs"),
        spec("s4c", "allowed CL range ends (470 pF, 2.2 nF) at 0 / 1 / 10 mA: phase margin over 45 deg",
             "phase_margin_deg", tb3, 45, None, corners=CORNERS3, temps=T3, conditions=CLR, output="vout", input="vs"),
        spec("s4d", "allowed CL range ends (470 pF, 2.2 nF) at 0 / 1 / 10 mA: gain margin over 8 dB",
             "gain_margin_db", tb3, 8, None, corners=CORNERS3, temps=T3, conditions=CLR, output="vout", input="vs"),
        spec("s5", "loop gain at 10 Hz over 50 dB", "g0", tb3, 50, None, corners=CORNERS3, conditions=IL3),
        spec("s6", "load step 0.1 -> 10 mA in 1 us: undershoot under 175 mV", "(vpre-vmin)*1000", tb4, None, 175,
             corners=CORNERS3, temps=T3),
        spec("s7", "load step 10 -> 0.1 mA in 1 us: overshoot under 175 mV", "(vmax-vmid)*1000", tb4, None, 175,
             corners=CORNERS3, temps=T3),
        spec("s7b", "load steps 0 <-> 10 mA (from no load) with 1 us edges, CL 1 nF / 2.2 nF: VOUT never above 1.98 V "
             "(1.8 V devices)", "vtop", tb4, None, 1.98, corners=CORNERS3, temps=T3,
             conditions={f"{tb4}/IL.value": ["PWL(0 0 20u 0 21u 10m 60u 10m 61u 0)"],
                         f"{tb4}/CL.value": ["1n", "2.2n"]}),
        spec("s8", "quiescent current (no load, incl. 5 uA IBIAS) under 300 uA", "-iq", tb, None, 300e-6,
             corners=CORNERS3, temps=T3),
        spec("s9", "start-up from a 20 us VIN ramp at 10 mA: VOUT reaches 1.75 V within 40 us", "tup", tb5, None,
             40e-6, corners=CORNERS3, missing="fail"),
        spec("s10", "start-up overshoot: VOUT stays under 1.9 V", "vmaxs", tb5, None, 1.9, corners=CORNERS3),
        spec("s11", "VIN up first, IBIAS / VREF at 100 us, lost at 300 us (1.8 MOhm load): VOUT never above 1.9 V",
             "vmx", tb6, None, 1.9, corners=CORNERS3, temps=T3),
        spec("s12", "VIN up first, no bias yet: VOUT stays under 0.1 V", "vpre", tb6, None, 0.1, corners=CORNERS3,
             temps=T3),
        spec("s13", "bias arrives after VIN: VOUT reaches 1.75 V within 40 us (by 140 us)", "tup", tb6, None, 140e-6,
             corners=CORNERS3, temps=T3, missing="fail"),
        spec("s14", "VIN steps / ramps 0 -> 3.3 V in 100 ns .. 10 us with the bias up: VOUT never above 1.9 V "
             "(1.8 MOhm or 180 Ohm load)", "vmx", tb7, None, 1.9, corners=CORNERS3, temps=T3,
             conditions={f"{tb7}/Vin.value": ["PWL(0 0 10u 0 10.1u 3.3)", "PWL(0 0 10u 0 11u 3.3)",
                                              "PWL(0 0 10u 0 20u 3.3)"],
                         f"{tb7}/RL.value": ["1.8Meg", "180"]}),
        spec("s15", "unbiased (IBIAS = VREF = 0, VIN 3.6 V): current sourced into VOUT held at 1.8 V under 1 uA",
             "ilk", tb8, None, 1e-6, corners=CORNERS3, temps=T3),
        spec("s16", "short-circuit current (VOUT = 0, VIN 3.6 V) 20..100 mA", "isc", tb10, 20e-3, 100e-3,
             corners=CORNERS3, temps=T3),
        spec("s17", "current limit: VOUT still within 1 % at 15 mA or more", "i1p", tb9, 15e-3, None,
             corners=CORNERS3, temps=T3, missing="fail"),
        spec("s18", "PSRR at 1 kHz better than 40 dB (1 mA)", "ps1k", tb11, None, -40, corners=CORNERS3, temps=T3),
        spec("s19", "supply gain never above 0 dB (1 Hz..100 MHz, 1 mA): VIN ripple is never amplified", "psmax",
             tb11, None, 0, corners=CORNERS3, temps=T3),
        spec("s20", "dropout: at VIN 3.0 V and 10 mA VOUT within 1 % of its 3.3 V value", "abs(v30/v33-1)*100", tb2,
             None, 1, corners=CORNERS3, temps=T3),
    ]
    intent(c, ports, sides, notes, items, kinds={"IBIAS": "bias_in", "VSENSE": "signal_in", "VREF": "signal_in",
                                                  "VIN": "supply"})


# =====================================================================================================================
# 9. ana_vref_div: buffered resistor-ladder reference fractions (1/4, 1/2, 3/4 of VREF)
# =====================================================================================================================
@cell
def ana_vref_div():
    c = "ana_vref_div"
    s = Sch(c, LIB)
    ports = [("VDD", "iopin"), ("VSS", "iopin"), ("VREF", "ipin"), ("OUT75", "opin"), ("OUT50", "opin"),
             ("OUT25", "opin")]
    for n, k in ports:
        s.port(n, k)
    # unity-gain input buffer: ana_bgr_amp + PMOS common-source output stage (Miller-compensated), bias from VDD via RB
    res(s, "RB", "VDD", "ibn", L=50, kind="xhigh_po_0p35")
    s.nfet("MNB", d="ibn", g="ibn", s="VSS", W=8, L=2)
    s.inst(sym_ref("sky130_ana_ip", "ana_bgr_amp"), "XA", {"VDD": "VDD", "VSS": "VSS", "INP": "top", "INN": "VREF",
                                                  "IBN": "ibn", "OUT": "o1"})
    s.pfet("M6", d="top", g="o1", s="VDD", W=8, L=1, mult=2, model="pfet_01v8_lvt")
    s.nfet("M7", d="top", g="ibn", s="VSS", W=8, L=2, mult=2)
    res(s, "RZ", "top", "cz", L=6, kind="xhigh_po_0p35")     # ~35 kOhm: no overshoot with the wide ladder
    mim(s, "CC", "cz", "o1", W=32, L=32)
    # ladder: 4 equal wide xhigh_po units (~115 kOhm each; 5.73 x VD_RL um = ~1900 um^2 each for matching)
    for name, a, b2 in (("R4", "top", "OUT75"), ("R3", "OUT75", "OUT50"), ("R2", "OUT50", "OUT25"), ("R1", "OUT25", "VSS")):
        res(s, name, a, b2, L=VD_RL, kind=VD_RKIND)
    s.write()
    sides = symbol(c, ports)

    pins = {"VDD": "vdd", "VSS": "0", "VREF": "vref", "OUT75": "o75", "OUT50": "o50", "OUT25": "o25"}
    tb = "tb_ana_vref_div"
    t = Sch(tb, LIB)
    dut(t, c, "X1", pins)
    vsrc(t, "Vdd", "vdd", "0", "1.8")
    vsrc(t, "Vref", "vref", "0", "1.2")
    t.code("sim", "\n".join([
        ".dc Vref 0.6 1.4 0.01",
        ".meas dc a75 FIND v(o75) AT=1.2",
        ".meas dc a50 FIND v(o50) AT=1.2",
        ".meas dc a25 FIND v(o25) AT=1.2",
        ".meas dc b75 FIND v(o75) AT=0.8",
        ".meas dc b25 FIND v(o25) AT=0.8",
        ".meas dc c75 FIND v(o75) AT=1.3",
        ".meas dc c25 FIND v(o25) AT=1.3",
        ".meas dc iref FIND i(vref) AT=1.2",
        ".meas dc idd FIND i(vdd) AT=1.2",
        ".meas dc top FIND v(x1.top) AT=1.2",
    ]))
    t.write()
    tb2 = "tb_ana_vref_div_rout"                    # +-1 uA into OUT50
    t = Sch(tb2, LIB)
    dut(t, c, "X1", pins)
    vsrc(t, "Vdd", "vdd", "0", "1.8")
    vsrc(t, "Vref", "vref", "0", "1.2")
    isrc(t, "Iout", "0", "o50", "0")
    t.code("sim", "\n".join([
        ".dc Iout -1u 1u 0.1u",
        ".meas dc vlo FIND v(o50) AT=-1u",
        ".meas dc vhi FIND v(o50) AT=1u",
    ]))
    t.write()
    tb3 = "tb_ana_vref_div_step"                    # VREF step 1.0 -> 1.2 V: settling of the taps
    t = Sch(tb3, LIB)
    dut(t, c, "X1", pins)
    vsrc(t, "Vdd", "vdd", "0", "1.8")
    vsrc(t, "Vref", "vref", "0", "PWL(0 1.0 10u 1.0 10.01u 1.2)")
    for n in ("o75", "o50", "o25"):
        cap(t, "C" + n, n, "0", "0.2p")
    t.code("sim", "\n".join([".tran 2n 40u", ".meas tran ovs MAX v(o50) FROM=10u TO=40u",
                              ".meas tran vfin FIND v(o50) AT=39u",
                              ".meas tran tmx MAX v(x1.top) FROM=10u TO=40u",
                              ".meas tran tfin FIND v(x1.top) AT=39u"]))
    t.write()

    notes = f"""
Reference fractions: OUT75 / OUT50 / OUT25 = 3/4, 1/2, 1/4 of VREF (VREF 0.8..1.3 V, VDD 1.6..2.0 V). VREF drives only
the gate of a unity-gain buffer (ana_bgr_amp, ~8 uA tail, plus a PMOS common-source output stage, Miller 2 pF with
nulling resistor; bias from VDD through RB), so it can sit on a high-impedance reference such as ana_bgr. The buffer
output (node top) drives a ladder of 4 equal xhigh_po_5p73 units (L = {VD_RL} um, ~115 kOhm each, ~2.6 uA at 1.2 V).
The taps are NOT buffered: output resistance ~86 kOhm (OUT25 / OUT75) and ~115 kOhm (OUT50); use them for gates,
comparator inputs, or add a buffer. Supply current ~23 uA.
ACCURACY: nominal ratio errors are <= 0.2 percent (corners x temps). With device mismatch (Monte Carlo, 100 runs, tt) the
ladder units (5.73 um wide, ~1900 um^2 each: 0.08 percent sigma per unit in the PDK model) and the buffer offset
(~1.3 mV sigma, i.e. 0.11 percent of VREF on every tap) give: {VD_MC}
An earlier version used 0.35 x 20 um units (1.3 percent sigma each: OUT25 sigma 1.1 percent). Lay the four units out
interleaved / common-centroid with dummies, same orientation.
DYNAMICS: the buffer is stable with 0.2..10 pF per tap (closed-loop peaking <= 0.4 dB); after a 0.2 V VREF step its
output overshoots {VD_OVT} mV at most (spec s10). The taps settle with the ladder RC: 0.1 percent in ~0.3 us with
0.2 pF per tap, but ~10..12 us with 10 pF per tap (time constant ~1.6 us).
"""
    T3 = [-40, 27, 125]
    items = [
        spec("s1", "OUT50 = VREF/2 within 0.5 % (VREF 1.2 V, nominal)", "abs(a50/0.6-1)*100", tb, None, 0.5,
             corners=CORNERS3, temps=T3),
        spec("s2", "OUT75 = 3 VREF/4 within 0.5 % (nominal)", "abs(a75/0.9-1)*100", tb, None, 0.5, corners=CORNERS3,
             temps=T3),
        spec("s3", "OUT25 = VREF/4 within 0.5 % (nominal)", "abs(a25/0.3-1)*100", tb, None, 0.5, corners=CORNERS3,
             temps=T3),
        spec("s4", "VREF 0.8 V: OUT75 / OUT25 within 0.5 % of 0.6 / 0.2 V",
             "max(abs(b75/0.6-1), abs(b25/0.2-1))*100", tb, None, 0.5, corners=CORNERS3, temps=T3),
        spec("s5", "VREF 1.3 V: OUT75 / OUT25 within 0.5 % of 0.975 / 0.325 V",
             "max(abs(c75/0.975-1), abs(c25/0.325-1))*100", tb, None, 0.5, corners=CORNERS3, temps=T3),
        spec("s6", "OUT50 output resistance under 130 kOhm", "(vhi-vlo)/2e-6", tb2, None, 130e3, corners=CORNERS3),
        spec("s7", "VREF input current under 1 nA", "abs(iref)", tb, None, 1e-9, corners=CORNERS3, temps=T3),
        spec("s8", "supply current under 40 uA", "-idd", tb, None, 40e-6, corners=CORNERS3, temps=T3),
        spec("s9", "OUT50 settles to 0.1 % within 10 us of a 1.0 -> 1.2 V VREF step (0.2 pF per tap)",
             "settle(v(o50), tol=0.6m, from=10.01u)", tb3, None, 10e-6, corners=CORNERS3),
        spec("s10", "buffer stable: buffer output (top) overshoot after the 0.2 V VREF step (1.0 -> 1.2 V, 0.2 pF per "
             "tap) under 20 mV (10 % of the step)", "(tmx-tfin)*1000", tb3, None, 20, corners=CORNERS3, temps=T3),
        spec("s11", "worst tap error |OUT75/0.9|, |OUT50/0.6|, |OUT25/0.3| - 1 under 0.5 % INCLUDING MISMATCH: judge "
             f"with check_specs mismatch {{runs: 100}} at tt, yield 100 % ({VD_S11})",
             "max(abs(a75/0.9-1), abs(a50/0.6-1), abs(a25/0.3-1))*100", tb, None, 0.5, corners=CORNERS3),
        spec("s12", "buffer offset |top - VREF| under 5 mV (judge with mismatch {runs: 100}: sigma ~1.3 mV)",
             "abs(top-1.2)*1000", tb, None, 5, corners=CORNERS3, temps=T3),
    ]
    intent(c, ports, sides, notes, items)


VD_RKIND, VD_RL = "xhigh_po_5p73", 330
VD_MC = ("OUT75 / OUT50 / OUT25 error sigma 0.11 / 0.11 / 0.12 percent (worst of 100 runs 0.39 percent), the "
         "ladder ratio alone 0.04 percent, buffer offset sigma 1.3 mV (worst 4.3 mV): 3 sigma ~0.35 percent, within the "
         "0.5 percent spec (s11, judged with mismatch).")
VD_S11 = "worst of 100 runs 0.39 percent"
VD_OVT = "0.3"


# =====================================================================================================================
# 6. ana_ring_osc: 7-stage ring with enable and output buffer
# =====================================================================================================================
def _inv(s, name, a, y, wn=1, wp=2, l=0.15, nmodel="nfet_01v8", pmodel="pfet_01v8"):
    s.nfet(name + "N", d=y, g=a, s="VSS", W=wn, L=l, model=nmodel)
    s.pfet(name + "P", d=y, g=a, s="VDD", W=wp, L=l, model=pmodel)


def _nand2(s, name, a, b, y, wn=2, wp=2, l=0.15):
    s.nfet(name + "NA", d=y, g=a, s=name.lower() + "_m", W=wn, L=l)
    s.nfet(name + "NB", d=name.lower() + "_m", g=b, s="VSS", W=wn, L=l)
    s.pfet(name + "PA", d=y, g=a, s="VDD", W=wp, L=l)
    s.pfet(name + "PB", d=y, g=b, s="VDD", W=wp, L=l)


def _nor2(s, name, a, b, y, wn=1, wp=4, l=0.15):
    s.nfet(name + "NA", d=y, g=a, s="VSS", W=wn, L=l)
    s.nfet(name + "NB", d=y, g=b, s="VSS", W=wn, L=l)
    s.pfet(name + "PA", d=name.lower() + "_m", g=a, s="VDD", W=wp, L=l)
    s.pfet(name + "PB", d=y, g=b, s=name.lower() + "_m", W=wp, L=l)


@cell
def ana_ring_osc():
    c = "ana_ring_osc"
    s = Sch(c, LIB)
    ports = [("VDD", "iopin"), ("VSS", "iopin"), ("EN", "ipin"), ("OUT", "opin")]
    for n, k in ports:
        s.port(n, k)
    L = 0.48  # ring stages: 0.5 -> 0.48 for the extracted wiring load (post-layout frequency margin)
    _nand2(s, "XG1", "EN", "n7", "n1", wn=2, wp=2, l=L)
    for k in range(2, 8):
        _inv(s, f"XI{k}", f"n{k - 1}", f"n{k}", wn=1, wp=2, l=L)
    _inv(s, "XB1", "n7", "b1", wn=1, wp=2, l=0.15)
    _inv(s, "XB2", "b1", "b2", wn=2, wp=4, l=0.15)
    _inv(s, "XB3", "b2", "OUT", wn=4, wp=8, l=0.15)
    s.write()
    sides = symbol(c, ports)

    pins = {"VDD": "vdd", "VSS": "0", "EN": "en", "OUT": "out"}
    tb = "tb_ana_ring_osc"
    t = Sch(tb, LIB)
    dut(t, c, "X1", pins)
    vsrc(t, "Vdd", "vdd", "0", "1.8")
    vsrc(t, "Ven", "en", "0", "PWL(0 0 5n 0 5.1n 1.8 150n 1.8 150.1n 0)")
    cap(t, "CL", "out", "0", "50f")
    t.code("sim", "\n".join([
        ".tran 10p 200n",
        ".meas tran tper TRIG v(out) VAL=0.9 RISE=5 TARG v(out) VAL=0.9 RISE=10",
        ".meas tran thi TRIG v(out) VAL=0.9 RISE=5 TARG v(out) VAL=0.9 FALL=5",
        ".meas tran iavg AVG i(vdd) FROM=60n TO=140n",
        ".meas tran voff FIND v(out) AT=199n",
        ".meas tran ioff AVG i(vdd) FROM=180n TO=199n",
    ]))
    t.write()

    notes = """
Enable-able ring oscillator: NAND2 (EN) + 6 inverters (all L = 0.5 um, NMOS 1 / PMOS 2 um; NAND 2 / 2 um) = 7
inverting stages, then a 3-inverter tapered buffer (min L) to OUT. EN = 0 stops it with OUT = 0 (no static current).
Frequency ~390 MHz at tt / 1.8 V / 27 C (324 ss, 455 ff; -8 % from -40 to 125 C) and it moves with supply: use it
as a clock for tests, a seed for a PLL / DLL, or a process monitor, not as a timing reference (see ana_relax_osc). OUT
drives ~50 fF with rail-to-rail swing. Supply current ~ C V f (see specs).
"""
    f = "5/tper"
    items = [
        spec("s1", "frequency per corner at 1.8 V, 27 C (tt 330..450 MHz, ss 270..380, ff 390..520)", f, tb,
             330e6, 450e6, corners={"tt": {}, "ss": {"min": 270e6, "max": 380e6}, "ff": {"min": 390e6, "max": 520e6}}),
        spec("s2", "frequency over -40..125 C stays within 250..550 MHz (tt/ss/ff)", f, tb, 250e6, 550e6,
             corners=CORNERS3, temps=[-40, 27, 125]),
        spec("s3", "duty cycle 40..60 %", "thi/(tper/5)*100", tb, 40, 60, corners=CORNERS3, temps=[-40, 27, 125]),
        spec("s4", "disabled: OUT low (under 50 mV)", "voff", tb, None, 0.05, corners=CORNERS3),
        spec("s5", "disabled: supply current under 100 nA (27 C)", "abs(ioff)", tb, None, 100e-9, corners=CORNERS3),
        spec("s6", "running supply current under 300 uA (50 fF load)", "-iavg", tb, None, 300e-6,
             corners=CORNERS3, temps=[-40, 27, 125]),
    ]
    intent(c, ports, sides, notes, items)


# =====================================================================================================================
# 5. ana_por: power-on reset (VDD detector + RC delay + Schmitt trigger)
# =====================================================================================================================
POR_RT1, POR_RT2, POR_RB = 70, 390, 60      # um: RT1, RT2 high_po_0p35 (~1.17 kOhm/um), RB xhigh_po_0p35 (~5.8 kOhm/um)
POR_MPDW, POR_MPDL, POR_MPDLVT = 0.42, 1, 1  # vc discharge device (lvt): small for low leakage / VDD coupling into vc


@cell
def ana_por():
    c = "ana_por"
    s = Sch(c, LIB)
    ports = [("VDD", "iopin"), ("VSS", "iopin"), ("RST_N", "opin")]
    for n, k in ports:
        s.port(n, k)
    # divider VDD -> nd: RT1 (shorted by MH once released: hysteresis) + RT2 (high_po, +TC) over RB (xhigh_po, -TC)
    res(s, "RT1", "VDD", "nt", L=POR_RT1, kind="high_po_0p35")
    res(s, "RT2", "nt", "nd", L=POR_RT2, kind="high_po_0p35")
    res(s, "RB", "nd", "VSS", L=POR_RB, kind="xhigh_po_0p35")
    s.pfet("MH", d="nt", g="rstb", s="VDD", W=1, L=0.5)
    # detector: MD pulls det low once nd > Vth; det has a resistive pull-up (works from VDD = 0)
    res(s, "RPU", "VDD", "det", L=400, kind="xhigh_po_0p35")
    s.nfet("MD", d="det", g="nd", s="VSS", W=2, L=1)
    # delay: det low -> MPC on -> RD charges CD; det high -> MDC discharges it
    s.pfet("MPC", d="rc", g="det", s="VDD", W=1, L=0.5)
    res(s, "RD", "rc", "vc", L=350, kind="xhigh_po_0p35")
    s.nfet("MDC", d="vc", g="det", s="VSS", W=1, L=0.5)
    mim(s, "CD", "vc", "VSS", W=50, L=50)
    # power loss: MPD (gate and bulk on VDD, source on vc) and its p+/n-well junction let vc follow VDD down, so a
    # short outage (VDD to 0 for >= 1 us) discharges CD and gives a reset pulse again when VDD returns
    s.pfet("MPD", d="VDD", g="VDD", s="vc", b="VDD", W=POR_MPDW, L=POR_MPDL,
           model="pfet_01v8_lvt" if POR_MPDLVT else "pfet_01v8")
    # Schmitt trigger on vc (inverting) -> sch; RST_N = not sch; rstb = not RST_N
    s.nfet("MSN1", d="sx", g="vc", s="VSS", W=1, L=0.5)
    s.nfet("MSN2", d="sch", g="vc", s="sx", W=1, L=0.5)
    s.nfet("MSN3", d="VDD", g="sch", s="sx", W=1, L=0.5)
    s.pfet("MSP1", d="sy", g="vc", s="VDD", W=2, L=0.5, model="pfet_01v8_lvt")
    s.pfet("MSP2", d="sch", g="vc", s="sy", W=2, L=0.5, model="pfet_01v8_lvt")
    s.pfet("MSP3", d="VSS", g="sch", s="sy", W=2, L=0.5, model="pfet_01v8_lvt")
    _inv(s, "XO", "sch", "RST_N", wn=2, wp=4, l=0.15)
    _inv(s, "XH", "RST_N", "rstb", wn=0.5, wp=1, l=0.15)
    s.write()
    sides = symbol(c, ports)

    pins = {"VDD": "vdd", "VSS": "0", "RST_N": "rst_n"}

    def tbase(name, pwl, lines):
        t = Sch(name, LIB)
        dut(t, c, "X1", pins)
        vsrc(t, "Vdd", "vdd", "0", f"PWL({pwl})")
        cap(t, "CL", "rst_n", "0", "100f")
        resi(t, "RH1", "vdd", "vh", "1Meg")         # vh = VDD / 2 (reference for the crossing)
        resi(t, "RH2", "vh", "0", "1Meg")
        t.code("sim", "\n".join(lines))
        t.write()

    tb = "tb_ana_por"                                   # fast ramp: 0 -> 1.8 V in 10 us
    tbase(tb, "0 0 10u 1.8 200u 1.8", [
        ".tran 20n 200u",
        ".meas tran tdel TRIG v(vdd) VAL=1.5 RISE=1 TARG v(rst_n) VAL=0.9 RISE=1",
        ".meas tran vfin FIND v(rst_n) AT=199u",
        ".meas tran rstmax MAX v(rst_n) FROM=3.3u TO=8.3u",
    ])
    tb2 = "tb_ana_por_slow"                             # slow ramp 0 -> 1.8 V in 2 ms, then a brown-out dip to 1.0 V
    tbase(tb2, "0 0 2m 1.8 3m 1.8 3.1m 1.0 3.3m 1.0 3.4m 1.8 4m 1.8", [
        ".tran 200n 4m",
        ".meas tran trel WHEN v(rst_n)=v(vh) RISE=1 TD=0.67m",
        ".meas tran vrel FIND v(vdd) WHEN v(rst_n)=v(vh) RISE=1 TD=0.67m",
        ".meas tran vfall FIND v(vdd) WHEN v(rst_n)=v(vh) FALL=1 TD=2.5m",
        ".meas tran rstmax MAX v(rst_n) FROM=0.67m TO=1.22m",
        ".meas tran dipmax MAX v(rst_n) FROM=3.12m TO=3.3m",
        ".meas tran trel2 WHEN v(rst_n)=v(vh) RISE=1 TD=3.15m",
        ".meas tran idd FIND i(vdd) AT=2.9m",
    ])
    tb3 = "tb_ana_por_vfast"                            # very fast ramp: 0 -> 1.8 V in 100 ns
    tbase(tb3, "0 0 100n 1.8 100u 1.8", [
        ".tran 10n 100u",
        ".meas tran tdel TRIG v(vdd) VAL=1.5 RISE=1 TARG v(rst_n) VAL=0.9 RISE=1",
        ".meas tran rstmax MAX v(rst_n) FROM=0 TO=1u",
    ])

    tb4 = "tb_ana_por_cycle"                           # power cycle: VDD 1.8 -> 0 in 100 ns, off for 1 us, back in 50 ns
    tbase(tb4, "0 0 10u 1.8 99.9u 1.8 100u 0 101u 0 101.05u 1.8 200u 1.8", [
        ".tran 10n 200u",
        ".meas tran trel1 WHEN v(rst_n)=v(vh) RISE=1",
        ".meas tran tlow WHEN v(rst_n)=0.9 FALL=1 TD=50u",
        ".meas tran trel2 WHEN v(rst_n)=v(vh) RISE=1 TD=101.1u",
        ".meas tran vend FIND v(rst_n) AT=199u",
    ])

    notes = """
Power-on reset for a 1.8 V supply. RST_N is low while VDD is below the release threshold (~1.45 V at tt; 1.38..1.54 V
over corners and -40..125 C) and goes high ~11 us (RC; 9.5..13 us) after VDD crosses it; it falls again on a brown-out
(VDD below ~1.27 V; 1.20..1.35 V, ~170 mV hysteresis).
Detector: divider RT1 + RT2 (high_po) over RB (xhigh_po) into the gate of MD; the resistor TCs partly cancel MD's Vth
drift. MH shorts RT1 while RST_N is high (hysteresis). Delay: RD (xhigh_po, ~2 MOhm) charges CD (MIM 5 pF) through
MPC once the detector fires; MDC discharges it while VDD is low but above ~0.6 V. When VDD collapses towards 0, MPD
(pfet_01v8_lvt, source on vc, gate / n-well on VDD) and its p+/n-well junction let vc follow VDD down, so even a
1 us outage to 0 V gives a full reset pulse (7..12.5 us) when VDD returns (before 2026-11-23 vc stayed charged and
outages up to ~10 us gave only a 30 ns glitch). A Schmitt trigger and an inverter drive RST_N (it can
drive a few hundred fF; buffer it for a large reset net). Resistive pull-ups keep every node defined from VDD = 0.
The threshold follows MD's Vth (corner and temperature: ~1.3..1.6 V, see specs); it is not a precision supervisor.
Supply current ~4 uA when released. Below ~0.5 V nothing switches and RST_N may follow VDD part way (harmless:
no logic works there).
"""
    T3 = [-40, 27, 125]
    items = [
        spec("s1", "release threshold (slow 2 ms ramp, RST_N crosses VDD/2) 1.35..1.6 V at 27 C (tt/ss/ff)",
             "vrel", tb2, 1.35, 1.6, corners=CORNERS3, missing="fail"),
        spec("s2", "release threshold 1.2..1.7 V over -40..125 C", "vrel", tb2, 1.2, 1.7, corners=CORNERS3, temps=T3,
             missing="fail"),
        spec("s3", "RST_N held low (under 0.3 V) while the slow ramp is between 0.6 and 1.1 V", "rstmax", tb2, None, 0.3,
             corners=CORNERS3, temps=T3),
        spec("s4", "brown-out: a dip to 1.0 V pulls RST_N low (under 0.2 V)", "dipmax", tb2, None, 0.2,
             corners=CORNERS3, temps=T3),
        spec("s5", "brown-out: RST_N released again after the dip", "trel2", tb2, 3.3e-3, 3.6e-3, corners=CORNERS3,
             temps=T3, missing="fail"),
        spec("s4b", "brown-out threshold (RST_N falls) 1.1..1.5 V", "vfall", tb2, 1.1, 1.5, corners=CORNERS3, temps=T3,
             missing="fail"),
        spec("s6", "release delay after a 10 us ramp (from VDD = 1.5 V) 3..40 us", "tdel", tb, 3e-6, 40e-6,
             corners=CORNERS3, temps=T3, missing="fail"),
        spec("s7", "release delay after a 100 ns ramp 3..40 us", "tdel", tb3, 3e-6, 40e-6, corners=CORNERS3,
             temps=T3, missing="fail"),
        spec("s8", "RST_N low (under 0.2 V) during a 10 us ramp from VDD = 0.6 V to 1.5 V", "rstmax", tb, None, 0.2,
             corners=CORNERS3, temps=T3),
        spec("s9", "released supply current under 5 uA", "-idd", tb2, None, 5e-6, corners=CORNERS3, temps=T3),
        spec("s10", "power cycle (VDD 1.8 -> 0 V in 100 ns, off 1 us, back in 50 ns): reset pulse after VDD returns "
             "at least 5 us", "trel2-101.05e-6", tb4, 5e-6, None, corners=CORNERS3, temps=T3, missing="fail"),
        spec("s11", "power cycle: RST_N released again at the end (over 1.7 V)", "vend", tb4, 1.7, None,
             corners=CORNERS3, temps=T3),
    ]
    intent(c, ports, sides, notes, items)


# =====================================================================================================================
# 7. ana_relax_osc (+ its comparator ana_rosc_cmp): RC relaxation oscillator, ~2 MHz
# =====================================================================================================================
@cell
def ana_rosc_cmp():
    """Continuous-time comparator: NMOS lvt 5T OTA (tail 2x the IBN diode current), a matched PMOS common-source second
    stage (balanced at INP = INN: no systematic offset) and an inverter. OUT = INP > INN."""
    c = "ana_rosc_cmp"
    s = Sch(c, LIB)
    ports = [("VDD", "iopin"), ("VSS", "iopin"), ("INP", "ipin"), ("INN", "ipin"), ("IBN", "ipin"), ("EN", "ipin"),
             ("OUT", "opin")]
    for n, k in ports:
        s.port(n, k)
    s.pfet("M6", d="o1", g="EN", s="VDD", W=0.5, L=0.15)          # EN = 0: o1 high (no floating gate)
    s.nfet("M1", d="d1", g="INP", s="tail", W=CMP_WN, L=0.5, model="nfet_01v8_lvt")
    s.nfet("M2", d="o1", g="INN", s="tail", W=CMP_WN, L=0.5, model="nfet_01v8_lvt")
    s.pfet("M3", d="d1", g="d1", s="VDD", W=4, L=CMP_LP, model="pfet_01v8_lvt")
    s.pfet("M4", d="o1", g="d1", s="VDD", W=4, L=CMP_LP, model="pfet_01v8_lvt")
    s.nfet("M5", d="tail", g="IBN", s="VSS", W=4, L=1)
    # second stage: M7 = M4 (same W/L, same Vsg at balance) against M8 = 1x the IBN diode (= M4's current): the stage
    # trips exactly where the OTA is balanced, so the comparator has no systematic offset (the old inverter-only
    # version tripped ~15 mV early)
    s.pfet("M7", d="o2", g="o1", s="VDD", W=4, L=CMP_LP, model="pfet_01v8_lvt")
    s.nfet("M8", d="o2", g="IBN", s="VSS", W=2, L=1)
    _inv(s, "XIE", "EN", "enbi", wn=0.42, wp=0.84)
    s.nfet("M9", d="o2", g="enbi", s="VSS", W=0.42, L=0.15)       # EN = 0 (IBN off): o2 low, OUT high
    _inv(s, "XI2", "o2", "OUT", wn=1, wp=2, l=0.15)
    s.write()
    sides = symbol(c, ports)

    # testbench: offset at the oscillator thresholds and at the CM range ends, delay at the oscillator's ramp
    tb = "tb_ana_rosc_cmp"
    t = Sch(tb, LIB)
    vsrc(t, "Vdd", "vdd", "0", "1.8")
    isrc(t, "Ib", "vdd", "ib", CMP_IB)
    t.nfet("MB", d="ib", g="ib", s="0", b="0", W=2, L=1)            # same diode as MNB in ana_relax_osc
    meas = [".tran 20n 41u"]
    for x, vn in CMP_CM:
        tri = f"PWL(0 {vn - 0.05:g} 0.5u {vn - 0.05:g} 20.5u {vn + 0.05:g} 40.5u {vn - 0.05:g})"
        vsrc(t, f"Vn{x}", f"n{x}", "0", f"{vn:g}")
        vsrc(t, f"Vp{x}", f"p{x}", "0", tri)
        cap(t, f"Co{x}", f"o{x}", "0", "10f")
        dut(t, c, f"X{x}", {"VDD": "vdd", "VSS": "0", "INP": f"p{x}", "INN": f"n{x}", "IBN": "ib", "EN": "vdd",
                            "OUT": f"o{x}"})
        meas += [f".meas tran tu{x} WHEN v(o{x})=0.9 RISE=1", f".meas tran td{x} WHEN v(o{x})=0.9 FALL=1 TD=20.5u"]
    t.code("sim", "\n".join(meas))
    t.write()
    tb2 = "tb_ana_rosc_cmp_dly"                      # INP ramps through INN at the oscillator's slope (1.17 V/us)
    t = Sch(tb2, LIB)
    vsrc(t, "Vdd", "vdd", "0", "1.8")
    isrc(t, "Ib", "vdd", "ib", CMP_IB)
    t.nfet("MB", d="ib", g="ib", s="0", b="0", W=2, L=1)
    for x, vn, a, b in (("r", 1.08, 0.98, 1.18), ("f", 0.72, 0.82, 0.62)):
        vsrc(t, f"Vn{x}", f"n{x}", "0", f"{vn:g}")
        vsrc(t, f"Vp{x}", f"p{x}", "0", f"PWL(0 {a:g} 0.5u {a:g} {0.5e-6 + 0.2 / 1.17e6:.6g} {b:g})")
        cap(t, f"Co{x}", f"o{x}", "0", "10f")
        dut(t, c, f"X{x}", {"VDD": "vdd", "VSS": "0", "INP": f"p{x}", "INN": f"n{x}", "IBN": "ib", "EN": "vdd",
                            "OUT": f"o{x}"})
    t.code("sim", "\n".join([".tran 10p 1.2u",
                             ".meas tran tdr TRIG v(pr) VAL=1.08 RISE=1 TARG v(or) VAL=0.9 RISE=1",
                             ".meas tran tdf TRIG v(pf) VAL=0.72 FALL=1 TARG v(of) VAL=0.9 FALL=1"]))
    t.write()

    notes = f"""
Comparator inside ana_relax_osc: NMOS lvt input pair ({CMP_WN}/0.5) with a PMOS lvt mirror load (4/{CMP_LP}), NMOS tail 4/1
(2x an IBN diode of W/L 2/1), a matched second stage (pfet_01v8_lvt 4/{CMP_LP} = the load, against 1x the diode current)
and an output inverter. OUT is high when INP > INN. The second stage is balanced exactly where the OTA is, so the systematic
offset is small ({CMP_OS}); mismatch adds {CMP_MM}. Input common mode 0.55..1.25 V at VDD 1.8 V (checked:
offset within spec at INN 0.6 / 0.72 / 1.08 / 1.2 V). Bias: a current sourced into IBN (~4.3 uA in ana_relax_osc).
Delay at the oscillator's 1.17 V/us ramp: {CMP_DLY}. EN = 0 (with IBN off) pulls the OTA output high and the second stage
low (OUT = 1), so no gate floats; it draws no current then.
"""
    T3 = [-40, 27, 125]
    items = []
    for x, vn in CMP_CM:
        items.append(spec(f"s{len(items) + 1}", f"systematic offset at INN {vn} V (mean of the up / down trips of a "
                          "+-50 mV, 5 mV/us INP ramp) within +-5 mV",
                          f"((tu{x}-0.5e-6)-(td{x}-20.5e-6))*5e3/2*1000", tb, -5, 5,
                          corners=CORNERS3, temps=T3, missing="fail"))
    items += [
        spec("s5", "offset at INN 1.08 V within +-30 mV INCLUDING MISMATCH: judge with check_specs mismatch "
             f"{{runs: 100}} at tt ({CMP_MM})",
             "((tuh-0.5e-6)-(tdh-20.5e-6))*5e3/2*1000", tb, -30, 30,
             corners=CORNERS3, missing="fail"),
        spec("s6", "delay, INP rising through INN = 1.08 V at 1.17 V/us, under 25 ns (5 % of a period)", "tdr", tb2, None, 25e-9,
             corners=CORNERS3, temps=T3, missing="fail"),
        spec("s7", "delay, INP falling through INN = 0.72 V at 1.17 V/us, under 25 ns", "tdf", tb2, None, 25e-9,
             corners=CORNERS3, temps=T3, missing="fail"),
    ]
    intent(c, ports, sides, notes, items, kinds={"IBN": "bias_in"})


CMP_IB = "4.3u"     # ~ (1.8 - 0.75) V / RBI in ana_relax_osc
CMP_WN, CMP_LP = 8, 1     # input pair W (L 0.5), load / second-stage pMOS L (W 4): area for matching
CMP_CM = [("l", 0.6), ("m", 0.72), ("h", 1.08), ("u", 1.2)]
CMP_OS = "within +-1 mV at tt/ss/ff, -40..125 C, INN 0.6..1.2 V; the earlier inverter-only version tripped 8..28 mV early"
CMP_MM = "a random offset of 6 mV sigma (mismatch, 100 runs, tt: -14..+14 mV)"
CMP_DLY = "13..18 ns rising, 10..12.5 ns falling (~8.6 uA tail)"


@cell
def ana_relax_osc():
    c = "ana_relax_osc"
    s = Sch(c, LIB)
    ports = [("VDD", "iopin"), ("VSS", "iopin"), ("EN", "ipin"), ("CLK", "opin")]
    for n, k in ports:
        s.port(n, k)
    _inv(s, "XE", "EN", "enb", wn=0.5, wp=1)
    # enable switches: ladder and comparator bias only draw current when EN = 1
    s.pfet("MSL", d="lt", g="enb", s="VDD", W=2, L=0.15)
    s.pfet("MSB", d="bt", g="enb", s="VDD", W=1, L=0.15)
    # threshold ladder: 5 equal units -> vh = 0.6 VDD, vl = 0.4 VDD; CFH / CFL low-pass vh / vl (time constant ~RO_TF)
    # against fast supply ripple (the RC node cannot follow it, the thresholds should not either)
    for k, (a, b) in enumerate([("lt", "l4"), ("l4", "vh"), ("vh", "vl"), ("vl", "l1"), ("l1", "VSS")]):
        res(s, f"RL{k}", a, b, L=RO_RL, kind="xhigh_po_0p35")
    mim(s, "CFH", "vh", "VSS", W=RO_CF, L=RO_CF)
    mim(s, "CFL", "vl", "VSS", W=RO_CF, L=RO_CF)
    # comparator bias ~4.3 uA (diode) -> 8.6 uA tail
    res(s, "RBI", "bt", "ibn", L=42, kind="xhigh_po_0p35")
    s.nfet("MNB", d="ibn", g="ibn", s="VSS", W=2, L=1)
    s.inst(sym_ref("sky130_ana_ip", "ana_rosc_cmp"), "XC", {"VDD": "VDD", "VSS": "VSS", "INP": "vc", "INN": "vth",
                                                   "IBN": "ibn", "EN": "EN", "OUT": "cmp"})
    # chg = EN and not cmp (NOR of cmp and enb); vth = vh while charging, vl while discharging
    _nor2(s, "XN", "cmp", "enb", "chg", wn=0.5, wp=2)
    _inv(s, "XCB", "chg", "chgb", wn=0.5, wp=1)
    # low-Vt transmission gates: with regular devices both halves of the vh gate are nearly off at VDD 1.6 V, ss, -40 C
    # (Vgs = VDD - 0.6 VDD for the nMOS, 0.6 VDD for the pMOS), vth lagged after each switch and f dropped ~9 %
    s.nfet("MTH1", d="vth", g="chg", s="vh", W=2, L=0.15, model="nfet_01v8_lvt")
    s.pfet("MTH1P", d="vth", g="chgb", s="vh", W=2, L=0.35, model="pfet_01v8_lvt")
    s.nfet("MTH2", d="vth", g="chgb", s="vl", W=2, L=0.15, model="nfet_01v8_lvt")
    s.pfet("MTH2P", d="vth", g="chg", s="vl", W=2, L=0.35, model="pfet_01v8_lvt")
    # RC: the driver output rm charges / discharges CT through RT = RTX (xhigh_po) || RTH (high_po): opposite TCs
    # cancel. In parallel (not in series) there is no node between the two resistor types, whose opposite voltage
    # coefficients gave ngspice a spurious solution at +-1e5 V there. (The drive node keeps the name rm so the
    # verification testbenches' sanity measure on v(x.rm) still reads it.)
    _inv(s, "XD1", "chg", "drvb", wn=1, wp=2)
    _inv(s, "XD2", "drvb", "rm", wn=2, wp=4)
    res(s, "RTX", "rm", "vc", L=RTX_L, kind="xhigh_po_0p35")
    res(s, "RTH", "rm", "vc", L=RTH_L, kind="high_po_0p35")
    mim(s, "CT", "vc", "VSS", W=CT_W, L=CT_W)
    # output buffer
    _inv(s, "XO1", "chg", "ob", wn=1, wp=2)
    _inv(s, "XO2", "ob", "CLK", wn=2, wp=4)
    # end dummy of the ladder's resistor row in the layout, one unit (L 30 um) with every terminal on VSS
    res(s, "RDUM", "VSS", "VSS", L=RO_RL // 2, kind="xhigh_po_0p35")
    s.write()
    sides = symbol(c, ports)

    pins = {"VDD": "vdd", "VSS": "0", "EN": "en", "CLK": "clk"}
    tb = "tb_ana_relax_osc"
    t = Sch(tb, LIB)
    dut(t, c, "X1", pins)
    vsrc(t, "Vdd", "vdd", "0", "1.8")
    # EN = VDD x (0 -> 1 at 1 us, -> 0 at 12 us): EN follows VDD when the condition sweeps Vdd
    vsrc(t, "Venn", "enn", "0", "PWL(0 0 1u 0 1.001u 1 12u 1 12.001u 0)")
    t.inst("devices/bsource.sym", "Ben", {"p": "en", "m": "0"}, VAR="V", FUNC="v(vdd)*v(enn)")
    cap(t, "CL", "clk", "0", "100f")
    t.code("sim", "\n".join([
        ".tran 1n 30u",
        ".meas tran tper TRIG v(clk) VAL=0.9 RISE=6 TARG v(clk) VAL=0.9 RISE=16",
        ".meas tran thi TRIG v(clk) VAL=0.9 RISE=8 TARG v(clk) VAL=0.9 FALL=8",
        ".meas tran tp1 TRIG v(clk) VAL=0.9 RISE=8 TARG v(clk) VAL=0.9 RISE=9",
        ".meas tran iavg AVG i(vdd) FROM=4u TO=11u",
        ".meas tran voff FIND v(clk) AT=29.9u",
        ".meas tran ioff AVG i(vdd) FROM=25u TO=29.9u",
        ".meas tran tfirst TRIG v(en) VAL=0.9 RISE=1 TARG v(clk) VAL=0.9 FALL=1",
        ".meas tran rmx MAX v(x1.vc)",
        ".meas tran rmn MIN v(x1.vc)",
    ]))
    t.write()
    tb2 = "tb_ana_relax_osc_ripple"                 # 50 mV supply ripple at 1.1 MHz (near f): period spread
    t = Sch(tb2, LIB)
    dut(t, c, "X1", pins)
    vsrc(t, "Vdd", "vdd", "0", "SIN(1.8 0.05 1.1Meg)")
    vsrc(t, "Ven", "en", "0", "PWL(0 0 0.5u 0 0.501u 1.75)")
    cap(t, "CL", "clk", "0", "100f")
    per = [f".meas tran p{k} TRIG v(clk) VAL=0.9 RISE={k} TARG v(clk) VAL=0.9 RISE={k + 1}" for k in range(8, 38)]
    t.code("sim", "\n".join([".tran 1n 22u"] + per))
    t.write()

    notes = f"""
RC relaxation oscillator, target 2.0 MHz, 1.8 V (1.6..2.0 V). A CMOS driver (output node rm) charges / discharges CT
(MIM ~2 pF) through RT = xhigh_po (~{RO_RX} kOhm) in PARALLEL with high_po (~{RO_RH} kOhm): their opposite TCs cancel to
first order, and with no node between the two types the simulator cannot run away (the earlier series version had a
spurious solution at +-1e5 V at the middle node). One comparator (ana_rosc_cmp: NMOS lvt OTA + matched second stage,
no systematic offset, ~8.6 uA tail) compares vc with a threshold switched between 0.6 VDD (charging) and 0.4 VDD
(discharging) by transmission gates on a 5-unit ladder, so f = 1 / (2 RC ln 1.5) independent of slow VDD changes;
comparator delay adds a few %. CLK is the buffered charge phase (~50 % duty); it drives ~100 fF.
EN = 0 stops it (CLK = 0, vc discharged) and opens the ladder and bias switches (no static current). After EN rises the
thresholds settle with the ladder filter (~{RO_TF} us) and the first CLK high phase is longer (vc starts at 0); the
frequency is within ~1 % after ~3 us. Supply current ~{RO_IDD} uA running (1.8 V, tt). Drive EN with VDD-level logic.
SUPPLY RIPPLE: the thresholds are low-passed (CFH / CFL on the ladder, ~{RO_TF} us): {RO_RIP}
PROCESS SPREAD (not in the PDK's tt/ss/ff MOSFET corners, which s1..s3 use): the frequency follows R and C. With the
model library's resistor / MIM corners (ngspice with `.lib ... hh` etc.): {RO_RC}
Untrimmed, plan for -22 / +30 %: trim RT (e.g. a binary-weighted series string, +-35 % range) for an absolute frequency;
1.8..2.2 MHz assumes a trimmed RT (or typical R / C). Mismatch alone: {RO_MM}
"""
    f = "10/tper"
    T3 = [-40, 27, 125]
    items = [
        spec("s1", "frequency 1.8..2.2 MHz at 1.8 V, 27 C (MOSFET corners tt/ss/ff; typical R / C)", f, tb, 1.8e6,
             2.2e6, corners=CORNERS3),
        spec("s2", "frequency 1.7..2.3 MHz over -40..125 C (tt/ss/ff)", f, tb, 1.7e6, 2.3e6, corners=CORNERS3,
             temps=T3),
        spec("s3", "frequency 1.7..2.3 MHz at VDD 1.6 and 2.0 V (EN = VDD), -40..125 C", f, tb, 1.7e6, 2.3e6,
             corners=CORNERS3, temps=T3, conditions={f"{tb}/Vdd.value": ["1.6", "2.0"]}),
        spec("s4", "CLK duty cycle 45..55 %", "thi/tp1*100", tb, 45, 55, corners=CORNERS3, temps=T3),
        spec("s5", "disabled: CLK low (under 50 mV)", "voff", tb, None, 0.05, corners=CORNERS3, temps=T3),
        spec("s6", "disabled: supply current under 100 nA (27 C)", "abs(ioff)", tb, None, 100e-9, corners=CORNERS3),
        spec("s7", "running supply current under 50 uA", "-iavg", tb, None, 50e-6, corners=CORNERS3, temps=T3),
        spec("s8", "sanity: RC node vc stays within -0.3..2.3 V (no numerical runaway)", "max(rmx-2.3, -0.3-rmn)", tb,
             None, 0, corners=CORNERS3, temps=T3),
        spec("s9", "50 mV supply ripple at 1.1 MHz: period spread (max - min of 30 periods) under 5 % of the mean",
             "(max(" + ", ".join(f"p{k}" for k in range(8, 38)) + ")-min(" + ", ".join(f"p{k}" for k in range(8, 38))
             + "))/((" + "+".join(f"p{k}" for k in range(8, 38)) + ")/30)*100", tb2, None, 5, corners=CORNERS3),
        spec("s10", "frequency mismatch: within 1.8..2.2 MHz at tt 27 C including MISMATCH (judge with check_specs "
             f"mismatch {{runs: 40}}; {RO_MM})", f, tb, 1.8e6, 2.2e6, corners=CORNERS3),
    ]
    intent(c, ports, sides, notes, items)


RTX_L, RTH_L, CT_W = 147.5, 367, 31.6
RO_RL, RO_CF = 60, 24.5        # ladder unit (xhigh_po_0p35, ~343 kOhm) and filter caps (~1.2 pF each)
RO_RX, RO_RH, RO_TF, RO_IDD = "840", "410", "0.5", "19"
RO_RIP = ("50 mV at 1.1 MHz (near f) moves the period by 2.2 % peak-to-peak / 0.7 % sigma (spec s9; 14 % "
          "before the filter), 50 mV at 100 kHz by 0.8 % peak-to-peak (slow ripple: thresholds and RC both follow), "
          "10 mV rms white supply noise (500 MHz) gives ~0.16 ns rms period jitter (0.03 %, numerical floor 0.12 ns). "
          "Keep supply ripple near 0.3..3 MHz low or filter VDD for a clean clock.")
RO_RC = ("tt 1.98..2.00 MHz over -40..125 C; hh 1.58..1.60 MHz (-21 %); ll 2.56..2.58 MHz (+29 %); hl / lh "
         "1.99..2.04 MHz (R and C cancel); worst ss_hh -40 C 1.572 MHz (-21 %) and ff_ll 125 C 2.581 MHz (+29 %).")
RO_MM = "frequency sigma 0.67 % (60 runs, tt 27 C: 1.974..2.030 MHz)"


if __name__ == "__main__":
    names = sys.argv[1:] or list(CELLS)
    for n in names:
        CELLS[n]()
        print("wrote", n)
