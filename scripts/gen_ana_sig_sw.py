"""ana-sig generator, switches and logic interfaces: ana_tgate, ana_amux4, ana_level_up, ana_level_down, ana_schmitt.

    pixi run python ~/undine-projects/sky130_ip/scripts/gen_ana_sig.py ana_tgate ...
"""
from __future__ import annotations

import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from gen_ana_sig_lib import Tb, cell, finish, inv, make, nand2, nand3, nor2, spec  # noqa: E402
import gen_ana_sig_comp  # noqa: E402,F401  (ana_comp_strongarm, ana_comp_hyst, ana_sh: registered as final cells)

TG = dict(wn=6, ln=0.15, wp=20, lp=0.5, nmodel="nfet_01v8_lvt", pmodel="pfet_01v8_lvt")


def tgate(s, name, a, b, en, enb, wn=None, wp=None, vdd="VDD", vss="VSS"):
    s.nfet(f"{name}N", d=b, g=en, s=a, b=vss, W=wn or TG["wn"], L=TG["ln"], model=TG["nmodel"])
    s.pfet(f"{name}P", d=b, g=enb, s=a, b=vdd, W=wp or TG["wp"], L=TG["lp"], model=TG["pmodel"])


def ron_tb(name, dut, pins, a="A", b="B", stop=1.8):
    """10 uA forced from a to b; b swept 0 .. stop by Vb. Ron = (v(a) - v(b)) / 10 uA."""
    t = Tb(name)
    t.vsrc("Vdd", "VDD", "0", "1.8")
    t.isrc("Ir", "0", a, "10u")          # 10 uA out of the source into node a
    t.vsrc("Vb", b, "0", "0.9")
    t.dut(dut, "x1", pins)
    t.code("s1", f".dc Vb 0 {stop} 0.01\n.save all")
    t.write()


DCR = {"type": "dc", "source": "Vb", "start": 0, "stop": 1.79, "step": 0.01}
TRON = {-40: {"max": 1100}, 27: {}, 125: {}}
TLK = {-40: {}, 27: {}, 125: {"max": 8e-6}}          # amux4 leakage (3 off LVT switches), incl. sf / fs
C5 = ["tt", "ss", "ff", "sf", "fs"]                    # leakage specs: the skew corners leak most (fs: the LVT pMOS)
DCL = {"type": "dc", "source": "Vout", "start": 0, "stop": 0.01, "step": 0.01}
QBBM = 20e-15     # break-before-make: switch charge injection only (no shoot-through), see gen_ana_amux4


