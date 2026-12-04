"""ana-sig generator, comparators and sample-and-hold: ana_comp_strongarm, ana_comp_hyst, ana_sh.

    pixi run python ~/undine-projects/sky130_ip/scripts/gen_ana_sig_comp.py [cell ...]     # default: these three
    (gen_ana_sig.py [cell ...] runs them too: gen_ana_sig_sw imports this module)

These generators were moved here from gen_ana_sig.py / gen_ana_sig_dac.py (fix-logicsw, 2026-11-23). They register
with final_cell, so an older @cell of the same name left in another generator does not replace them.
"""
from __future__ import annotations

import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from gen_ana_sig_lib import CELLS, Tb, final_cell, finish, inv, make, nor2, spec, sym_ref  # noqa: E402

MINE = ("ana_comp_strongarm", "ana_comp_hyst", "ana_sh")


# --------------------------------------------------------------------------------------------- StrongARM comparator
SA = dict(wt=12, wi=8, li=0.3, wn=2, wp=2, wr=1, im="nfet_01v8")   # standard-Vt inputs (LVT: see the notes)


def sa_pulse(dv, period=10e-9):
    """INP - INN = +dv during [0, T), -dv during [T, 2T) ... (Vdp gives half of it: INP - CM)."""
    h = dv / 2
    return f"PULSE({h:g} {-h:g} {period:g} 20p 20p {period - 20e-12:g} {2 * period:g})"


