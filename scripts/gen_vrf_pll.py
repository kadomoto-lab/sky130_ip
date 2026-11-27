"""vrf-pll: independent verification testbenches for ana_vco_cs, ana_pfd, ana_cp, and the closed-loop PLL example.

    cd ~/oca-gui-ref/upstream/undine-eda && PATH=$HOME/.pixi/bin:$PATH UNDINE_PROJECT=sky130_ip \
      pixi run python ~/undine-projects/sky130_ip/scripts/gen_vrf_pll.py [tb ...]      # default: all

Writes only tb_ana_vrf_* testbenches and tb_ana_pll_sys (no cell, symbol or intent is touched).

tb_ana_pll_sys: integer-N PLL, 10 MHz reference -> 160 MHz (N = 16)
    ana_pfd -> ana_cp (20 uA, 10 uA ideal IBIAS) -> passive 3rd-order loop filter -> ana_vco_cs
    divider: ideal XSPICE divide-by-16 (adc_bridge -> 4 ripple d_tff -> dac_bridge, in the code block), reset
             released at 150 ns. Replace it by a real divider (e.g. a dig_* counter) in a design.
    loop filter (see LF below): C2 from vcp to ground, R1 + C1 in series from vcp to ground,
    R3 from vcp to VCTRL, C3 from VCTRL to ground.
    Measured (vrf-pll, 2026-11-23; VDD ramp 10..110 ns, first REF edge 205 ns, VCTRL starts at 0 V):
      corner/temp   VCTRL   lock (VCTRL within 5 mV / 2 mV)  static phase error (FB lags)  VCTRL ripple p-p
      tt 27         0.966   4.7 / 5.3 us                     46 ps                         0.11 mV
      ss 27         1.091   4.5 / 5.0 us                     93 ps                         0.23 mV
      ff 27         0.876   4.5 / 5.1 us                     25 ps                         0.11 mV
      ss -40        1.155   6.5 / 6.8 us                    104 ps                         0.26 mV
      ss 125        1.088   4.6 / 5.2 us                     68 ps                         0.21 mV
      ff -40        0.831   4.5 / 5.1 us                     30 ps                         0.04 mV
      ff 125        0.939   4.6 / 5.2 us                      6 ps                         0.29 mV
    Frequency acquisition (0 -> ~1 V, CP slewing 42.5 pF) takes ~2.3 us, then the R1-C1 zero (0.8 us) tail.
    Simulates in ~2 min (12 us) with the ideal divider.
"""
from __future__ import annotations

import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from gen_ana_sig_lib import Tb  # noqa: E402

TBS = {}


def tb(fn):
    TBS[fn.__name__.removeprefix("gen_")] = fn
    return fn


def vco(t, name, vdd, vc, out, cl="20f"):
    t.cap(f"CL{name}", out, "0", cl)
    t.dut("ana_vco_cs", f"x{name}", {"VDD": vdd, "VCTRL": vc, "OUT": out, "VSS": "0"})


# ------------------------------------------------------------------------------------------------- VCO
VCTRLS = ["0", "0.3", "0.6", "0.8", "0.9", "1.0", "1.1", "1.2", "1.4", "1.6", "1.8"]


@tb
def gen_tb_ana_vrf_vco_tune():
    """Tuning curve (with a kick: .ic on r0) and VDD sensitivity at VCTRL = 1.0 V (VDD 1.7 / 1.8 / 1.9 V)."""
    t = Tb("tb_ana_vrf_vco_tune")
    t.vsrc("Vdd", "VDD", "0", "1.8")
    ics = []
    for i, vc in enumerate(VCTRLS):
        t.vsrc(f"Vc{i}", f"VC{i}", "0", vc)
        vco(t, str(i), "VDD", f"VC{i}", f"O{i}")
        ics.append(f"v(x{i}.r0)=0")
    t.vsrc("Vcs", "VCS", "0", "1.0")
    for name, v in (("lo", "1.7"), ("hi", "1.9")):
        t.vsrc(f"Vdd{name}", f"VDD{name}", "0", v)
        vco(t, name, f"VDD{name}", "VCS", f"O{name}")
        ics.append(f"v(x{name}.r0)=0")
    t.code("s1", ".tran 10p 800n\n.ic " + " ".join(ics))
    t.write()


