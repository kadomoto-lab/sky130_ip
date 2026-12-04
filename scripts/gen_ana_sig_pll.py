"""ana-sig generator (pll)."""
from __future__ import annotations

import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from gen_ana_sig_lib import Tb, cell, finish, inv, make, nand2, nand3, nor2, spec, sym_ref  # noqa: E402,F401

# --------------------------------------------------------------------------------------------- current-starved VCO
TV = [-40, 27, 125]
VCO = dict(n=5, wn=4, wp=8, wsn=4, wsp=8, ls=1, lsp=0.5, lr=1.5, lmin=8)


@cell
def gen_ana_vco_cs():
    P = {"VDD": ("iopin", "supply", "N"), "VCTRL": ("ipin", "signal_in", "W"), "OUT": ("opin", "clock", "E"),
         "VSS": ("iopin", "ground", "S")}
    s = make("ana_vco_cs", P)
    # V-to-I: source-degenerated nMOS (I ~ (VCTRL - Vth) / Rdeg) plus a small fixed current, into a pMOS diode
    # (vp); a pMOS mirror copies it into an nMOS diode (vn): both starving rails carry the same current
    s.nfet("MC1", d="vp", g="VCTRL", s="sdeg", W=8, L=1)
    s.inst("sky130_fd_pr/res_xhigh_po_0p35.sym", "RDEG", {"P": "sdeg", "M": "VSS", "B": "VSS"},
           L=VCO["lr"], model="res_xhigh_po_0p35", spiceprefix="X", mult="1")
    s.nfet("MC0", d="vp", g="VDD", s="VSS", W=0.65, L=VCO["lmin"])
    s.pfet("MC2", d="vp", g="vp", s="VDD", W=VCO["wsp"], L=VCO["lsp"])
    s.pfet("MC3", d="vn", g="vp", s="VDD", W=VCO["wsp"], L=VCO["lsp"])
    s.nfet("MC4", d="vn", g="vn", s="VSS", W=VCO["wsn"], L=VCO["ls"])
    n = VCO["n"]
    for k in range(n):
        a, y = f"r{k}", f"r{(k + 1) % n}"
        s.pfet(f"MSP{k}", d=f"sp{k}", g="vp", s="VDD", W=VCO["wsp"], L=VCO["lsp"])
        s.pfet(f"MP{k}", d=y, g=a, s=f"sp{k}", W=VCO["wp"], L=0.15)
        s.nfet(f"MN{k}", d=y, g=a, s=f"sn{k}", W=VCO["wn"], L=0.15)
        s.nfet(f"MSN{k}", d=f"sn{k}", g="vn", s="VSS", W=VCO["wsn"], L=VCO["ls"])
    inv(s, "XB1", "r0", "o1", wn=0.84, wp=1.68)      # output buffer: restores full swing
    inv(s, "XB2", "o1", "OUT", wn=1.68, wp=3.36)
    tb = "tb_ana_vco_cs"
    notes = ("Current-starved ring VCO: 5 inverter stages (nMOS 2/0.15, pMOS 4/0.15) starved by nMOS 2/1 and "
             "pMOS 4/1 current sources. VCTRL drives a source-degenerated nMOS (Rdeg ~ 20 kOhm xhigh-poly) whose "
             "current, plus a small fixed current that keeps the ring running at low VCTRL, sets both starving rails "
             "through mirrors: frequency roughly linear in VCTRL. Two-inverter output buffer (OUT, full-swing CMOS).\n"
             "Tuning (tt, 27 C): ~70 MHz at VCTRL 0.6 V, ~140 MHz at 0.9 V, ~200 MHz at 1.1 V, ~245 MHz at 1.6 V "
             "(compresses above ~1.3 V); Kvco ~300 MHz/V at mid range. VCTRL draws no DC current (gate). No bias "
             "input. Supply 1.8 V, ~55 uA at 140 MHz. Output duty cycle 50..52 % at every corner and VCTRL.\n"
             "Supply pushing (VCTRL 1.0 V, VDD 1.7 / 1.8 / 1.9 V): at 27 C moderate, with a sign that changes with "
             "corner (tt ~+-1 MHz, ss ~+3 MHz, ff ~-4 MHz per 100 mV: <= ~3 % per 100 mV, <= ~40 MHz/V). It grows "
             "at the temperature extremes: ss -40 C ~+9 % per 100 mV (119 / 131 / 140 MHz, ~100 MHz/V, ~0.4 x "
             "Kvco; the inverters' overdrive dominates), 125 C ~-4..5 % per 100 mV. Spec s5: <= 5 % per 100 mV at "
             "27 C, <= 10 % at -40 / 125 C. There is no supply regulation, so feed it from a quiet (regulated) rail "
             "in a PLL: 10 mV of supply noise moves it by up to ~1 MHz.\n"
             "Start-up needs no initial-condition kick: it oscillates after a 1 ns or a 1 us VDD ramp with VCTRL "
             "anywhere from 0 to VDD (specs s6 / s7, verifier testbench tb_ana_vrf_vco_start).")
    tran = {"type": "tran", "step": "10p", "stop": "600n"}

    def fmeas(i):
        return [f".meas tran ta{i} WHEN v(O{i})=0.9 RISE=5", f".meas tran tb{i} WHEN v(O{i})=0.9 RISE=15",
                f".meas tran f{i} param='10/(tb{i}-ta{i})'"]
    vcs = ["0.6", "0.9", "1.1", "1.6"]
    items = [
        spec("s1", "Frequency at VCTRL = 0.6 V at most 110 MHz (bottom of the tuning range; -40 .. 125 C)", "f0", tb,
             max=110e6, temps=TV,
             analysis=tran, meas=fmeas(0), missing="fail"),
        spec("s2", "Frequency at VCTRL = 1.6 V at least 170 MHz (top of the tuning range; -40 .. 125 C)", "f3", tb,
             min=170e6, temps=TV,
             analysis=tran, meas=fmeas(3), missing="fail"),
        spec("s3", "Kvco at mid range ((f(1.1 V) - f(0.9 V)) / 0.2 V) between 200 and 500 MHz/V", "(f2-f1)/0.2",
             tb, min=200e6, max=500e6, analysis=tran, meas=fmeas(1) + fmeas(2), missing="fail"),
        spec("s4", "Supply current of one VCO at VCTRL = 0.9 V at most 150 uA", "-idd1", tb, max=150e-6,
             analysis=tran, meas=".meas tran idd1 AVG i(Vdd1) FROM=300n TO=600n"),
        spec("s5", "Supply pushing at VCTRL = 1.0 V: frequency change for VDD 1.8 -> 1.7 V and 1.8 -> 1.9 V at "
             "most 5 % of f(1.8 V) per 100 mV at 27 C (10 % at -40 / 125 C)", "max(abs(f5-f4), abs(f6-f4))/f4", tb,
             max=0.05, temps={-40: {"max": 0.10}, 27: {}, 125: {"max": 0.10}}, analysis=tran, meas=fmeas(4) + fmeas(5) + fmeas(6), missing="fail"),
        spec("s6", "Start-up without an initial-condition kick after a 1 ns VDD ramp: 5th rising edge of OUT "
             "within 300 ns of the end of the ramp (VCTRL 0, 0.9 V and VDD; -40 .. 125 C)",
             "max(tf0, tfm, tfv) - 11e-9", "tb_ana_vrf_vco_start", max=300e-9, temps=TV,
             analysis={"type": "tran", "step": "20p", "stop": "2u"},
             meas=[f".meas tran tf{k} WHEN v(Of{k})=0.9 RISE=5" for k in "0mv"], missing="fail"),
        spec("s7", "Start-up after a 1 us VDD ramp: 5th rising edge of OUT within 300 ns of the end of the ramp "
             "(VCTRL 0, 0.9 V and VDD; -40 .. 125 C)", "max(ts0, tsm, tsv) - 1010e-9", "tb_ana_vrf_vco_start",
             max=300e-9, temps=TV, analysis={"type": "tran", "step": "20p", "stop": "2u"},
             meas=[f".meas tran ts{k} WHEN v(Os{k})=0.9 TD=1010n RISE=5" for k in "0mv"], missing="fail"),
    ]
    finish(s, P, notes, items)
    t = Tb(tb)
    t.vsrc("Vdd", "VDD", "0", "1.8")
    t.vsrc("Vdd1", "VDD1", "0", "1.8")
    t.vsrc("Vdd17", "VDD17", "0", "1.7")
    t.vsrc("Vdd19", "VDD19", "0", "1.9")
    t.vsrc("Vc10", "VC10", "0", "1.0")
    for i, vc in enumerate(vcs):
        t.vsrc(f"Vc{i}", f"VC{i}", "0", vc)
        t.cap(f"CL{i}", f"O{i}", "0", "20f")
        t.dut("ana_vco_cs", f"x{i}", {"VDD": "VDD1" if i == 1 else "VDD", "VCTRL": f"VC{i}", "OUT": f"O{i}",
                                      "VSS": "0"})
    for i, sup in ((4, "VDD"), (5, "VDD17"), (6, "VDD19")):   # supply pushing at VCTRL = 1.0 V
        t.cap(f"CL{i}", f"O{i}", "0", "20f")
        t.dut("ana_vco_cs", f"x{i}", {"VDD": sup, "VCTRL": "VC10", "OUT": f"O{i}", "VSS": "0"})
    t.code("s1", ".tran 10p 600n\n.ic " + " ".join(f"v(x{i}.r0)=0" for i in range(7)) + "\n.save all")
    t.write()