# --------------------------------------------------------------------------------------------- transmission gate
@cell
def gen_ana_tgate():
    P = {"VDD": ("iopin", "supply", "N"), "A": ("iopin", "inout", "W"), "EN": ("ipin", "signal_in", "W"),
         "B": ("iopin", "inout", "E"), "VSS": ("iopin", "ground", "S")}
    s = make("ana_tgate", P)
    inv(s, "XI1", "EN", "ENB")
    tgate(s, "MS", "A", "B", "EN", "ENB")
    tb, tboff = "tb_ana_tgate", "tb_ana_tgate_off"
    notes = ("CMOS transmission gate of LVT devices (nMOS 6/0.15 um || pMOS 20/0.5 um) with its own inverter for "
             "EN: EN = 1 connects A and B, EN = 0 isolates them. Signals 0 .. VDD (1.8 V). No bias. Body of the nMOS "
             "at VSS, of the pMOS at VDD; A / B must stay within the rails.\n"
             "LVT devices because standard-Vt ones leave a mid-rail dead zone at 1.8 V (Ron ~20 kOhm at ss). Ron peaks "
             "near mid-rail (~0.8 kOhm at ss); the price is off leakage: ~1 nA typ, 12 nA ff, 42 nA at fs (the LVT "
             "pMOS 20/0.5 um leaks most at fs) at 27 C; up to ~2.5 uA at fs 125 C. A longer pMOS (40/0.75 um) would "
             "leak < 20 nA at fs but triples the switch charge (worse pedestal in ana_sh), so the limits cover fs "
             "instead.")
    items = [
        spec("s1", "On-resistance at most 1 kOhm over the whole 0 .. 1.8 V range (EN = 1; 1.1 kOhm at -40 C)", "ronmax", tb,
             max=1000, temps=TRON, analysis=DCR, meas=".meas dc ronmax MAX par('(v(A)-v(B))/10u')"),
        spec("s2", "Off: current through the switch (EN = 0, A = 1.8 V, B swept 0 .. 1.8 V) at most 50 nA (3 uA at 125 C: LVT; "
             "corners incl. sf / fs)", "ileak", tboff, max=50e-9, temps={-40: {}, 27: {}, 125: {"max": 3e-6}}, corners=C5,
             analysis=DCR, meas=".meas dc ileak MAX par('abs(i(Vb))')"),
    ]
    finish(s, P, notes, items)
    ron_tb(tb, "ana_tgate", {"VDD": "VDD", "A": "A", "EN": "VDD", "B": "B", "VSS": "0"})
    t = Tb(tboff)
    t.vsrc("Vdd", "VDD", "0", "1.8")
    t.vsrc("Va", "A", "0", "1.8")
    t.vsrc("Vb", "B", "0", "0")
    t.dut("ana_tgate", "x1", {"VDD": "VDD", "A": "A", "EN": "0", "B": "B", "VSS": "0"})
    t.code("s1", ".dc Vb 0 1.8 0.01\n.save all")
    t.write()


# --------------------------------------------------------------------------------------------- 4:1 analog mux
def nor3(s, name, a, b, c, y, vdd="VDD", vss="VSS", wn=0.42, wp=1.5):
    for k, g in (("A", a), ("B", b), ("C", c)):
        s.nfet(f"{name}N{k}", d=y, g=g, s=vss, b=vss, W=wn, L=0.15)
    m1, m2 = f"{name.lower()}_m1", f"{name.lower()}_m2"
    s.pfet(f"{name}PA", d=m1, g=a, s=vdd, b=vdd, W=wp, L=0.15)
    s.pfet(f"{name}PB", d=m2, g=b, s=m1, b=vdd, W=wp, L=0.15)
    s.pfet(f"{name}PC", d=y, g=c, s=m2, b=vdd, W=wp, L=0.15)