@tb
def gen_tb_ana_vrf_vco_start():
    """Start-up without any .ic kick: slow (1 us) and fast (1 ns) VDD ramps, VCTRL = 0, 0.9 V and VCTRL = VDD."""
    t = Tb("tb_ana_vrf_vco_start")
    t.vsrc("Vdds", "VDDS", "0", "PWL(0 0 10n 0 1010n 1.8)")
    t.vsrc("Vddf", "VDDF", "0", "PWL(0 0 10n 0 11n 1.8)")
    t.vsrc("Vc", "VC09", "0", "0.9")
    for sup, tag in (("VDDS", "s"), ("VDDF", "f")):
        vco(t, f"{tag}0", sup, "0", f"O{tag}0")          # VCTRL = 0
        vco(t, f"{tag}m", sup, "VC09", f"O{tag}m")       # VCTRL = 0.9 V
        vco(t, f"{tag}v", sup, sup, f"O{tag}v")          # VCTRL = VDD
    t.code("s1", ".tran 20p 2u")
    t.write()


# ------------------------------------------------------------------------------------------------- PFD
def pulse(td, per, w=None, tr="50p"):
    w = w if w is not None else per / 2
    return f"PULSE(0 1.8 {td:g} {tr} {tr} {w:g} {per:g})"


@tb
def gen_tb_ana_vrf_pfd():
    """PFD: simultaneous edges (one source on REF and FB), frequency detection (REF faster / slower), missing
    edges (FB or REF stuck low), and the phase characteristic near +-2 pi (FB lagging by 9.0 / 9.5 / 9.8 ns of 10)."""
    t = Tb("tb_ana_vrf_pfd")
    t.vsrc("Vdd", "VDD", "0", "1.8")
    t.vsrc("Vr100", "R100", "0", pulse(5e-9, 10e-9))
    t.vsrc("Vr80", "R80", "0", pulse(5e-9, 12.5e-9))
    cases = {  # name: (REF, FB)
        "sim": ("R100", "R100"),      # simultaneous edges
        "fup": ("R100", "R80"),       # REF faster: UP must dominate
        "fdn": ("R80", "R100"),       # FB faster: DN must dominate
        "nfb": ("R100", "0"),         # FB missing: UP stays high
        "nrf": ("0", "R100"),         # REF missing: DN stays high
    }
    for d in ("1", "5", "9", "95", "98"):     # FB delayed by d (ns, 95 = 9.5) after REF
        dd = float(d) / (10 if len(d) == 2 else 1) * 1e-9
        t.vsrc(f"Vf{d}", f"F{d}", "0", pulse(5e-9 + dd, 10e-9))
        cases[f"d{d}"] = ("R100", f"F{d}")
    for n, (r, f) in cases.items():
        t.cap(f"CU{n}", f"U{n}", "0", "20f")
        t.cap(f"CD{n}", f"D{n}", "0", "20f")
        t.dut("ana_pfd", f"x{n}", {"VDD": "VDD", "REF": r, "FB": f, "UP": f"U{n}", "DN": f"D{n}", "VSS": "0"})
    t.code("s1", ".tran 5p 300n")
    t.write()


# ------------------------------------------------------------------------------------------------- CP
@tb
def gen_tb_ana_vrf_cp_dc():
    """CP DC: OUT swept 0..1.8 V with UP only, DN only, both on (net = mismatch) and both off (leakage)."""
    t = Tb("tb_ana_vrf_cp_dc")
    t.vsrc("Vdd", "VDD", "0", "1.8")
    t.vsrc("Vout", "OUTV", "0", "0.9")
    for n, (up, dn) in {"u": ("VDD", "0"), "d": ("0", "VDD"), "b": ("VDD", "VDD"), "o": ("0", "0")}.items():
        t.isrc(f"Ib{n}", "VDD", f"IB{n}", "10u")
        t.vsrc(f"Vo{n}", f"O{n}", "OUTV", "0")
        t.dut("ana_cp", f"x{n}", {"VDD": "VDD", "UP": up, "DN": dn, "IBIAS": f"IB{n}", "OUT": f"O{n}", "VSS": "0"})
    t.code("s1", ".dc Vout 0 1.8 0.01")
    t.write()


CP_V0 = ["0.2", "0.5", "0.9", "1.3", "1.6"]