@final_cell
def gen_ana_comp_strongarm():
    P = {"VDD": ("iopin", "supply", "N"), "CLK": ("ipin", "clock", "W"), "INP": ("ipin", "signal_in", "W"),
         "INN": ("ipin", "signal_in", "W"), "OUTP": ("opin", "signal_out", "E"), "OUTN": ("opin", "signal_out", "E"),
         "VSS": ("iopin", "ground", "S")}
    s = make("ana_comp_strongarm", P)
    s.nfet("M0", d="tail", g="CLK", s="VSS", W=SA["wt"], L=0.15)
    s.nfet("M1", d="dn", g="INP", s="tail", W=SA["wi"], L=SA["li"], model=SA["im"])
    s.nfet("M2", d="dp", g="INN", s="tail", W=SA["wi"], L=SA["li"], model=SA["im"])
    s.nfet("M3", d="xn", g="xp", s="dn", W=SA["wn"], L=0.15)
    s.nfet("M4", d="xp", g="xn", s="dp", W=SA["wn"], L=0.15)
    s.pfet("M5", d="xn", g="xp", s="VDD", W=SA["wp"], L=0.15)
    s.pfet("M6", d="xp", g="xn", s="VDD", W=SA["wp"], L=0.15)
    s.pfet("M7", d="xn", g="CLK", s="VDD", W=SA["wr"], L=0.15)
    s.pfet("M8", d="xp", g="CLK", s="VDD", W=SA["wr"], L=0.15)
    s.pfet("M9", d="dn", g="CLK", s="VDD", W=SA["wr"], L=0.15)
    s.pfet("M10", d="dp", g="CLK", s="VDD", W=SA["wr"], L=0.15)
    inv(s, "XIS", "xn", "set", wn=0.84, wp=2)      # xn falls when INP > INN
    inv(s, "XIR", "xp", "rst", wn=0.84, wp=2)
    nor2(s, "XNQ", "rst", "OUTN", "OUTP", wn=1.26, wp=3)      # sized for post-layout margin (OUTP rise: 2 NORs)
    nor2(s, "XNQB", "set", "OUTP", "OUTN", wn=1.26, wp=3)
    tb, tbos = "tb_ana_comp_strongarm", "tb_ana_comp_strongarm_os"
    notes = ("Clocked StrongARM latch comparator (nMOS input pair, tail clocked by CLK) with an SR (NOR) latch on "
             "its outputs. CLK = 0: reset (internal nodes precharged to VDD, the SR latch holds the last decision); "
             "CLK rising: evaluate. OUTP = 1 when INP > INN at the rising edge, OUTN its complement; outputs valid "
             "from the decision time after CLK rises until the next decision. No static bias current.\n"
             "Input common mode 0.85 .. 1.2 V at a 100 MHz clock (4.95 ns evaluation), specified at both ends "
             "(decision time at 1 mV <= 1.2 ns: s7 / s8; offset with mismatch: s9). (An earlier note said 0.6 .. "
             "1.4 V: wrong.) Below the range the evaluation current of the 8/0.3 um input pair is too small: at "
             "0.7 V a decision takes up to ~5 ns at ss -40 C, and at 0.6 V the latch may not resolve within the 5 ns "
             "evaluation (OUTP / OUTN can then both sit near mid-rail). Above it the decision is fast (<= 0.7 ns up "
             "to 1.7 V) but the offset sigma grows (input pair at large overdrive: ~8 mV at 1.4 V). LVT inputs were tried: they "
             "reach CM 0.7 V but the offset sigma is worse (5.1 mV at 0.9 V, 10 mV at 1.4 V, 15 mV at 1.7 V), so the "
             "standard-Vt pair stays. Use at CM ~0.9 V (SAR: INN = VREF / 2). Supply 1.8 V.\n"
             "Offset (Monte Carlo mismatch, tt 27 C, 40 runs): sigma ~4.2..4.6 mV at CM 0.9 V (+-15 mV = ~3.3 sigma), "
             "~4.3 mV at 0.85 V, ~5.3 mV at 1.2 V (limit +-20 mV at the CM limits, >= 3.7 sigma). Run s6 / s9 with "
             "check_specs mismatch to check it.")
    tran = {"type": "tran", "step": "10p", "stop": "60n"}
    tdr = ".meas tran tdr TRIG v(CLK) VAL=0.9 TD=20n RISE=1 TARG v(OUTP) VAL=0.9 TD=20n RISE=1"
    tdf = ".meas tran tdf TRIG v(CLK) VAL=0.9 TD=30n RISE=1 TARG v(OUTP) VAL=0.9 TD=30n FALL=1"
    c10 = {f"{tb}/Vdp.value": [sa_pulse(10e-3)]}
    CML = ["0.85", "1.2"]
    tos = {"type": "tran", "step": "50p", "stop": "4.1u"}
    mos = ".meas tran vos FIND par('v(INP)-v(INN)') WHEN v(OUTP)=0.9 RISE=1 TD=60n"
    items = [
        spec("s1", "Decision time (CLK rise to OUTP rise, 50 %) at |INP - INN| = 1 mV at most 1.2 ns", "tdr", tb,
             max=1.2e-9, analysis=tran, meas=tdr, missing="fail"),
        spec("s2", "Decision time (CLK rise to OUTP fall) at 1 mV at most 1.2 ns", "tdf", tb, max=1.2e-9,
             analysis=tran, meas=tdf, missing="fail"),
        spec("s3", "Decision time (CLK rise to OUTP rise) at 10 mV at most 0.8 ns", "tdr", tb, max=0.8e-9,
             analysis=tran, meas=tdr, missing="fail", conditions=c10),
        spec("s4", "Decision time (CLK rise to OUTP fall) at 10 mV at most 0.8 ns", "tdf", tb, max=0.8e-9,
             analysis=tran, meas=tdf, missing="fail", conditions=c10),
        spec("s5", "Power at 100 MHz clock (VCM 0.9 V, toggling decisions) at most 50 uW", "-idd*1.8", tb,
             max=50e-6, analysis=tran, meas=".meas tran idd AVG i(Vdd) FROM=20n TO=60n"),
        spec("s6", "Input-referred offset at VCM 0.9 V (slow ramp of INP - INN over +-30 mV, where the decision "
             "flips) within +-15 mV (run with mismatch: sigma ~4.2..4.6 mV, ~3.3 sigma)", "vos", tbos,
             min=-15e-3, max=15e-3, analysis=tos, meas=mos, missing="fail"),
        spec("s7", "Decision time (CLK rise to OUTP rise) at 1 mV at the CM limits 0.85 V and 1.2 V at most 1.2 ns",
             "tdr", tb, max=1.2e-9, analysis=tran, meas=tdr, missing="fail", conditions={f"{tb}/Vcm.value": CML}),
        spec("s8", "Decision time (CLK rise to OUTP fall) at 1 mV at the CM limits 0.85 V and 1.2 V at most 1.2 ns",
             "tdf", tb, max=1.2e-9, analysis=tran, meas=tdf, missing="fail", conditions={f"{tb}/Vcm.value": CML}),
        spec("s9", "Input-referred offset at the CM limits 0.85 V and 1.2 V within +-20 mV (run with mismatch: "
             "sigma ~4.3 mV at 0.85 V, ~5.3 mV at 1.2 V; wider than s6 because sigma grows with CM)", "vos", tbos,
             min=-20e-3, max=20e-3, analysis=tos, meas=mos, missing="fail",
             conditions={f"{tbos}/Vcm.value": CML}),
    ]
    finish(s, P, notes, items)
    pm = {"VDD": "VDD", "CLK": "CLK", "INP": "INP", "INN": "INN", "OUTP": "OUTP", "OUTN": "OUTN", "VSS": "0"}
    for name, vd, stop in ((tb, sa_pulse(1e-3), "60n"), (tbos, "PWL(0 -15m 4.1u 15m)", "4.1u")):
        t = Tb(name)
        t.vsrc("Vdd", "VDD", "0", "1.8")
        t.vsrc("Vclk", "CLK", "0", "PULSE(0 1.8 4.95n 50p 50p 4.95n 10n)")
        t.vsrc("Vcm", "CM", "0", "0.9")
        t.vsrc("Vdp", "INP", "CM", vd)
        t.inst("devices/vcvs.sym", "Edn", {"p": "INN", "m": "CM", "cp": "CM", "cm": "INP"}, value="1")
        t.cap("CP", "OUTP", "0", "10f")
        t.cap("CN", "OUTN", "0", "10f")
        t.dut("ana_comp_strongarm", "x1", pm)
        t.code("s1", f".tran 10p {stop}\n.save all")
        t.write()


