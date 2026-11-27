"""ana-sig generator (dac)."""
from __future__ import annotations

import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from gen_ana_sig_lib import Tb, cell, finish, inv, make, nand2, nor2, spec  # noqa: E402,F401

# ~ 96 kOhm unit (2 kOhm/sq, 2.85 x 137 um). Matching sets the size: the model's body mismatch is 3.47 %um / sqrt(W L)
# (MC_MM_SWITCH), so the former 0.35 x 16 um unit had sigma 1.5 % (Monte Carlo: DNL ~1.4 LSB, non-monotonic);
# 2.85 x 137 um gives 0.18 % (390 um^2 per unit, 25 units ~ 0.01 mm^2).
RUNIT = dict(model="res_xhigh_po_2p85", L=137)


SW = dict(wp=8, wn=4)


def runit(s, name, p, m):
    s.inst(f"sky130_fd_pr/{RUNIT['model']}.sym", name, {"P": p, "M": m, "B": "VSS"},
           L=RUNIT["L"], model=RUNIT["model"], spiceprefix="X", mult="1")


def bits_from_code(t, nbits=8, prefix="D", code="CODE"):
    """B-sources: D<k> = 1.8 V * bit k of v(CODE) (a swept or stepped integer voltage)."""
    for k in range(nbits):
        t.bsrc(f"Bd{k}", f"{prefix}{k}", "0",
               f"1.8*(floor((v({code})+0.25)/{2 ** k})-2*floor((v({code})+0.25)/{2 ** (k + 1)}))")