@cell
def gen_ana_amux4():
    P = {"VDD": ("iopin", "supply", "N"),
         **{f"IN{i}": ("iopin", "inout", "W") for i in range(4)},
         "SEL0": ("ipin", "signal_in", "W"), "SEL1": ("ipin", "signal_in", "W"), "EN": ("ipin", "signal_in", "W"),
         "OUT": ("iopin", "inout", "E"), "VSS": ("iopin", "ground", "S")}
    s = make("ana_amux4", P)
    inv(s, "XS0", "SEL0", "s0b")
    inv(s, "XS1", "SEL1", "s1b")
    # decoder with break-before-make: channel i turns on only when it is decoded AND every other channel's switch
    # gate en_j is already low (en_i = dec_i & ~(en_j | en_k | en_l)), so the old switch opens before the new closes
    for i in range(4):
        b0 = "SEL0" if i & 1 else "s0b"
        b1 = "SEL1" if i & 2 else "s1b"
        nand3(s, f"XD{i}", "EN", b1, b0, f"decb{i}")
        inv(s, f"XC{i}", f"decb{i}", f"dec{i}")
        nor3(s, f"XO{i}", *[f"en{j}" for j in range(4) if j != i], f"ok{i}")
        nand2(s, f"XN{i}", f"dec{i}", f"ok{i}", f"enb{i}", wp=3)       # strong pull-up: the pMOS switch opens fast
        inv(s, f"XE{i}", f"enb{i}", f"en{i}", wn=0.42, wp=2)            # high threshold: en falls once enb is ~high
        tgate(s, f"MS{i}", f"IN{i}", "OUT", f"en{i}", f"enb{i}")
    tb, tboff, tbsw, tbbm = "tb_ana_amux4", "tb_ana_amux4_off", "tb_ana_amux4_sel", "tb_ana_amux4_bbm"
    notes = ("4:1 analog multiplexer: four LVT CMOS transmission gates (nMOS 6/0.15 || pMOS 20/0.5 um, as ana_tgate) onto OUT, with a "
             "decoder of SEL1:SEL0 (IN0 .. IN3 = code 0 .. 3) gated by EN. EN = 0 opens every switch. Signals 0 .. "
             "1.8 V, no bias. Bidirectional (OUT may also be the input of a demux).\n"
             "Break-before-make: a channel's switch closes only after every other channel's nMOS gate is low "
             "(en_i = dec_i AND NOR(en_j, j != i)), so two inputs are never shorted through OUT when SEL changes "
             "(s6..s9: break interval > 0 in both directions; s5: charge into the channel being left; the earlier decoder shorted "
             "adjacent inputs for 40..190 ps, up to 1.7 mA / 0.3 pC). OUT floats for the break interval (~0.1 ns).")
    items = [
        spec("s1", "On-resistance of the selected channel (IN2) at most 1 kOhm over 0 .. 1.8 V (1.1 kOhm at -40 C)", "ronmax",
             tb, max=1000, temps=TRON, analysis=DCR, meas=".meas dc ronmax MAX par('(v(IN2)-v(OUT))/10u')"),
        spec("s2", "Leakage into OUT from the three off channels at 1.8 V (IN0 selected, OUT at 0 V) at most 150 nA (8 uA at "
             "125 C; corners incl. sf / fs)", "abs(ileak)", tboff, max=150e-9, temps=TLK, corners=C5, analysis=DCL,
             meas=".meas dc ileak FIND i(Vout) AT=0"),
        spec("s3", "SEL change to OUT settled (0 -> 1.8 V step between channels, 1 pF on OUT) within 10 ns",
             "tsel", tbsw, max=10e-9, analysis={"type": "tran", "step": "10p", "stop": "40n"},
             meas=".meas tran tsel TRIG v(SEL0) VAL=0.9 RISE=1 TARG v(OUT) VAL=1.71 RISE=1", missing="fail"),
    ]
    items.append(spec("s4", "Leakage into OUT with EN = 0 (IN1..IN3 at 1.8 V, IN0 and OUT at 0 V) at most 150 nA (8 uA at "
                      "125 C; corners incl. sf / fs)", "abs(ileak)", tboff, max=150e-9, temps=TLK, corners=C5, analysis=DCL,
                      meas=".meas dc ileak FIND i(Vout) AT=0", conditions={f"{tboff}/Ven.value": ["0"]}))
    tbm = {"type": "tran", "step": "5p", "stop": "50n"}
    items += [
        spec("s5", "Break-before-make, SEL 0 -> 1 (IN0 = 0 V, IN1 = 1.8 V hard sources, 1 pF on OUT): charge into "
             "IN0 (the channel being left) within +-QBBM", "q01", tbbm, min=-QBBM, max=QBBM, analysis=tbm,
             meas=".meas tran q01 INTEG i(Vi0) FROM=9.9n TO=14n"),
    ]
    # break interval: the new channel's gate starts to turn on (en 0.3 V rising / enb 1.5 V falling) only after
    # the old one's has turned off (en below 0.3 V / enb above 1.5 V); both SEL directions
    for sid, what, old, new, k_old, k_new in (("s6", "SEL 0 -> 1, nMOS", "en0", "en1", "FALL=1", "RISE=1"),
                                               ("s7", "SEL 0 -> 1, pMOS", "enb0", "enb1", "RISE=1", "FALL=1"),
                                               ("s8", "SEL 1 -> 0, nMOS", "en1", "en0", "FALL=1", "RISE=1"),
                                               ("s9", "SEL 1 -> 0, pMOS", "enb1", "enb0", "RISE=1", "FALL=1")):
        lv = 0.3 if old.startswith("en") and not old.startswith("enb") else 1.5
        items.append(spec(sid, f"Break-before-make interval ({what} gates): new channel starts to turn on at least "
                          f"10 ps after the old one is off (en < 0.3 V / enb > 1.5 V)", f"tn{sid}-to{sid}", tbbm,
                          min=10e-12, analysis=tbm, missing="fail",
                          meas=[f".meas tran to{sid} WHEN v(x1.{old})={lv} {k_old}",
                                f".meas tran tn{sid} WHEN v(x1.{new})={lv} {k_new}"]))
    finish(s, P, notes, items)
    base = {"VDD": "VDD", "IN0": "IN0", "IN1": "IN1", "IN2": "IN2", "IN3": "IN3", "OUT": "OUT", "VSS": "0"}
    t = Tb(tb)
    t.vsrc("Vdd", "VDD", "0", "1.8")
    t.isrc("Ir", "0", "IN2", "10u")
    t.vsrc("Vb", "OUT", "0", "0.9")
    for i in (0, 1, 3):
        t.vsrc(f"Vi{i}", f"IN{i}", "0", "0")
    t.dut("ana_amux4", "x1", {**base, "SEL0": "0", "SEL1": "VDD", "EN": "VDD"})
    t.code("s1", ".dc Vb 0 1.8 0.01\n.save all")
    t.write()
    t = Tb(tboff)
    t.vsrc("Vdd", "VDD", "0", "1.8")
    t.vsrc("Ven", "EN", "0", "1.8")
    t.vsrc("Vi0", "IN0", "0", "0")
    for i in (1, 2, 3):
        t.vsrc(f"Vi{i}", f"IN{i}", "0", "1.8")
    t.vsrc("Vout", "OUT", "0", "0")
    t.dut("ana_amux4", "x1", {**base, "SEL0": "0", "SEL1": "0", "EN": "EN"})
    t.code("s1", ".dc Vout 0 0.01 0.01\n.save all")
    t.write()
    t = Tb(tbsw)
    t.vsrc("Vdd", "VDD", "0", "1.8")
    t.vsrc("Vi0", "IN0", "0", "0")
    t.vsrc("Vi1", "IN1", "0", "1.8")
    t.vsrc("Vi2", "IN2", "0", "0")
    t.vsrc("Vi3", "IN3", "0", "0")
    t.vsrc("Vs0", "SEL0", "0", "PULSE(0 1.8 10n 100p 100p 15n 40n)")
    t.cap("CL", "OUT", "0", "1p")
    t.dut("ana_amux4", "x1", {**base, "SEL0": "SEL0", "SEL1": "0", "EN": "VDD"})
    t.code("s1", ".tran 10p 40n\n.save all")
    t.write()
    t = Tb(tbbm)                  # break-before-make: two hard sources on adjacent codes, SEL0 toggles
    t.vsrc("Vdd", "VDD", "0", "1.8")
    t.vsrc("Vi0", "IN0", "0", "0")
    t.vsrc("Vi1", "IN1", "0", "1.8")
    t.vsrc("Vi2", "IN2", "0", "0.9")
    t.vsrc("Vi3", "IN3", "0", "0.9")
    t.vsrc("Vs0", "SEL0", "0", "PULSE(0 1.8 10n 100p 100p 20n 40n)")
    t.cap("CL", "OUT", "0", "1p")
    t.dut("ana_amux4", "x1", {**base, "SEL0": "SEL0", "SEL1": "0", "EN": "VDD"})
    t.code("s1", ".tran 5p 50n\n.save all")
    t.write()