@tb
def gen_tb_ana_vrf_cp_tran():
    """CP into 10 pF from 5 start voltages: idle drift 100..300 ns, a 2 ns UP pulse at 300 ns (expect +4 mV), a 2 ns
    DN pulse at 400 ns (expect -4 mV), then 10 simultaneous 0.5 ns UP + DN pulses every 100 ns from 500 ns (locked
    state: net charge per cycle = 10 pF x dV / 10)."""
    t = Tb("tb_ana_vrf_cp_tran")
    t.vsrc("Vdd", "VDD", "0", "1.8")
    e = 50e-12

    def pwl(edges):
        pts = ["0 0"]
        for a, w in edges:
            pts += [f"{a:g} 0", f"{a + e:g} 1.8", f"{a + e + w:g} 1.8", f"{a + 2 * e + w:g} 0"]
        return "PWL(" + " ".join(pts) + ")"
    lock = [(500e-9 + k * 100e-9, 0.5e-9) for k in range(10)]
    t.vsrc("Vup", "UP", "0", pwl([(300e-9, 2e-9)] + lock))
    t.vsrc("Vdn", "DN", "0", pwl([(400e-9, 2e-9)] + lock))
    ics = []
    for i, v0 in enumerate(CP_V0):
        t.isrc(f"Ib{i}", "VDD", f"IB{i}", "10u")
        t.cap(f"C{i}", f"O{i}", "0", "10p")
        t.dut("ana_cp", f"x{i}", {"VDD": "VDD", "UP": "UP", "DN": "DN", "IBIAS": f"IB{i}", "OUT": f"O{i}", "VSS": "0"})
        ics.append(f"v(O{i})={v0}")
    t.code("s1", ".tran 20p 1.5u\n.ic " + " ".join(ics))
    t.write()


# ------------------------------------------------------------------------------------------------- PLL
# Loop filter for Icp = 20 uA, N = 16, Kvco at 160 MHz (measured, tb_ana_vrf_vco_tune): 303 MHz/V tt, 246 ss, 328 ff.
#   Start: K = Icp * Kvco / N = 380 A/(V s), 2nd order with C1/C2 + 1 = tan^2(75 deg) for PM 60 at fc = 1 MHz, then
#   adjusted numerically for the 3rd pole and C2 (open-loop gain of the full impedance):
#   C2 = 2 pF, R1 = 20 kOhm + C1 = 40 pF (zero 199 kHz), R3 = 10 kOhm + C3 = 0.5 pF (pole 31.8 MHz, ~3 x fref):
#   fc / PM = 0.91 MHz / 61 deg (ss), 1.09 MHz / 60 deg (tt), 1.17 MHz / 59 deg (ff); closed-loop -3 dB 1.4..1.9 MHz,
#   peaking 1.3 dB. On chip: C1 + C2 + C3 = 42.5 pF ~ 21000 um^2 of MIM (cap_mim_m3_1, 2 fF/um^2).
LF = dict(C1="40p", C2="2p", R1="20k", R3="10k", C3="0.5p")


# ideal divide-by-16 (XSPICE digital): OUT and RSTB -> digital, 4 toggle flops each clocked by the previous Q_N,
# the last Q back to the analog net FB (0 / 1.8 V, 100 ps edges)
DIV = """* ideal /16 divider (XSPICE): OUT -> dclk, 4 ripple toggle flops, dq3 -> FB
aadc [OUT RSTB] [dclk drstb] adcb
ainv drstb drst dinv
apu dhi dpu
atf0 dhi dclk NULL drst dq0 dqb0 dtff
atf1 dhi dqb0 NULL drst dq1 dqb1 dtff
atf2 dhi dqb1 NULL drst dq2 dqb2 dtff
atf3 dhi dqb2 NULL drst dq3 dqb3 dtff
adac [dq3] [FB] dacb
.model adcb adc_bridge(in_low=0.8 in_high=1.0)
.model dinv d_inverter(rise_delay=10p fall_delay=10p)
.model dpu d_pullup
.model dtff d_tff(clk_delay=50p set_delay=50p reset_delay=50p rise_delay=10p fall_delay=10p)
.model dacb dac_bridge(out_low=0 out_high=1.8 t_rise=100p t_fall=100p)
"""