# --------------------------------------------------------------------------------------------- hysteresis comparator
CH = dict(wd=8, wx=10.4, wi=4, lmodel="pfet_01v8_lvt")   # wide LVT loads: low VSG keeps the input pair saturated


@final_cell
def gen_ana_comp_hyst():
    P = {"VDD": ("iopin", "supply", "N"), "INP": ("ipin", "signal_in", "W"), "INN": ("ipin", "signal_in", "W"),
         "IBIAS": ("ipin", "bias_in", "W"), "OUT": ("opin", "signal_out", "E"), "VSS": ("iopin", "ground", "S")}
    s = make("ana_comp_hyst", P)
    s.nfet("MB", d="IBIAS", g="IBIAS", s="VSS", W=4, L=1)
    s.nfet("MT", d="tail", g="IBIAS", s="VSS", W=8, L=1)          # wide: small Vdsat for a low input CM
    s.nfet("M1", d="a", g="INN", s="tail", W=CH["wi"], L=0.5)
    s.nfet("M2", d="b", g="INP", s="tail", W=CH["wi"], L=0.5)
    lm = CH["lmodel"]
    s.pfet("M3", d="a", g="a", s="VDD", W=CH["wd"], L=1, model=lm)          # diode loads
    s.pfet("M4", d="b", g="b", s="VDD", W=CH["wd"], L=1, model=lm)
    s.pfet("M3X", d="a", g="b", s="VDD", W=CH["wx"], L=1, model=lm)         # cross-coupled: positive feedback
    s.pfet("M4X", d="b", g="a", s="VDD", W=CH["wx"], L=1, model=lm)
    # second stage: differential to single ended
    s.pfet("M5", d="c", g="a", s="VDD", W=CH["wd"], L=1, model=lm)
    s.pfet("M6", d="o2", g="b", s="VDD", W=CH["wd"], L=1, model=lm)
    s.nfet("M7", d="c", g="c", s="VSS", W=1, L=1)
    s.nfet("M8", d="o2", g="c", s="VSS", W=1, L=1)
    inv(s, "XI1", "o2", "o3", wn=0.42, wp=1)
    inv(s, "XI2", "o3", "OUT", wn=0.84, wp=2)
    tb, tbd, tbcm = "tb_ana_comp_hyst", "tb_ana_comp_hyst_delay", "tb_ana_comp_hyst_cm"
    notes = ("Continuous-time comparator with built-in hysteresis: nMOS input pair with diode-connected pMOS loads "
             "and cross-coupled pMOS (positive feedback sets the hysteresis, ~20 mV), a differential-to-single-ended "
             "second stage and two inverters (rail-to-rail CMOS output).\n"
             "OUT = 1 when INP > INN + Vhys/2, OUT = 0 when INP < INN - Vhys/2.\n"
             "Bias: IBIAS takes 10 uA sunk into the cell (from a pMOS source); tail 20 uA. Supply 1.8 V.\n"
             "Input CM 0.7 .. 1.4 V, specified at both ends (s6 / s7: hysteresis 8..30 mV, centre within 5 mV; s8: no "
             "chatter with a 3 mV-peak 1 MHz sine on a slow ramp). The hysteresis spreads ~12..27 mV over corners, "
             "temperatures and CM (lowest at ff 125 C, low CM). The loads are wide LVT pMOS (low VSG) so the input "
             "pair stays saturated up to CM 1.4 V: with the earlier standard-Vt 2/1 um loads the pair went into "
             "triode above CM ~1.15 V and the hysteresis vanished. Below CM ~0.65 V the tail leaves saturation and "
             "the hysteresis shrinks (not specified there).")
    tri = {"type": "tran", "step": "10n", "stop": "40u"}
    m_r = ".meas tran vtr FIND v(INP) WHEN v(OUT)=0.9 RISE=1"
    m_f = ".meas tran vtf FIND v(INP) WHEN v(OUT)=0.9 FALL=1"
    dly = {"type": "tran", "step": "0.1n", "stop": "1u"}
    tcm = {"type": "tran", "step": "10n", "stop": "200u", "tmax": "10n"}
    m_cm = [".meas tran vtr FIND par('v(MID)-v(INN)') WHEN v(OUT)=0.9 RISE=1",
            ".meas tran vtf FIND par('v(MID)-v(INN)') WHEN v(OUT)=0.9 FALL=1"]
    CMS = ["0.7", "1.4"]
    items = [
        spec("s1", "Hysteresis (rising minus falling trip point at VCM 0.9 V) between 10 and 30 mV", "vtr-vtf", tb,
             min=10e-3, max=30e-3, analysis=tri, meas=[m_r, m_f], missing="fail"),
        spec("s2", "Centre of the hysteresis within +-5 mV of INN (systematic offset)", "(vtr+vtf)/2-0.9", tb,
             min=-5e-3, max=5e-3, analysis=tri, meas=[m_r, m_f], missing="fail"),
        spec("s3", "Propagation delay, INP rising 50 mV beyond INN (OUT rises) at most 20 ns", "tpr", tbd,
             max=20e-9, analysis=dly, missing="fail",
             meas=".meas tran tpr TRIG v(INP) VAL=0.9 RISE=1 TARG v(OUT) VAL=0.9 RISE=1"),
        spec("s4", "Propagation delay, INP falling 50 mV below INN (OUT falls) at most 20 ns", "tpf", tbd,
             max=20e-9, analysis=dly, missing="fail",
             meas=".meas tran tpf TRIG v(INP) VAL=0.9 FALL=1 TARG v(OUT) VAL=0.9 FALL=1"),
        spec("s5", "Supply current (static, incl. 10 uA IBIAS) at most 60 uA", "-idd", tbd, max=60e-6,
             analysis=dly, meas=".meas tran idd AVG i(Vdd) FROM=100n TO=400n"),
        spec("s6", "Hysteresis at the input CM limits (INN = 0.7 V and 1.4 V) between 8 and 30 mV", "vtr-vtf", tbcm,
             min=8e-3, max=30e-3, analysis=tcm, meas=m_cm, missing="fail", conditions={f"{tbcm}/Vref.value": CMS}),
        spec("s7", "Centre of the hysteresis at the CM limits within +-5 mV of INN", "(vtr+vtf)/2", tbcm,
             min=-5e-3, max=5e-3, analysis=tcm, meas=m_cm, missing="fail", conditions={f"{tbcm}/Vref.value": CMS}),
        spec("s8", "No chatter: slow ramp (0.6 mV/us) with a 3 mV-peak 1 MHz sine on INP, INN = 0.7 / 1.0 / 1.4 V: "
             "OUT stays at the rails between the trips (min of ohi, VDD-olo1, VDD-olo2 at least 1.7 V)",
             "min(ohi, 1.8-olo1, 1.8-olo2)", tbcm, min=1.7, analysis=tcm, missing="fail",
             meas=[".meas tran olo1 MAX v(OUT) FROM=1u TO=45u", ".meas tran ohi MIN v(OUT) FROM=80u TO=140u",
                   ".meas tran olo2 MAX v(OUT) FROM=185u TO=200u"],
             conditions={f"{tbcm}/Vref.value": ["0.7", "1.0", "1.4"], f"{tbcm}/Vn.value": ["SIN(0 3m 1Meg)"]}),
    ]
    finish(s, P, notes, items)
    pm = {"VDD": "VDD", "INP": "INP", "INN": "INN", "IBIAS": "IBIAS", "OUT": "OUT", "VSS": "0"}
    for name, vin, stop in ((tb, "PWL(0 0.85 20u 0.95 40u 0.85)", "40u"),
                            (tbd, "PWL(0 0.85 400n 0.85 401n 0.95 700n 0.95 701n 0.85)", "1u")):
        t = Tb(name)
        t.vsrc("Vdd", "VDD", "0", "1.8")
        t.isrc("Ib", "VDD", "IBIAS", "10u")
        t.vsrc("Vin", "INP", "0", vin)
        t.vsrc("Vref", "INN", "0", "0.9")
        t.cap("CL", "OUT", "0", "20f")
        t.dut("ana_comp_hyst", "x1", pm)
        t.code("s1", f".tran {'10n' if name == tb else '0.1n'} {stop}\n.save all")
        t.write()
    # CM range / chatter: INN = Vref (condition), INP = INN + slow ramp (Vramp) + optional sine (Vn)
    t = Tb(tbcm)
    t.vsrc("Vdd", "VDD", "0", "1.8")
    t.isrc("Ib", "VDD", "IBIAS", "10u")
    t.vsrc("Vref", "INN", "0", "0.9")
    t.vsrc("Vramp", "MID", "INN", "PWL(0 -30m 100u 30m 200u -30m)")
    t.vsrc("Vn", "INP", "MID", "SIN(0 0 1Meg)")
    t.cap("CL", "OUT", "0", "20f")
    t.dut("ana_comp_hyst", "x1", pm)
    t.code("s1", ".tran 10n 200u\n.save all")
    t.write()