# --------------------------------------------------------------------------------------------- PFD
def dff_d1_clr(s, p, clk, clrb, q):
    """Positive-edge D flip-flop with D = 1 and active-low clear (the 7474 structure, NAND gates); q out."""
    n1, n2, n3, n4, qb = (f"{p}_{x}" for x in ("n1", "n2", "n3", "n4", "qb"))
    nand2(s, f"X{p}G1", n4, n2, n1)
    nand3(s, f"X{p}G2", n1, clrb, clk, n2)
    nand3(s, f"X{p}G3", n2, clk, n4, n3)
    nand2(s, f"X{p}G4", n3, clrb, n4)
    nand2(s, f"X{p}G5", n2, qb, q, wn=1.26)
    nand3(s, f"X{p}G6", q, n3, clrb, qb)


@cell
def gen_ana_pfd():
    P = {"VDD": ("iopin", "supply", "N"), "REF": ("ipin", "clock", "W"), "FB": ("ipin", "clock", "W"),
         "UP": ("opin", "signal_out", "E"), "DN": ("opin", "signal_out", "E"), "VSS": ("iopin", "ground", "S")}
    s = make("ana_pfd", P)
    dff_d1_clr(s, "U", "REF", "clrb", "qu")
    dff_d1_clr(s, "D", "FB", "clrb", "qd")
    # reset: both high -> clrb low after a delay (NAND + 2 inverters; the delay removes the dead zone)
    nand2(s, "XR", "qu", "qd", "r0", wn=1.26)
    inv(s, "XR1", "r0", "r1", wn=0.42, wp=1.68)
    inv(s, "XR2", "r1", "clrb", wn=1.68, wp=1.0)
    # output buffers
    inv(s, "XU1", "qu", "upb", wn=0.84, wp=1.68)
    inv(s, "XU2", "upb", "UP", wn=0.84, wp=1.68)
    inv(s, "XD1", "qd", "dnb", wn=0.84, wp=1.68)
    inv(s, "XD2", "dnb", "DN", wn=0.84, wp=1.68)
    tb = "tb_ana_pfd"
    notes = ("Tri-state phase-frequency detector: two D = 1 flip-flops (7474-style NAND structure) clocked by the "
             "rising edges of REF and FB, reset together through a NAND and a 2-inverter delay (reset pulse "
             "~0.5 ns: 0.37 / 0.49 / 0.69 ns at ff / tt / ss, 27 C; 0.76 ns at ss 125 C; so both UP and DN pulse briefly at zero phase error: "
             "no dead zone). UP pulses when REF leads, DN when FB leads; widths differ by the phase error. "
             "Frequency detection: with REF and FB at different frequencies the net (UP - DN) duty saturates at "
             "+-0.5 with the right sign. Buffered CMOS outputs, 1.8 V, no bias. Drives ana_cp (UP / DN).\n"
             "Known limit (normal for a tri-state PFD): an edge that arrives while the reset pulse is still active is "
             "dropped, so the linear range is +-(2 pi - ~1 ns), the blind zone being the reset pulse plus the "
             "flip-flop delay (~1 ns at ss). That is 1 % of the period at a 10 MHz reference (no effect on a PLL), "
             "~10 % at 100 MHz: spec s5 / s6 check +-8 ns at 100 MHz; a 9 ns lag reads wrongly at ss.")
    tran = {"type": "tran", "step": "5p", "stop": "60n"}
    m = [".meas tran tup TRIG v(UP) VAL=0.9 TD=30n RISE=1 TARG v(UP) VAL=0.9 TD=30n FALL=1",
         ".meas tran tdn TRIG v(DN) VAL=0.9 TD=30n RISE=1 TARG v(DN) VAL=0.9 TD=30n FALL=1"]

    def mtd(td, k):  # UP / DN widths (tup<k>, tdn<k>) of the first pulses after td (td must fall between pulses)
        return [f".meas tran tup{k} TRIG v(UP) VAL=0.9 TD={td} RISE=1 TARG v(UP) VAL=0.9 TD={td} FALL=1",
                f".meas tran tdn{k} TRIG v(DN) VAL=0.9 TD={td} RISE=1 TARG v(DN) VAL=0.9 TD={td} FALL=1"]

    def fb(d):
        return f"PULSE(0 1.8 {5e-9 + d:g} 50p 50p 5n 10n)"
    items = [
        spec("s1", "REF leading FB by 1 ns (100 MHz): UP width - DN width = 1 ns +- 50 ps", "tup-tdn", tb,
             min=0.95e-9, max=1.05e-9, analysis=tran, meas=m, missing="fail"),
        spec("s2", "REF leading by 50 ps: UP width - DN width = 50 ps +- 25 ps (no dead zone)", "tup-tdn", tb,
             min=25e-12, max=75e-12, analysis=tran, meas=m, missing="fail",
             conditions={f"{tb}/Vfb.value": [fb(50e-12)]}),
        spec("s3", "FB leading by 1 ns: DN width - UP width = 1 ns +- 50 ps", "tdn-tup", tb, min=0.95e-9,
             max=1.05e-9, analysis=tran, meas=m, missing="fail", conditions={f"{tb}/Vfb.value": [fb(-1e-9)]}),
        spec("s4", "Reset pulse (DN width with REF leading by 1 ns) between 0.1 and 0.8 ns", "tdn", tb,
             min=0.1e-9, max=0.8e-9, analysis=tran, meas=m, missing="fail"),
        spec("s5", "Linear range: REF leading by 8 ns at 100 MHz (0.8 x 2 pi): UP width - DN width = 8 ns +- 0.1 ns",
             "tup5-tdn5", tb, min=7.9e-9, max=8.1e-9, analysis=tran, meas=mtd("34.5n", 5), missing="fail",
             conditions={f"{tb}/Vfb.value": [fb(8e-9)]}),
        spec("s6", "Linear range: FB leading by 8 ns at 100 MHz: DN width - UP width = 8 ns +- 0.1 ns", "tdn6-tup6", tb,
             min=7.9e-9, max=8.1e-9, analysis=tran, meas=mtd("36.5n", 6), missing="fail",
             conditions={f"{tb}/Vref.value": ["PULSE(0 1.8 15n 50p 50p 5n 10n)"], f"{tb}/Vfb.value": [fb(2e-9)]}),
    ]
    finish(s, P, notes, items)
    t = Tb(tb)
    t.vsrc("Vdd", "VDD", "0", "1.8")
    t.vsrc("Vref", "REF", "0", "PULSE(0 1.8 5n 50p 50p 5n 10n)")
    t.vsrc("Vfb", "FB", "0", fb(1e-9))
    t.cap("CU", "UP", "0", "20f")
    t.cap("CD", "DN", "0", "20f")
    t.dut("ana_pfd", "x1", {"VDD": "VDD", "REF": "REF", "FB": "FB", "UP": "UP", "DN": "DN", "VSS": "0"})
    t.code("s1", ".tran 5p 60n\n.save all")
    t.write()