@tb
def gen_tb_ana_pll_sys():
    t = Tb("tb_ana_pll_sys")
    t.vsrc("Vdd", "VDD", "0", "PWL(0 0 10n 0 110n 1.8)")      # power-up ramp (also VCO start-up)
    t.vsrc("Vref", "REF", "0", "PULSE(0 1.8 205n 100p 100p 50n 100n)")   # 10 MHz reference
    t.vsrc("Vrst", "RSTB", "0", "PWL(0 0 150n 0 151n 1.8)")   # divider reset released at 150 ns
    t.isrc("Ib", "VDD", "IBIAS", "10u")
    t.dut("ana_pfd", "xpfd", {"VDD": "VDD", "REF": "REF", "FB": "FB", "UP": "UP", "DN": "DN", "VSS": "0"})
    t.dut("ana_cp", "xcp", {"VDD": "VDD", "UP": "UP", "DN": "DN", "IBIAS": "IBIAS", "OUT": "VCP", "VSS": "0"})
    t.cap("C2", "VCP", "0", LF["C2"])
    t.res("R1", "VCP", "VZ", LF["R1"])
    t.cap("C1", "VZ", "0", LF["C1"])
    t.res("R3", "VCP", "VCTRL", LF["R3"])
    t.cap("C3", "VCTRL", "0", LF["C3"])
    t.dut("ana_vco_cs", "xvco", {"VDD": "VDD", "VCTRL": "VCTRL", "OUT": "OUT", "VSS": "0"})
    t.cap("CO", "OUT", "0", "10f")
    t.code("s1", DIV + ".tran 50p 12u\n"
                 "* loop filter: C2 = %(C2)s (VCP-gnd), R1 = %(R1)s + C1 = %(C1)s (VCP-gnd), R3 = %(R3)s + C3 = %(C3)s"
                 " (to VCTRL)\n"
                 "* Icp 20 uA, N 16, Kvco 246..328 MHz/V at 160 MHz: fc 0.9..1.2 MHz, PM 59..61 deg, closed-loop -3 dB"
                 " 1.4..1.9 MHz\n"
                 "* locked window 11..12 us: output frequency (150 VCO periods), VCTRL ripple, static phase error\n"
                 ".meas tran t1 WHEN v(OUT)=0.9 TD=11u RISE=1\n"
                 ".meas tran t2 WHEN v(OUT)=0.9 TD=11u RISE=151\n"
                 ".meas tran fout param='150/(t2-t1)'\n"
                 ".meas tran vcmax MAX v(VCTRL) FROM=11u TO=12u\n"
                 ".meas tran vcmin MIN v(VCTRL) FROM=11u TO=12u\n"
                 ".meas tran vcavg AVG v(VCTRL) FROM=11u TO=12u\n"
                 ".meas tran vcpp param='vcmax-vcmin'\n"
                 "* static phase error: FB rising edge - REF rising edge (positive: FB lags), mean of 5 cycles\n"
                 ".meas tran tr1 WHEN v(REF)=0.9 TD=11.45u RISE=1\n"
                 ".meas tran tr5 WHEN v(REF)=0.9 TD=11.45u RISE=5\n"
                 ".meas tran tf1 WHEN v(FB)=0.9 TD=11.45u RISE=1\n"
                 ".meas tran tf5 WHEN v(FB)=0.9 TD=11.45u RISE=5\n"
                 ".meas tran tpe param='(tf1+tf5-tr1-tr5)/2'\n"
                 "* lock: VCTRL within 5 mV (~1.5 MHz, 1 %%) of its final value from this time on\n"
                 ".meas tran vcfin AVG v(VCTRL) FROM=11u TO=12u\n"
                 ".meas tran wup TRIG v(UP) VAL=0.9 TD=11.5u RISE=1 TARG v(UP) VAL=0.9 TD=11.5u FALL=1\n"
                 ".meas tran wdn TRIG v(DN) VAL=0.9 TD=11.5u RISE=1 TARG v(DN) VAL=0.9 TD=11.5u FALL=1\n"
                 ".meas tran idd AVG i(Vdd) FROM=11u TO=12u\n" % LF)
    t.write()


if __name__ == "__main__":
    names = sys.argv[1:] or list(TBS)
    for n in names:
        TBS[n]()
        print("wrote", n)