# --------------------------------------------------------------------------------------------- sample and hold
SH = dict(wnd=3, wpd=10)     # dummy nMOS / pMOS widths (switch: nMOS 6/0.15, pMOS 20/0.5 LVT)


@final_cell
def gen_ana_sh():
    P = {"VDD": ("iopin", "supply", "N"), "VIN": ("ipin", "signal_in", "W"), "SAMPLE": ("ipin", "signal_in", "W"),
         "IBIAS": ("ipin", "bias_in", "W"), "OUT": ("opin", "signal_out", "E"), "VSS": ("iopin", "ground", "S")}
    s = make("ana_sh", P)
    s.inst(sym_ref("sky130_ana_ip", "ana_tgate"), "XSW", {"VDD": "VDD", "A": "VIN", "EN": "SAMPLE", "B": "hold",
                                                   "VSS": "VSS"})
    s.inst("sky130_fd_pr/cap_mim_m3_1.sym", "CH", {"c0": "hold", "c1": "VSS"}, W=32, L=32, MF="1",
           model="cap_mim_m3_1", spiceprefix="X")
    s.inst(sym_ref("sky130_ana_ip", "ana_vbuf"), "XBUF", {"VDD": "VDD", "VIN": "hold", "IBIAS": "IBIAS", "OUT": "OUT",
                                                   "VSS": "VSS"})
    # charge-injection dummies on the hold node (source = drain = hold), switched in antiphase to XSW's devices
    inv(s, "XI1", "SAMPLE", "sb")          # like XSW's own EN inverter: sb rises as the switch's nMOS turns off
    inv(s, "XI2", "sb", "sd")
    s.nfet("MDN", d="hold", g="sb", s="hold", b="VSS", W=SH["wnd"], L=0.15, model="nfet_01v8_lvt")
    s.pfet("MDP", d="hold", g="sd", s="hold", b="VDD", W=SH["wpd"], L=0.5, model="pfet_01v8_lvt")
    tb, tbp = "tb_ana_sh", "tb_ana_sh_ped"
    notes = ("Sample-and-hold: an ana_tgate switch (SAMPLE = 1 tracks, 0 holds) onto a ~2 pF MIM hold capacitor, "
             "buffered by ana_vbuf (drives 10 kOhm || 10 pF). Bias: IBIAS takes 10 uA sunk into the cell (for "
             "ana_vbuf). Supply 1.8 V. Input / output range 0.5 .. 1.5 V (verified with full-scale steps: held error "
             "<= 1.2 mV at both ends; ana_vbuf's own spec range starts at 0.6 V). Track time >= ~1 us for "
             "1 mV accuracy at OUT (the buffer settles slower than the switch / capacitor). Droop from the switch "
             "leakage (uV / us).\n"
             "Charge-injection dummies: a half-size LVT nMOS (3/0.15 um) and pMOS (10/0.5 um) with source = drain = "
             "hold, switched in antiphase to the tgate's devices (own inverters), cancel the switch's channel charge "
             "and gate feedthrough. Pedestal < 1 mV over 0.5 .. 1.5 V, tt/ss/ff, -40..125 C (s2, s4: limit +-2 mV). "
             "Without them (earlier version) it was signal dependent: -1..-6 mV at 0.5 V, +10..+17 mV at 1.5 V (a ~2 % "
             "gain error), from the 20 um pMOS.")
    tran = {"type": "tran", "step": "2n", "stop": "6u"}
    tped = {"type": "tran", "step": "2n", "stop": "4u"}
    PEDL, PEDT = 2e-3, [-40, 27, 125]
    items = [
        spec("s1", "Tracking: OUT within 3 mV of VIN (1.2 V) at the end of a 2 us track phase (10 k || 10 pF)",
             "abs(etrk)", tb, max=3e-3, analysis=tran, meas=".meas tran etrk FIND par('v(OUT)-v(VIN)') AT=2.99u"),
        spec("s2", "Hold step at VIN 1.2 V (pedestal: OUT 200 ns after SAMPLE falls minus OUT before) within +-2 mV",
             "vped", tb, min=-PEDL, max=PEDL, analysis=tran, temps=PEDT,
             meas=[".meas tran vb4 FIND v(OUT) AT=2.99u", ".meas tran vaf FIND v(OUT) AT=3.2u",
                   ".meas tran vped param='vaf-vb4'"]),
        spec("s3", "Droop over 2 us of hold (input moved to 0.6 V meanwhile) at most 2 mV", "abs(vdr)", tb,
             max=2e-3, analysis=tran,
             meas=[".meas tran vh1 FIND v(OUT) AT=3.2u", ".meas tran vh2 FIND v(OUT) AT=5.2u",
                   ".meas tran vdr param='vh2-vh1'"]),
        spec("s4", "Pedestal at the ends of the input range (VIN = 0.5 V and 1.5 V; OUT 200 ns after SAMPLE falls "
             "minus OUT before) within +-2 mV", "vped", tbp, min=-PEDL, max=PEDL, analysis=tped,
             conditions={f"{tbp}/Vin.value": ["0.5", "1.5"]}, temps=PEDT,
             meas=[".meas tran vb4 FIND v(OUT) AT=2.99u", ".meas tran vaf FIND v(OUT) AT=3.2u",
                   ".meas tran vped param='vaf-vb4'"]),
    ]
    finish(s, P, notes, items)
    t = Tb(tb)
    t.vsrc("Vdd", "VDD", "0", "1.8")
    t.isrc("Ib", "VDD", "IBIAS", "10u")
    t.vsrc("Vin", "VIN", "0", "PWL(0 0.6 1u 0.6 1.01u 1.2 3.5u 1.2 3.51u 0.6)")
    t.vsrc("Vs", "SAMPLE", "0", "PWL(0 1.8 3u 1.8 3.002u 0)")
    t.cap("CL", "OUT", "0", "10p")
    t.res("RL", "OUT", "0", "10k")
    t.dut("ana_sh", "x1", {"VDD": "VDD", "VIN": "VIN", "SAMPLE": "SAMPLE", "IBIAS": "IBIAS", "OUT": "OUT",
                           "VSS": "0"})
    t.code("s1", ".tran 2n 6u\n.save all")
    t.write()
    t = Tb(tbp)                    # pedestal vs input level: VIN constant (condition), track 3 us then hold
    t.vsrc("Vdd", "VDD", "0", "1.8")
    t.isrc("Ib", "VDD", "IBIAS", "10u")
    t.vsrc("Vin", "VIN", "0", "1.5")
    t.vsrc("Vs", "SAMPLE", "0", "PWL(0 1.8 3u 1.8 3.002u 0)")
    t.cap("CL", "OUT", "0", "10p")
    t.res("RL", "OUT", "0", "10k")
    t.dut("ana_sh", "x1", {"VDD": "VDD", "VIN": "VIN", "SAMPLE": "SAMPLE", "IBIAS": "IBIAS", "OUT": "OUT",
                           "VSS": "0"})
    t.code("s1", ".tran 2n 4u\n.save all")
    t.write()


if __name__ == "__main__":
    for c in sys.argv[1:] or MINE:
        CELLS[c]()
        print("wrote", c)