# --------------------------------------------------------------------------------------------- 8-bit R-2R DAC
@cell
def gen_ana_dac_r2r8():
    P = {"VDD": ("iopin", "supply", "N"), "VREFP": ("iopin", "bias_in", "N"),
         **{f"D{k}": ("ipin", "signal_in", "W") for k in range(8)},
         "OUT": ("opin", "signal_out", "E"), "VREFN": ("iopin", "bias_in", "S"), "VSS": ("iopin", "ground", "S")}
    s = make("ana_dac_r2r8", P)
    # ladder: node n0 (LSB end) .. n7 = OUT; termination 2R from n0 to VREFN
    nodes = [f"n{k}" for k in range(7)] + ["OUT"]
    runit(s, "RT1", "n0", "t0")
    runit(s, "RT2", "t0", "t1")
    s.nfet("MNT", d="t1", g="VDD", s="VREFN", b="VSS", W=SW["wn"], L=0.15)    # dummy switch: matches the legs' Ron
    for k in range(8):
        inv(s, f"XB{k}", f"D{k}", f"db{k}")                       # local buffer (core)
        # leg switch: an inverter between VREFP and VREFN driven by db: leg = VREFP when D = 1
        s.pfet(f"MP{k}", d=f"l{k}", g=f"db{k}", s="VREFP", b="VDD", W=SW["wp"], L=0.15)
        s.nfet(f"MN{k}", d=f"l{k}", g=f"db{k}", s="VREFN", b="VSS", W=SW["wn"], L=0.15)
        runit(s, f"RL{k}a", f"l{k}", f"m{k}")
        runit(s, f"RL{k}b", f"m{k}", nodes[k])
        if k < 7:
            runit(s, f"RS{k}", nodes[k], nodes[k + 1])
    tb, tbst, tbz, tbc = "tb_ana_dac_r2r8", "tb_ana_dac_r2r8_settle", "tb_ana_dac_r2r8_zout", "tb_ana_dac_r2r8_carry"
    notes = ("8-bit R-2R voltage DAC: unit resistor res_xhigh_po_2p85 L = 137 um (~96 kOhm; 2R = two units in "
             "series), each 2R leg switched between VREFP (D = 1) and VREFN (D = 0) by a CMOS inverter-type switch "
             "(pMOS 8/0.15 to VREFP, nMOS 4/0.15 to VREFN) behind a local buffer of D<k> (1.8 V logic); the 2R "
             "termination has an always-on dummy nMOS switch so every 2R leg sees the same switch resistance.\n"
             "OUT = VREFN + (VREFP - VREFN) * code / 256, unbuffered: output impedance = R ~ 96 kOhm (code "
             "independent); buffer it (ana_vbuf) or load it only with a capacitance. VREFP <= VDD, VREFN >= VSS "
             "(VREFN near VSS: the leg nMOS switches pass VREFN; VREFP near VDD: the pMOS pass VREFP). "
             "Reference current up to ~ (VREFP - VREFN) / (3 R) ~ 6 uA at 1.8 V. No bias.\n"
             "Matching sets the resistor size: the model's poly body mismatch is 3.47 %um / sqrt(W L) (it is in the "
             "Monte Carlo, MC_MM_SWITCH), so a unit of 2.85 x 137 um has sigma ~0.18 %. Monte Carlo (tt, 40 runs): "
             "INL mean 0.16 / max 0.30 LSB (yield 95 % for +-0.25), DNL mean 0.19 / max 0.49 LSB (yield 80 % for "
             "+-0.25; monotonic in every run). The former 0.35 x 16 um unit (sigma 1.5 %) gave DNL ~1.4 LSB "
             "(non-monotonic). Run s1 / s2 with check_specs mismatch to see the yield. Area ~25 x 390 um^2.\n"
             "Known limitation, major-carry glitch: the units' poly-to-substrate capacitance (~55 fF each) delays "
             "the lower bits through the ladder, while the MSB leg reaches OUT directly. 0x7F <-> 0x80 into 100 fF "
             "overshoots by ~0.23 V (33 LSB) and settles to 0.5 LSB in ~150 ns; into 1 pF ~70 mV; with 10 pF on "
             "OUT (an RC deglitch, tau ~1 us) < 1 LSB. Load OUT with >= 10 pF (or sample it after ~200 ns) where "
             "glitches matter.")
    items = [
        spec("s1", "INL (endpoint fit, DC sweep of all 256 codes) within +-0.25 LSB", "inl", tb, max=0.25),
        spec("s2", "DNL (all 256 codes) within +-0.25 LSB", "dnl", tb, max=0.25),
        spec("s3", "Full-scale (code 255) within 2 LSB of VREFN + 255/256 (VREFP - VREFN)", "abs(fserr)", tb,
             max=2.0),
        spec("s4", "Output impedance (code 0x80) between 70 and 120 kOhm", "(v1-v0)/1e-6", tbz, min=70e3, max=120e3,
             analysis={"type": "dc", "source": "Iout", "start": 0, "stop": 1e-6, "step": 1e-6},
             meas=[".meas dc v0 FIND v(OUT) AT=0", ".meas dc v1 FIND v(OUT) AT=1e-6"]),
        spec("s5", "Settling of the half-scale step 0x00 -> 0x80 into 1 pF to 0.5 LSB (3.5 mV) within 1.5 us",
             "settle(v(OUT), tol=3.5m, from=1u, to=3u)", tbst, max=1.5e-6,
             analysis={"type": "tran", "step": "2n", "stop": "3u"}),
        spec("s6", "Major-carry glitch (0x7F <-> 0x80, 100 ps data edges, 100 fF on OUT): excursion of OUT beyond "
             "the start / final levels at most 0.26 V (37 LSB) in both directions. Known limitation of the "
             "unbuffered R-2R with matched (large) resistors: the MSB leg reaches OUT before the lower bits; see "
             "s8 for a 10 pF deglitch load.",
             "max(v7f-vminu, vmaxd-v80, vmaxu-v80, v7f-vmind)", tbc, max=0.26),
        spec("s7", "Major-carry step 0x7F -> 0x80 into 100 fF settles to 0.5 LSB (3.5 mV) within 200 ns",
             "settle(v(OUT), tol=3.5m, from=1u, to=3u)", tbc, max=200e-9),
        spec("s8", "Major-carry glitch with a 10 pF deglitch capacitor on OUT (tau ~1 us): excursion beyond the "
             "start / final levels within 1 LSB (7 mV)", "max(v7f-vminu, vmaxd-v80, vmaxu-v80, v7f-vmind)", tbc,
             max=7e-3, conditions={f"{tbc}/CL.value": ["10p"]}),
    ]
    finish(s, P, notes, items)
    pm = {"VDD": "VDD", "VREFP": "VREFP", "VREFN": "0", **{f"D{k}": f"D{k}" for k in range(8)}, "OUT": "OUT",
          "VSS": "0"}
    t = Tb(tb)
    t.vsrc("Vdd", "VDD", "0", "1.8")
    t.vsrc("Vrp", "VREFP", "0", "1.8")
    t.vsrc("Vcode", "CODE", "0", "0")
    bits_from_code(t)
    t.dut("ana_dac_r2r8", "x1", pm)
    t.code("s1", "\n".join([
        ".control",
        "dc Vcode 0 255 1",
        "let vo = v(OUT)",
        "let lsb = (vo[255] - vo[0]) / 255",
        "let ideal = vo[0] + lsb * v(CODE)",
        "let einl = abs((vo - ideal) / lsb)",
        "let step = vo[1,255] - vo[0,254]",
        "let ednl = abs(step / lsb - 1)",
        "let inl = vecmax(einl)",
        "let dnl = vecmax(ednl)",
        "let fserr = (vo[255] - 1.8 * 255 / 256) / (1.8 / 256)",
        "echo Measurements for DC Analysis",
        "print inl dnl fserr",
        ".endc"]))
    t.write()
    t = Tb(tbz)
    t.vsrc("Vdd", "VDD", "0", "1.8")
    t.vsrc("Vrp", "VREFP", "0", "1.8")
    t.isrc("Iout", "0", "OUT", "0")
    t.dut("ana_dac_r2r8", "x1", {**pm, **{f"D{k}": ("VDD" if k == 7 else "0") for k in range(8)}})
    t.code("s1", ".dc Iout 0 1u 1u\n.save all")
    t.write()
    t = Tb(tbst)
    t.vsrc("Vdd", "VDD", "0", "1.8")
    t.vsrc("Vrp", "VREFP", "0", "1.8")
    t.vsrc("Vd7", "D7", "0", "PWL(0 0 1u 0 1.001u 1.8)")
    t.vsrc("Vdl", "DL", "0", "0")
    t.cap("CL", "OUT", "0", "1p")
    t.dut("ana_dac_r2r8", "x1", {**pm, **{f"D{k}": ("D7" if k == 7 else "DL") for k in range(8)}})
    t.code("s1", ".tran 2n 3u\n.save all")
    t.write()
    t = Tb(tbc)
    t.vsrc("Vdd", "VDD", "0", "1.8")
    t.vsrc("Vrp", "VREFP", "0", "1.8")
    t.vsrc("Vhi", "DH", "0", "PWL(0 0 1u 0 1.0001u 1.8 3u 1.8 3.0001u 0)")      # D7: 0x7F -> 0x80 -> 0x7F
    t.vsrc("Vlo", "DL", "0", "PWL(0 1.8 1u 1.8 1.0001u 0 3u 0 3.0001u 1.8)")    # D6..D0
    t.cap("CL", "OUT", "0", "100f")
    t.dut("ana_dac_r2r8", "x1", {**pm, **{f"D{k}": ("DH" if k == 7 else "DL") for k in range(8)}})
    t.code("s1", "\n".join([
        ".tran 0.1n 5u", ".save v(OUT) v(DH) v(DL)",
        ".meas tran v7f FIND v(OUT) AT=0.99u", ".meas tran v80 FIND v(OUT) AT=2.99u",
        ".meas tran vminu MIN v(OUT) FROM=1u TO=1.5u", ".meas tran vmaxu MAX v(OUT) FROM=1u TO=1.5u",
        ".meas tran vmind MIN v(OUT) FROM=3u TO=3.5u", ".meas tran vmaxd MAX v(OUT) FROM=3u TO=3.5u"]))
    t.write()