# --------------------------------------------------------------------------------------------- level shifters
LS = dict(wn=10, wp=2, lp=0.5)


def hv_n(s, name, d, g, src, W, L=0.5):
    s.nfet(name, d=d, g=g, s=src, b="VSS", W=W, L=L, model="nfet_g5v0d10v5")


def hv_p(s, name, d, g, src, W, L=0.5, b="VDDH"):
    s.pfet(name, d=d, g=g, s=src, b=b, W=W, L=L, model="pfet_g5v0d10v5")


def ls_tb(name, dut, pins, vin_hi, cl="20f"):
    t = Tb(name)
    t.vsrc("Vdd", "VDD", "0", "1.8")
    t.vsrc("Vddh", "VDDH", "0", "3.3")
    t.vsrc("Vin", "IN", "0", f"PULSE(0 {vin_hi} 5n 100p 100p 10n 20n)")
    t.cap("CL", "OUT", "0", cl)
    t.dut(dut, "x1", pins)
    t.code("s1", ".tran 10p 40n\n.save all")
    t.write()


TIH = {-40: {}, 27: {}, 125: {"max": 30e-9}}


def ls_sup_tb(name, dut, pins, vin_ref, vout_ref):
    """Supply / swing testbench: IN = 0 .. v(vin_ref) with 100 ps edges (follows a supply condition), ONRM = OUT
    normalised to v(vout_ref) for the 50 % delays. Supplies Vdd (VDD), Vddh (VDDH 3.3 V) and Vinh (VINH 3.3 V)."""
    t = Tb(name)
    t.vsrc("Vdd", "VDD", "0", "1.8")
    if "VDDH" in pins.values() or vin_ref == "VDDH" or vout_ref == "VDDH":
        t.vsrc("Vddh", "VDDH", "0", "3.3")
    if vin_ref == "VINH":
        t.vsrc("Vinh", "VINH", "0", "3.3")
    t.vsrc("Vp", "P01", "0", "PULSE(0 1 5n 100p 100p 10n 20n)")
    t.bsrc("Bin", "IN", "0", f"v(P01)*v({vin_ref})")
    t.cap("CL", "OUT", "0", "20f")
    t.bsrc("Bon", "ONRM", "0", f"v(OUT)/v({vout_ref})")
    t.dut(dut, "x1", pins)
    t.code("s1", ".tran 10p 40n\n.save all")
    t.write()