# --------------------------------------------------------------------------------------------- charge pump
CP = dict(wn=4, wp=16, l=2, wnc=4, wpc=16, kc=4, kcn=5)


@cell
def gen_ana_cp():
    P = {"VDD": ("iopin", "supply", "N"), "UP": ("ipin", "signal_in", "W"), "DN": ("ipin", "signal_in", "W"),
         "IBIAS": ("ipin", "bias_in", "W"), "OUT": ("opin", "signal_out", "E"), "VSS": ("iopin", "ground", "S")}
    s = make("ana_cp", P)
    inv(s, "XI1", "UP", "upb")
    inv(s, "XI2", "DN", "dnb")
    inv(s, "XI3", "dnb", "dnd")              # DN true (two inverters)
    inv(s, "XI4", "upb", "upd")              # UP true (two inverters)
    # bias: IBIAS (10 uA) -> nMOS diode; 2x -> pMOS diode; cascode biases from weak diodes
    s.nfet("MB0", d="IBIAS", g="IBIAS", s="VSS", W=CP["wn"] / 2, L=CP["l"])
    s.nfet("MB1", d="pb", g="IBIAS", s="VSS", W=CP["wn"], L=CP["l"])          # 20 uA
    s.pfet("MB2", d="pb", g="pb", s="VDD", W=CP["wp"], L=CP["l"])
    s.nfet("MB3", d="pcb", g="IBIAS", s="VSS", W=CP["wn"] / 2, L=CP["l"])     # 10 uA into a weak pMOS diode
    s.pfet("MB4", d="pcb", g="pcb", s="VDD", W=CP["wp"] / CP["kc"], L=CP["l"])
    s.pfet("MB5", d="ncb", g="pb", s="VDD", W=CP["wp"] / 2, L=CP["l"])        # 10 uA into a weak nMOS diode
    s.nfet("MB6", d="ncb", g="ncb", s="VSS", W=CP["wn"] / CP["kcn"], L=CP["l"])
    # UP branch: pMOS source, cascode, switch
    s.pfet("MP1", d="ps", g="pb", s="VDD", W=CP["wp"], L=CP["l"])
    s.pfet("MP2", d="pc", g="pcb", s="ps", W=CP["wpc"], L=0.5)
    s.pfet("MP3", d="OUT", g="upb", s="pc", W=2, L=0.15)
    s.pfet("MP4", d="vrep", g="upd", s="pc", W=2, L=0.15)          # UP = 0: current steered to the replica
    # DN branch: nMOS sink, cascode, switch
    s.nfet("MN1", d="ns", g="IBIAS", s="VSS", W=CP["wn"], L=CP["l"])
    s.nfet("MN2", d="nc", g="ncb", s="ns", W=CP["wnc"], L=0.5)
    s.nfet("MN3", d="OUT", g="dnd", s="nc", W=1, L=0.15)
    s.nfet("MN4", d="vrep", g="dnb", s="nc", W=1, L=0.15)          # DN = 0: current steered to the replica
    # replica node: a unity-gain buffer (ana_ota_5t, 10 uA bias from MB7) keeps vrep at VOUT, so the cascode
    # nodes do not move when the switches toggle (no charge sharing into OUT)
    s.pfet("MB7", d="ob", g="pb", s="VDD", W=CP["wp"] / 2, L=CP["l"])
    s.inst(sym_ref("sky130_ana_ip", "ana_ota_5t"), "XBUF", {"VDD": "VDD", "INP": "OUT", "INN": "vrep", "IBIAS": "ob",
                                                     "OUT": "vrep", "VSS": "VSS"})
    s.inst("sky130_fd_pr/cap_mim_m3_1.sym", "CREP", {"c0": "vrep", "c1": "VSS"}, W=20, L=20, MF="1",
           model="cap_mim_m3_1", spiceprefix="X")
    tb, tbt = "tb_ana_cp", "tb_ana_cp_tran"
    notes = ("Current-steering charge pump, 20 uA (2 x IBIAS) up and down: cascoded pMOS source and nMOS sink "
             "(L = 2 um); each current is switched either to OUT (UP = 1 sources into OUT, DN = 1 sinks from it) or "
             "to a replica node held at VOUT by a unity-gain buffer (an ana_ota_5t instance, 10 uA, with ~0.8 pF), "
             "so the sources never stop and their cascode nodes do not dump charge into OUT. Both 0: OUT floats.\n"
             "Bias: IBIAS takes 10 uA sunk into the cell (from a pMOS source). Supply 1.8 V, ~70 uA. Output "
             "compliance ~0.4 .. 1.4 V (current within ~2 %, UP / DN matched within ~3.5 %); the current stays "
             ">= 90 % of its 0.9 V value from 0.3 V (DN) to 1.5 V (UP) at all corners. Both off: leakage ~pA. "
             "Drive UP / DN from ana_pfd.\n"
             "Locked-state net charge (simultaneous UP + DN pulse) is ~1..2 fC per pulse only for VOUT 0.5 .. 1.3 V "
             "(specs s6 / s7). Outside, one current source leaves saturation and the net charge grows: ~+6 fC per "
             "0.5 ns pulse at 0.2 V, ~-4.4 fC (tt) / -5.4 fC (ss) at 1.6 V. Keep VCTRL in 0.5 .. 1.3 V when locked "
             "(the reference PLL locks at 0.83 .. 1.16 V).\n"
             "Random UP / DN mismatch at 0.9 V (Monte Carlo, 40 runs per corner at 27 C, tb_ana_cp, i.e. two "
             "separate instances, so a bit pessimistic): |dI / I| mean 1.7 / 2.3 / 1.7 %, sigma 1.4 / 1.4 / 1.5 %, "
             "worst 5.2 / 5.8 / 6.6 % at tt / ss / ff (rms ~2.5 %); spec s9 <= 8 % (~3 sigma). Its effect on a locked PLL is small: the "
             "static phase error is about (dI / I) x the ~0.5 ns reset pulse, i.e. tens of ps.")
    dcan = {"type": "dc", "source": "Vout", "start": 0.2, "stop": 1.6, "step": 0.01}

    def mm(v):
        n = f"{int(round(v * 10)):02d}"
        return (f".meas dc mm{n} FIND par('(abs(i(Vo1))-abs(i(Vo2)))/(abs(i(Vo1))+abs(i(Vo2)))*2') AT={v}")
    mms = [mm(v) for v in (0.4, 0.6, 0.9, 1.2, 1.4)]
    items = [
        spec("s1", "UP current at VOUT = 0.9 V between 17 and 23 uA", "abs(iup)", tb, min=17e-6, max=23e-6,
             analysis=dcan, meas=".meas dc iup FIND i(Vo1) AT=0.9"),
        spec("s2", "DN current at VOUT = 0.9 V between 17 and 23 uA", "abs(idn)", tb, min=17e-6, max=23e-6,
             analysis=dcan, meas=".meas dc idn FIND i(Vo2) AT=0.9"),
        spec("s3", "UP / DN current mismatch within +-5 % for VOUT 0.4 .. 1.4 V (+-7 % at 125 C)",
             "max(abs(mm04), abs(mm06), abs(mm09), abs(mm12), abs(mm14))", tb, max=0.05, analysis=dcan, meas=mms,
             temps={-40: {}, 27: {}, 125: {"max": 0.07}}),
        spec("s4", "UP current at VOUT = 1.4 V at least 90 % of its value at 0.9 V (compliance)",
             "abs(iup14/iup)", tb, min=0.9, analysis=dcan,
             meas=[".meas dc iup FIND i(Vo1) AT=0.9", ".meas dc iup14 FIND i(Vo1) AT=1.4"]),
        spec("s5", "DN current at VOUT = 0.4 V at least 90 % of its value at 0.9 V (compliance)",
             "abs(idn04/idn)", tb, min=0.9, analysis=dcan,
             meas=[".meas dc idn FIND i(Vo2) AT=0.9", ".meas dc idn04 FIND i(Vo2) AT=0.4"]),
        spec("s6", "Net charge of a simultaneous 2 ns UP + DN pulse (locked state) below 5 fC (one pulse alone: "
             "40 fC)", "abs(qnet)", tbt, max=5e-15,
             analysis={"type": "tran", "step": "10p", "stop": "40n"},
             meas=".meas tran qnet INTEG i(Vo) FROM=9n TO=30n"),
        spec("s7", "Net charge of a simultaneous 2 ns UP + DN pulse below 5 fC at the ends of the locked range "
             "(VOUT = 0.5 V and 1.3 V)", "abs(qnet)", tbt, max=5e-15,
             analysis={"type": "tran", "step": "10p", "stop": "40n"},
             meas=".meas tran qnet INTEG i(Vo) FROM=9n TO=30n", conditions={f"{tbt}/Vo.value": ["0.5", "1.3"]}),
        spec("s8", "Output leakage with UP = DN = 0 (VOUT 0.9 V, 60 .. 105 ns, after the UP + DN pulse at 10 ns has settled) "
             "below 1 nA (-40 .. 125 C)", "abs(ileak)", tbt,
             max=1e-9, temps=[-40, 27, 125], analysis={"type": "tran", "step": "10p", "stop": "110n"},
             meas=".meas tran ileak AVG i(Vo) FROM=60n TO=105n"),
        spec("s9", "UP / DN current mismatch at VOUT = 0.9 V within +-8 % including random device mismatch (meant "
             "for check_specs Monte Carlo runs; nominal is systematic only)", "abs(mm09)", tb, max=0.08,
             analysis=dcan, meas=mm(0.9)),
    ]
    finish(s, P, notes, items)
    t = Tb(tb)
    t.vsrc("Vdd", "VDD", "0", "1.8")
    t.isrc("Ib1", "VDD", "IB1", "10u")
    t.isrc("Ib2", "VDD", "IB2", "10u")
    t.vsrc("Vout", "OUTV", "0", "0.9")
    t.vsrc("Vo1", "O1", "OUTV", "0")
    t.vsrc("Vo2", "O2", "OUTV", "0")
    t.dut("ana_cp", "x1", {"VDD": "VDD", "UP": "VDD", "DN": "0", "IBIAS": "IB1", "OUT": "O1", "VSS": "0"})
    t.dut("ana_cp", "x2", {"VDD": "VDD", "UP": "0", "DN": "VDD", "IBIAS": "IB2", "OUT": "O2", "VSS": "0"})
    t.code("s1", ".dc Vout 0.2 1.6 0.01\n.save all")
    t.write()
    t = Tb(tbt)
    t.vsrc("Vdd", "VDD", "0", "1.8")
    t.isrc("Ib", "VDD", "IBIAS", "10u")
    t.vsrc("Vup", "UP", "0", "PULSE(0 1.8 10n 50p 50p 2n 100n)")
    t.vsrc("Vdn", "DN", "0", "PULSE(0 1.8 10n 50p 50p 2n 100n)")
    t.vsrc("Vo", "OUT", "0", "0.9")
    t.dut("ana_cp", "x1", {"VDD": "VDD", "UP": "UP", "DN": "DN", "IBIAS": "IBIAS", "OUT": "OUT", "VSS": "0"})
    t.code("s1", ".tran 10p 40n\n.save all")
    t.write()