# --------------------------------------------------------------------------------------------- 8-bit MIM CDAC
CU = dict(w=3, l=3)          # unit cap_mim_m3_1 3 x 3 um ~ 20 fF
BOOT = dict(ws=6, cb=11)     # bootstrapped switch W (um, L 0.15) and its capacitor side (um): 11 x 11 ~ 250 fF

# tracking / pedestal testbench (tb_ana_cdac8_track): VIN per 100 ns slot (slot 0 only starts the run)
TRK_VIN = [0.9, 1.15, 0.1, 1.7, 0.0, 1.8, 0.9, 1.15, 1.25, 1.05, 0.5, 1.4, 0.3, 1.0, 1.2]
RON_VIN = [round(0.1 * i, 2) for i in range(19)]                # tb_ana_cdac8_ron: 0 .. 1.8 V
SYS_DC_CODES = [2, 17, 64, 100, 126, 127, 128, 129, 150, 192, 222, 240, 253, 128]   # tb_ana_sar8_sys_dc (vrf-conv)
NOTES_CDAC = (
    "8-bit binary-weighted MIM capacitor DAC for a SAR ADC, top-plate sampling. Unit capacitor cap_mim_m3_1 3 x 3 um "
    "(~20 fF; MF = 1 .. 128 per bit, 255 units, ~5.1 pF; no dummy unit, so that the ~1.25 units of TOP parasitics "
    "make the step VREF / ~256). Bottom plate of bit k: VREFN when D<k> = 1, VREFP when D<k> = 0 (inverter-type "
    "CMOS switch, nMOS 16 um / pMOS 32 um for the MSB, scaled with the bit: R_sw * C_bit ~ 0.2 ns, so TOP stays "
    "low-impedance when the comparator kicks it at the strobe).\n"
    "Sample switch: a bootstrapped nMOS (6/0.15, standard Vt; ~250 fF MIM bootstrap capacitor charged to VDD "
    "during hold). While SAMPLE = 1 its gate is at VIN + ~1.6 V, so Ron is 70 .. 240 Ohm over VIN 0 .. 1.8 V at "
    "every corner and -40 .. 125 C (s11; tau <= 1.3 ns with 5.1 pF), and the channel charge hardly depends on VIN: "
    "hold pedestal ~ -1.4 mV (an offset), spread over VIN 0 .. 1.8 V < 0.5 mV (s9, s10). (The former LVT nMOS 12/0.15 "
    "|| pMOS 40/0.5 transmission gate had Ron up to 22 kOhm near 1.1 V at ss -40 C and a VIN-dependent pedestal of "
    "-1.2 .. +9 mV.) Internal gate node G reaches VIN + VDD (<= 3.6 V to VSS); as in any bootstrapped switch no "
    "device has more than VDD between its terminals in steady state. The bootstrap needs a hold phase (SAMPLE = 0, "
    ">= ~5 ns) before each sample: dig_sar_ctrl resets and idles with sample = 0, so this holds in the system; a "
    "testbench that starts with SAMPLE = 1 at t = 0 gets a wrong first sample.\n"
    "Transfer: after sampling VIN with code D_s, TOP = VIN - (VREFP - VREFN) * (D - D_s) / 256 * a, a ~ 0.999 "
    "(1 LSB ~ 7.01 mV at VREF 1.8 V with 10 fF on TOP; with ana_comp_strongarm the fitted ADC gain is ~1.001).\n"
    "Timing: every bit settles to 0.5 LSB within ~1 ns of its D edge (s3, s4). Sampling: 2 clocks of 20 ns "
    "(dig_sar_ctrl's default SAMPLE_CYCLES = 2 at 50 MHz) track any step within the rails to < 0.1 mV (s8); from "
    "Ron, >= ~15 ns of sampling is enough for 0.5 LSB, so a SAR clock up to ~100 MHz with 2 sample clocks works.\n"
    "Use with dig_sar_ctrl (sample with D = 1000_0000, the controller's midscale trial code) and ana_comp_strongarm "
    "with INP = TOP and INN = (VREFP + VREFN) / 2 from a low-impedance source: then cmp = OUTP = 1 means VIN > "
    "VREFN + (VREFP - VREFN) * D / 256, as the controller expects; dout is the plain binary code. System (s6, s7; "
    "ideal behavioural controller, 50 MHz, 5 MS/s): ENOB ~7.4 .. 7.8 bits, DC error <= 1 LSB. The StrongARM's kick "
    "at the strobe gives a dynamic offset of ~ +1 mV (TOP must be ~1 mV above INN for OUTP = 1; its static "
    "threshold is +-0.08 mV); together with the pedestal the ADC offset is ~ -0.25 LSB. A matched capacitor on "
    "INN does not change this (checked). TOP must stay within the rails: VIN 0 .. VDD. No bias.")