@cell
def gen_ana_level_up():
    P = {"VDD": ("iopin", "supply", "N"), "VDDH": ("iopin", "supply", "N"), "IN": ("ipin", "signal_in", "W"),
         "OUT": ("opin", "signal_out", "E"), "VSS": ("iopin", "ground", "S")}
    s = make("ana_level_up", P)
    inv(s, "XI1", "IN", "inb", wn=2, wp=4)               # 1.8 V domain
    inv(s, "XI2", "inb", "inbuf", wn=2, wp=4)
    hv_n(s, "MN1", "q", "inbuf", "VSS", LS["wn"])        # IN = 1 pulls q low
    hv_n(s, "MN2", "qb", "inb", "VSS", LS["wn"])
    hv_p(s, "MP1", "q", "qb", "VDDH", LS["wp"], LS["lp"])
    hv_p(s, "MP2", "qb", "q", "VDDH", LS["wp"], LS["lp"])
    # output inverter (3.3 V): OUT follows IN
    hv_n(s, "MN3", "OUT", "q", "VSS", 3)
    hv_p(s, "MP3", "OUT", "q", "VDDH", 3)
    tb, tbs = "tb_ana_level_up", "tb_ana_level_up_sup"
    notes = ("Level shifter 1.8 V logic -> 3.3 V logic: 1.8 V input buffer (core devices), cross-coupled "
             "g5v0d10v5 pMOS latch with g5v0d10v5 nMOS pull-downs driven by IN / INB, 3.3 V output inverter "
             "(g5v0d10v5). OUT (0 / VDDH) follows IN (0 / VDD). Supplies: VDD 1.8 V, VDDH 3.3 V (any order once "
             "both are up; no static current). Not a power-up-safe shifter: with VDD off the output is undefined.\n"
             "Operating range (specified, s5..s7): VDD 1.6 .. 1.8 V, VDDH 3.0 .. 3.63 V. Static VDDH current is "
             "thick-oxide leakage: < 6 nA typically, up to ~11 nA at sf 125 C / 3.63 V (limit 30 nA at 125 C). With "
             "100 ps input edges the core nodes see a Miller kick to ~1.94 V (s7: <= 1.95 V).")
    tran = {"type": "tran", "step": "10p", "stop": "40n"}
    items = [
        spec("s1", "Delay IN rise (0.9 V) to OUT rise (1.65 V), 20 fF load, at most 1 ns", "tr", tb, max=1e-9,
             analysis=tran, missing="fail",
             meas=".meas tran tr TRIG v(IN) VAL=0.9 RISE=1 TARG v(OUT) VAL=1.65 RISE=1"),
        spec("s2", "Delay IN fall to OUT fall, 20 fF load, at most 1 ns", "tf", tb, max=1e-9, analysis=tran,
             missing="fail", meas=".meas tran tf TRIG v(IN) VAL=0.9 FALL=1 TARG v(OUT) VAL=1.65 FALL=1"),
        spec("s3", "Output high level at least 3.25 V", "voh", tb, min=3.25, analysis=tran,
             meas=".meas tran voh FIND v(OUT) AT=14n"),
        spec("s4", "Static current from VDDH (IN high, settled) at most 10 nA (30 nA at 125 C)", "-ih", tb, max=10e-9,
             analysis=tran, meas=".meas tran ih AVG i(Vddh) FROM=12n TO=14n", temps=TIH),
        spec("s5", "Static current from VDDH at VDDH 3.63 V, IN high or low, every corner incl. sf / fs: at most "
             "10 nA (30 nA at 125 C)", "max(-ih, -il)", tbs, max=10e-9, analysis=tran, corners=C5, temps=TIH,
             conditions={f"{tbs}/Vddh.value": ["3.63"]},
             meas=[".meas tran ih AVG i(Vddh) FROM=31n TO=34n", ".meas tran il AVG i(Vddh) FROM=21n TO=24n"]),
        spec("s6", "Delays (IN 50 % to OUT 50 % of VDDH) at most 1 ns at VDD 1.6 / 1.8 V and VDDH 3.0 / 3.63 V",
             "max(tr, tf)", tbs, max=1e-9, analysis=tran, missing="fail",
             conditions={f"{tbs}/Vdd.value": ["1.6", "1.8"], f"{tbs}/Vddh.value": ["3.0", "3.63"]},
             meas=[".meas tran tr TRIG v(P01) VAL=0.5 RISE=2 TARG v(ONRM) VAL=0.5 RISE=2",
                   ".meas tran tf TRIG v(P01) VAL=0.5 FALL=2 TARG v(ONRM) VAL=0.5 FALL=2"]),
        spec("s7", "Core-device nodes (IN, inb, inbuf) stay within -0.15 .. 1.95 V with 100 ps input edges and VDDH "
             "3.63 V (Miller kick from the thick-oxide pull-downs)", "max(mx_inb, mx_inbuf, 1.8-mn_inb, 1.8-mn_inbuf)",
             tbs, max=1.95, analysis=tran, conditions={f"{tbs}/Vddh.value": ["3.63"]},
             meas=[".meas tran mx_inb MAX v(x1.inb)", ".meas tran mx_inbuf MAX v(x1.inbuf)",
                   ".meas tran mn_inb MIN v(x1.inb)", ".meas tran mn_inbuf MIN v(x1.inbuf)"]),
    ]
    finish(s, P, notes, items)
    ls_tb(tb, "ana_level_up", {"VDD": "VDD", "VDDH": "VDDH", "IN": "IN", "OUT": "OUT", "VSS": "0"}, 1.8)
    ls_sup_tb(tbs, "ana_level_up", {"VDD": "VDD", "VDDH": "VDDH", "IN": "IN", "OUT": "OUT", "VSS": "0"}, "VDD", "VDDH")


@cell
def gen_ana_level_down():
    P = {"VDD": ("iopin", "supply", "N"), "IN": ("ipin", "signal_in", "W"), "OUT": ("opin", "signal_out", "E"),
         "VSS": ("iopin", "ground", "S")}
    s = make("ana_level_down", P)
    # thick-oxide input inverter in the 1.8 V domain (its gates tolerate 3.3 V), then a second thick-oxide inverter:
    # the input edge couples through MN1 / MP1's Cgd onto inb (overshoot to ~2.2 V with 100 ps 3.6 V edges), so inb
    # drives only thick-oxide gates; OUT (to the core logic) stays within the rails
    hv_n(s, "MN1", "inb", "IN", "VSS", 2)
    hv_p(s, "MP1", "inb", "IN", "VDD", 2, b="VDD")
    hv_n(s, "MN2", "OUT", "inb", "VSS", 1.5)
    hv_p(s, "MP2", "OUT", "inb", "VDD", 3, b="VDD")
    tb, tbs = "tb_ana_level_down", "tb_ana_level_down_sup"
    notes = ("Level shifter 3.3 V (or 1.8 V) logic -> 1.8 V logic: an input inverter of g5v0d10v5 devices "
             "supplied from VDD (their gate oxide tolerates a 3.3 V input) followed by a core inverter. OUT (0 / VDD) "
             "follows IN. Input threshold ~0.8 V, so 1.8 V inputs work too. Supply VDD 1.8 V only; no static current "
             "for a full-swing 3.3 V input above VDD (the pMOS is off).\n"
             "Both inverters are g5v0d10v5 (supplied from VDD): the fast 3.3 V input edge couples through the input "
             "devices' Cgd onto the internal node inb (overshoot to ~2.2 V / undershoot to -0.4 V with 100 ps edges), "
             "so inb drives only thick-oxide gates. (The earlier version had a core inverter there, whose gates saw "
             "> 1.95 V for input edges faster than ~1 ns.) OUT stays within -0.15 .. 1.95 V (s5). Operating range "
             "(specified, s4): VDD 1.6 .. 1.8 V, input high 1.6 .. 3.63 V.")
    tran = {"type": "tran", "step": "10p", "stop": "40n"}
    items = [
        spec("s1", "Delay IN rise (1.65 V) to OUT rise (0.9 V), 20 fF load, at most 1 ns", "tr", tb, max=1e-9,
             analysis=tran, missing="fail",
             meas=".meas tran tr TRIG v(IN) VAL=1.65 RISE=1 TARG v(OUT) VAL=0.9 RISE=1"),
        spec("s2", "Delay IN fall to OUT fall at most 1 ns", "tf", tb, max=1e-9, analysis=tran, missing="fail",
             meas=".meas tran tf TRIG v(IN) VAL=1.65 FALL=1 TARG v(OUT) VAL=0.9 FALL=1"),
        spec("s3", "Static VDD current with IN = 3.3 V at most 10 nA", "-idd", tb, max=10e-9, analysis=tran,
             meas=".meas tran idd AVG i(Vdd) FROM=12n TO=14n"),
        spec("s4", "Delays (IN 50 % to OUT 50 % of VDD) at most 1 ns at VDD 1.6 / 1.8 V, input high 1.6 / 3.63 V",
             "max(tr, tf)", tbs, max=1e-9, analysis=tran, missing="fail",
             conditions={f"{tbs}/Vdd.value": ["1.6", "1.8"], f"{tbs}/Vinh.value": ["1.6", "3.63"]},
             meas=[".meas tran tr TRIG v(P01) VAL=0.5 RISE=2 TARG v(ONRM) VAL=0.5 RISE=2",
                   ".meas tran tf TRIG v(P01) VAL=0.5 FALL=2 TARG v(ONRM) VAL=0.5 FALL=2"]),
        spec("s5", "OUT (to core logic) stays within -0.15 .. 1.95 V with 100 ps 0 .. 3.63 V input edges",
             "max(mx_out, 1.8-mn_out)", tbs, max=1.95, analysis=tran, conditions={f"{tbs}/Vinh.value": ["3.63"]},
             meas=[".meas tran mx_out MAX v(OUT)", ".meas tran mn_out MIN v(OUT)"]),
        spec("s6", "Static VDD current, IN high (3.63 V) or low, every corner incl. sf / fs: at most 10 nA (30 nA at "
             "125 C)", "max(-ih, -il)", tbs, max=10e-9, analysis=tran, corners=C5, temps=TIH,
             conditions={f"{tbs}/Vinh.value": ["3.63"]},
             meas=[".meas tran ih AVG i(Vdd) FROM=31n TO=34n", ".meas tran il AVG i(Vdd) FROM=21n TO=24n"]),
    ]
    finish(s, P, notes, items)
    ls_tb(tb, "ana_level_down", {"VDD": "VDD", "IN": "IN", "OUT": "OUT", "VSS": "0"}, 3.3)
    ls_sup_tb(tbs, "ana_level_down", {"VDD": "VDD", "IN": "IN", "OUT": "OUT", "VSS": "0"}, "VINH", "VDD")