def cdac_sw(k):
    """Bottom-plate switch widths (nMOS, pMOS) for bit k: scaled with the bit's capacitance."""
    wn = max(0.5, 16.0 * 2 ** (k - 7))      # tau = R_sw * C_bit ~ 0.2 ns: TOP stays low-impedance at the strobe
    return wn, 2 * wn                       # (4x smaller switches let the StrongARM kick TOP by ~7 mV for ~0.5 ns)


@cell
def gen_ana_cdac8():
    P = {"VDD": ("iopin", "supply", "N"), "VREFP": ("iopin", "bias_in", "N"), "VIN": ("ipin", "signal_in", "W"),
         "SAMPLE": ("ipin", "signal_in", "W"), **{f"D{k}": ("ipin", "signal_in", "W") for k in range(8)},
         "TOP": ("iopin", "signal_out", "E"), "VREFN": ("iopin", "bias_in", "S"), "VSS": ("iopin", "ground", "S")}
    s = make("ana_cdac8", P)
    # sample switch: bootstrapped nMOS (gate = VIN + ~VDD while SAMPLE = 1, so Vgs ~ VDD whatever VIN is: no
    # mid-rail dead zone, and a nearly signal-independent channel charge). Abo / Gray-style: during hold CB is
    # charged to VDD (ct = VDD through MB3, cb = VSS through MB1) and G is pulled to VSS (MB9 + MB10, MB9 keeps
    # MB10's Vds <= VDD); during sample the capacitor is put between VIN (cb, through MB4) and G (through MB5, whose
    # gate P follows cb, so no device sees more than VDD across its terminals).
    inv(s, "XIS", "SAMPLE", "sb", wn=0.84, wp=2)              # sb = hold
    inv(s, "XIS2", "sb", "sbuf", wn=1.68, wp=4)               # sbuf = sample (buffered)
    nor2(s, "XNH", "SAMPLE", "sbuf", "hl")                    # hl = hold, rises late / falls early (MB1 never
    #                                                           fights MB4 at the phase edges)
    s.nfet("MS", d="TOP", g="G", s="VIN", b="VSS", W=BOOT["ws"], L=0.15)           # the switch (standard Vt)
    s.inst("sky130_fd_pr/cap_mim_m3_1.sym", "CB", {"c0": "ct", "c1": "cb"},
           W=BOOT["cb"], L=BOOT["cb"], MF=1, model="cap_mim_m3_1", spiceprefix="X")
    s.pfet("MB3", d="ct", g="G", s="VDD", b="ct", W=2, L=0.15)       # hold: ct = VDD
    s.nfet("MB1", d="cb", g="hl", s="VSS", b="VSS", W=2, L=0.15)     # hold: cb = VSS
    s.nfet("MB4", d="cb", g="G", s="VIN", b="VSS", W=4, L=0.15)      # sample: cb = VIN
    s.pfet("MB5", d="G", g="P", s="ct", b="ct", W=4, L=0.15)         # sample: G = ct = VIN + VDD
    s.pfet("MB2", d="P", g="sbuf", s="VDD", b="VDD", W=1, L=0.15)    # hold: P = VDD (MB5 off)
    s.nfet("MB7", d="P", g="sbuf", s="cb", b="VSS", W=1, L=0.15)     # sample start: P = cb
    s.nfet("MB6", d="P", g="G", s="cb", b="VSS", W=1, L=0.15)        # sample: P = cb (also for VIN > VDD - Vt)
    s.nfet("MB9", d="G", g="VDD", s="gx", b="VSS", W=2, L=0.15)      # hold: G -> VSS
    s.nfet("MB10", d="gx", g="sb", s="VSS", b="VSS", W=2, L=0.15)
    for k in range(8):
        wn, wp = cdac_sw(k)
        inv(s, f"XB{k}", f"D{k}", f"db{k}", wn=0.84, wp=2)     # db = not D
        inv(s, f"XC{k}", f"db{k}", f"dc{k}", wn=0.84 * max(1, wn / 4), wp=2 * max(1, wn / 4))    # dc = D
        # switch: an inverter between VREFP and VREFN with input dc: bottom = VREFN when D = 1, VREFP when D = 0
        s.pfet(f"MP{k}", d=f"b{k}", g=f"dc{k}", s="VREFP", b="VDD", W=wp, L=0.15)
        s.nfet(f"MN{k}", d=f"b{k}", g=f"dc{k}", s="VREFN", b="VSS", W=wn, L=0.15)
        s.inst("sky130_fd_pr/cap_mim_m3_1.sym", f"C{k}", {"c0": "TOP", "c1": f"b{k}"},
               W=CU["w"], L=CU["l"], MF=2 ** k, model="cap_mim_m3_1", spiceprefix="X")
    # no dummy unit to VREFN: 255 units + the TOP parasitics (~1.25 units: comparator input, switch junctions)
    # make the step VREF / ~256.25 (ADC gain 1.001); a 256th dummy unit made it VREF / 257.25 (gain 1.005)
    tb, tbs, tbt, tbr, tbd = ("tb_ana_cdac8", "tb_ana_cdac8_sample", "tb_ana_cdac8_track", "tb_ana_cdac8_ron",
                              "tb_ana_cdac8_dnl")
    notes = NOTES_CDAC
    tran = {"type": "tran", "step": "20p", "stop": "200n"}
    trk_err = [f"et{i}" for i in range(1, len(TRK_VIN))]
    trk_ped = [f"pd{i}" for i in range(1, len(TRK_VIN))]
    items = [
        spec("s1", "LSB step (D0 0 -> 1, TOP falls) between 6.8 and 7.25 mV (VREF 1.8 V; ideal 7.03 mV; +-3 % "
             "= ~3.5 sigma of the single unit's mismatch, ~0.85 %)", "lsb", tb,
             min=6.8e-3, max=7.25e-3, analysis=tran,
             meas=[".meas tran va FIND v(TOP) AT=49n", ".meas tran vb FIND v(TOP) AT=99n",
                   ".meas tran lsb param='va-vb'"]),
        spec("s2", "Major-carry DNL: step 0x7F -> 0x80 (MSB against D6..D0 + 1 LSB) / average LSB - 1 within "
             "+-0.5 LSB (average LSB = (TOP(0x00) - TOP(0xFF)) / 255; nominal ~0, Monte Carlo sigma ~0.16 LSB)",
             "dnlmc", tbd, min=-0.5, max=0.5),
        spec("s3", "Settling of the MSB step (D7 1 -> 0, ~0.9 V on TOP) to 0.5 LSB (3.5 mV) within 5 ns",
             "settle(v(TOP), tol=3.5m, from=100n, to=149n)", tb, max=5e-9, analysis=tran),
        spec("s4", "Settling of a bit-4 step (D4 edge to TOP within 0.5 LSB, incl. the switch driver delay) within 5 ns",
             "settle(v(TOP), tol=3.5m, from=150n, to=199n)", tb, max=5e-9, analysis=tran),
        spec("s5", "Sampling: TOP tracks VIN (0.2 -> 1.6 V step during SAMPLE = 1) to 1 mV within 30 ns",
             "settle(v(TOP), tol=1m, from=40n, to=80n)", tbs, max=30e-9),
        spec("s6", "SAR system (tb_ana_sar8_sys: ana_cdac8 + ana_comp_strongarm + ideal behavioural SAR controller, "
             "50 MHz clock, 40 ns = 2 clocks sampling as dig_sar_ctrl's default, fs 5 MS/s): ENOB of a coherent "
             "256-point FFT of the codes, -1 dBFS sine at 253.9 kHz (fin_bin 13), at least 7.3 bits (vrf-conv set 7.0; "
             "rev. 2 measures 7.44 .. 7.82). The same set-up "
             "with an ideal comparator and CDAC (tb_ana_sar8_sys_ideal) gives 7.82 bits. The record starts at conversion "
             "1 (420 ns): the testbench starts in SAMPLE = 1 at t = 0, so conversion 0 has no hold phase before it "
             "and the bootstrap capacitor is not charged (dig_sar_ctrl resets with sample = 0).", "enob", "tb_ana_sar8_sys",
             min=7.3, analysis={"type": "tran", "step": "0.2n", "stop": "51470n"},
             spectrum={"bits": [f"B{k}" for k in range(8)], "fs": "5Meg", "points": 256, "start": "420n",
                       "fin_bin": 13, "full_scale": 256},
             corners=["tt", "ss", "ff"], temps=[-40, 27, 125]),
        spec("s7", "SAR system, DC (tb_ana_sar8_sys_dc): 14 DC inputs at code centres 2 .. 253 (and 0.9003 V), "
             "largest |code - floor(VIN / LSB)| at most 2 LSB (offset + gain + INL; LSB = 1.8 V / 256)",
             "max(" + ", ".join(f"abs(c{i}-{c})" for i, c in enumerate(SYS_DC_CODES)) + ")", "tb_ana_sar8_sys_dc",
             max=2.0, corners=["tt", "ss", "ff"], temps=[-40, 27, 125]),
        spec("s8", "Sampling in the 40 ns (2-clock) phase of dig_sar_ctrl: |TOP - VIN| at the end of each sample "
             "phase within 0.5 LSB (3.5 mV), for steps from the previous sample "
             + ", ".join(f"{a:g} -> {b:g}" for a, b in zip(TRK_VIN, TRK_VIN[1:])) + " V (incl. 0.9 -> 1.15 V)",
             "max(" + ", ".join(f"abs({e})" for e in trk_err) + ")", tbt, max=3.5e-3, temps=[-40, 27, 125]),
        spec("s9", "Hold pedestal (TOP - VIN after SAMPLE falls, charge injection) over VIN 0 .. 1.8 V: spread "
             "(max - min) within 0.25 LSB (1.75 mV)",
             f"max({', '.join(trk_ped)}) - min({', '.join(trk_ped)})", tbt, max=1.75e-3, temps=[-40, 27, 125]),
        spec("s10", "Hold pedestal magnitude over VIN 0 .. 1.8 V within 0.5 LSB (3.5 mV): an offset only",
             "max(" + ", ".join(f"abs({p})" for p in trk_ped) + ")", tbt, max=3.5e-3, temps=[-40, 27, 125]),
        spec("s11", "Sample-switch on-resistance (transient, 35 ns into a sample phase) over VIN 0 .. 1.8 V at most "
             "600 Ohm (tau with 5.1 pF <= 3.1 ns)", "max(" + ", ".join(f"r{i}" for i in range(len(RON_VIN))) + ")",
             tbr, max=600, temps=[-40, 27, 125]),
    ]
    for it in items:
        if it["id"] in ("s6", "s7"):
            it["source"] = {"by": "agent:vrf-conv", "kept_by": "agent:ana-sig"}
    finish(s, P, notes, items)
    pm = {"VDD": "VDD", "VREFP": "VREFP", "VIN": "VIN", "SAMPLE": "SAMPLE", **{f"D{k}": f"D{k}" for k in range(8)},
          "TOP": "TOP", "VREFN": "0", "VSS": "0"}
    t = Tb(tb)
    t.vsrc("Vdd", "VDD", "0", "1.8")
    t.vsrc("Vrp", "VREFP", "0", "1.8")
    t.vsrc("Vin", "VIN", "0", "0.9")
    # hold first (the bootstrap capacitor is charged in the DC operating point), sample 5 .. 20 ns at 1000_0000
    t.vsrc("Vs", "SAMPLE", "0", "PWL(0 0 5n 0 5.1n 1.8 20n 1.8 20.1n 0)")
    # D0 rises at 50 ns, D7 falls at 100 ns, D4 rises at 150 ns
    t.vsrc("Vd0", "D0", "0", "PWL(0 0 50n 0 50.1n 1.8)")
    t.vsrc("Vd7", "D7", "0", "PWL(0 1.8 100n 1.8 100.1n 0)")
    t.vsrc("Vd4", "D4", "0", "PWL(0 0 150n 0 150.1n 1.8)")
    t.cap("Ccmp", "TOP", "0", "10f")              # comparator input
    t.dut("ana_cdac8", "x1", {**pm, "D1": "0", "D2": "0", "D3": "0", "D5": "0", "D6": "0"})
    t.code("s1", ".tran 20p 200n\n.save all")
    t.write()
    t = Tb(tbs)
    t.vsrc("Vdd", "VDD", "0", "1.8")
    t.vsrc("Vrp", "VREFP", "0", "1.8")
    t.vsrc("Vin", "VIN", "0", "PWL(0 0.2 40n 0.2 40.1n 1.6)")
    t.vsrc("Vs", "SAMPLE", "0", "PWL(0 0 20n 0 20.1n 1.8)")     # hold (bootstrap charged), then sample from 20 ns
    t.cap("Ccmp", "TOP", "0", "10f")
    t.dut("ana_cdac8", "x1", {**pm, **{f"D{k}": ("VDD" if k == 7 else "0") for k in range(8)}})
    t.code("s1", ".tran 20p 80n\n.save v(TOP) v(VIN) v(SAMPLE)")
    t.write()
    # tracking + pedestal: 100 ns slots as dig_sar_ctrl at 50 MHz with 2 sample clocks: SAMPLE = 1 for 0 .. 40 ns,
    # hold 40 .. 100 ns; VIN moves to the next slot's value at 80 ns (during hold, as a sampled input would);
    # D = 1000_0000 throughout, so each sample starts from the previous slot's held value (the SAR case: the
    # bottom plates return to 1000_0000 when sampling starts, TOP returns to the previous VIN).
    t = Tb(tbt)
    t.vsrc("Vdd", "VDD", "0", "1.8")
    t.vsrc("Vrp", "VREFP", "0", "1.8")
    pwl = []
    for i, v in enumerate(TRK_VIN):
        t0 = i * 100e-9
        pwl += [f"{(t0 - 20e-9 + 0.1e-9) * 1e9 if i else 0:g}n {v:g}", f"{(t0 + 80e-9) * 1e9:g}n {v:g}"]
    t.vsrc("Vin", "VIN", "0", "PWL(" + " ".join(pwl) + ")")
    t.vsrc("Vs", "SAMPLE", "0", "PULSE(0 1.8 0.1n 0.1n 0.1n 39.8n 100n)")
    t.cap("Ccmp", "TOP", "0", "10f")
    t.dut("ana_cdac8", "x1", {**pm, **{f"D{k}": ("VDD" if k == 7 else "0") for k in range(8)}})
    meas = []
    for i in range(1, len(TRK_VIN)):
        t0 = i * 100
        for nm, at in ((f"et{i}", t0 + 39.9), (f"pd{i}", t0 + 75)):
            meas += [f".meas tran {nm}t FIND v(TOP) AT={at:g}n", f".meas tran {nm}i FIND v(VIN) AT={at:g}n",
                     f".meas tran {nm} param='{nm}t-{nm}i'"]
    t.code("s1", "\n".join([
        "* slots of 100 ns: sample 0..40 ns, hold 40..100 ns; VIN per slot: " + ", ".join(f"{v:g}" for v in TRK_VIN),
        "* et<i>: tracking error at the end of sample phase i; pd<i>: hold pedestal 35 ns after SAMPLE falls",
        f".tran 20p {len(TRK_VIN) * 100}n", ".save v(TOP) v(VIN) v(SAMPLE)", *meas]))
    t.write()
    # on-resistance: the same slots (hold 60 ns, sample 40 ns, the bootstrap needs its hold phase); TOP forced
    # 1 mV above VIN; r<i> = 1 mV / i(Vm) 35 ns into sample phase i
    t = Tb(tbr)
    t.vsrc("Vdd", "VDD", "0", "1.8")
    t.vsrc("Vrp", "VREFP", "0", "1.8")
    pwl = []
    for i, v in enumerate(RON_VIN):
        t0 = i * 100e-9
        pwl += [f"{(t0 + 0.1e-9) * 1e9 if i else 0:g}n {v:g}", f"{(t0 + 100e-9) * 1e9:g}n {v:g}"]
    t.vsrc("Vin", "VIN", "0", "PWL(" + " ".join(pwl) + ")")
    t.vsrc("Vs", "SAMPLE", "0", "PULSE(0 1.8 60n 0.1n 0.1n 39.8n 100n)")
    t.bsrc("Btop", "TOPX", "0", "v(VIN)+1m")
    t.vsrc("Vm", "TOPX", "TOP", "0")
    t.dut("ana_cdac8", "x1", {**pm, **{f"D{k}": ("VDD" if k == 7 else "0") for k in range(8)}})
    meas = [f".meas tran i{i} FIND i(Vm) AT={i * 100 + 95:g}n" for i in range(len(RON_VIN))]
    meas += [f".meas tran r{i} param='1m/i{i}'" for i in range(len(RON_VIN))]
    t.code("s1", "\n".join(["* VIN per 100 ns slot: " + ", ".join(f"{v:g}" for v in RON_VIN),
                            "* gear: with trap integration the current of the source-driven 5 pF rings step by step",
                            ".option method=gear",
                            f".tran 50p {len(RON_VIN) * 100}n", ".save v(VIN) v(TOP) i(Vm) v(SAMPLE)", *meas]))
    t.write()
    # major carry: sample VIN = 0.9 V at 1000_0000 (5 .. 20 ns), then D = 0x7F (50 ns), 0x80 (100 ns),
    # 0x00 (150 ns), 0xFF (200 ns); TOP read at the end of each 50 ns slot
    t = Tb(tbd)
    t.vsrc("Vdd", "VDD", "0", "1.8")
    t.vsrc("Vrp", "VREFP", "0", "1.8")
    t.vsrc("Vin", "VIN", "0", "0.9")
    t.vsrc("Vs", "SAMPLE", "0", "PWL(0 0 5n 0 5.1n 1.8 20n 1.8 20.1n 0)")
    t.vsrc("Vd7", "DH", "0", "PWL(0 1.8 50n 1.8 50.1n 0 100n 0 100.1n 1.8 150n 1.8 150.1n 0 200n 0 200.1n 1.8)")
    t.vsrc("Vdl", "DL", "0", "PWL(0 0 50n 0 50.1n 1.8 100n 1.8 100.1n 0 200n 0 200.1n 1.8)")
    t.cap("Ccmp", "TOP", "0", "10f")
    t.dut("ana_cdac8", "x1", {**pm, **{f"D{k}": ("DH" if k == 7 else "DL") for k in range(8)}})
    t.code("s1", "\n".join([
        ".tran 20p 250n", ".save v(TOP) v(DH) v(DL)",
        ".meas tran v7f FIND v(TOP) AT=99n", ".meas tran v80 FIND v(TOP) AT=149n",
        ".meas tran v00 FIND v(TOP) AT=199n", ".meas tran vff FIND v(TOP) AT=249n",
        ".meas tran lsbavg param='(v00-vff)/255'", ".meas tran dnlmc param='(v7f-v80)/lsbavg-1'"]))
    t.write()


# --------------------------------------------------------------------------------------------- sample and hold
# ana_sh: moved to gen_ana_sig_comp.py (fix-logicsw, 2026-11-23; registered there with final_cell).