# --------------------------------------------------------------------------------------------- Schmitt trigger
ST = dict(wn=1, wp=2, wfn=1, wfp=1.5)


@cell
def gen_ana_schmitt():
    P = {"VDD": ("iopin", "supply", "N"), "IN": ("ipin", "signal_in", "W"), "OUT": ("opin", "signal_out", "E"),
         "VSS": ("iopin", "ground", "S")}
    s = make("ana_schmitt", P)
    s.nfet("MN1", d="nm", g="IN", s="VSS", W=ST["wn"], L=0.15)
    s.nfet("MN2", d="y", g="IN", s="nm", W=ST["wn"], L=0.15)
    s.nfet("MN3", d="VDD", g="y", s="nm", W=ST["wfn"], L=0.15)      # feedback: raises VT+
    s.pfet("MP1", d="pm", g="IN", s="VDD", W=ST["wp"], L=0.15)
    s.pfet("MP2", d="y", g="IN", s="pm", W=ST["wp"], L=0.15)
    s.pfet("MP3", d="VSS", g="y", s="pm", W=ST["wfp"], L=0.15)      # feedback: lowers VT-
    inv(s, "XI1", "y", "OUT", wn=0.84, wp=2)
    tb = "tb_ana_schmitt"
    notes = ("CMOS Schmitt-trigger input buffer (6-transistor Schmitt + output inverter, non-inverting: OUT follows "
             "IN). Thresholds VT+ ~1.1 V and VT- ~0.65 V at 1.8 V; no static current except while switching.")
    tri = {"type": "tran", "step": "1n", "stop": "2u"}
    m_r = ".meas tran vtp FIND v(IN) WHEN v(OUT)=0.9 RISE=1"
    m_f = ".meas tran vtm FIND v(IN) WHEN v(OUT)=0.9 FALL=1"
    items = [
        spec("s1", "Rising threshold VT+ between 0.95 and 1.35 V", "vtp", tb, min=0.95, max=1.35, analysis=tri,
             meas=m_r, missing="fail"),
        spec("s2", "Falling threshold VT- between 0.45 and 0.85 V", "vtm", tb, min=0.45, max=0.85, analysis=tri,
             meas=m_f, missing="fail"),
        spec("s3", "Hysteresis VT+ - VT- at least 0.25 V", "vtp-vtm", tb, min=0.25, analysis=tri, meas=[m_r, m_f],
             missing="fail"),
    ]
    finish(s, P, notes, items)
    t = Tb(tb)
    t.vsrc("Vdd", "VDD", "0", "1.8")
    t.vsrc("Vin", "IN", "0", "PWL(0 0 1u 1.8 2u 0)")
    t.cap("CL", "OUT", "0", "20f")
    t.dut("ana_schmitt", "x1", {"VDD": "VDD", "IN": "IN", "OUT": "OUT", "VSS": "0"})
    t.code("s1", ".tran 1n 2u\n.save all")
    t.write()
