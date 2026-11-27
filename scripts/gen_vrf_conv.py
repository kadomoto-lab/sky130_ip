"""vrf-conv: independent verification testbenches for ana_dac_r2r8 / ana_cdac8 (+ ana_comp_strongarm).

    cd ~/oca-gui-ref/upstream/undine-eda && PATH=$HOME/.pixi/bin:$PATH UNDINE_PROJECT=sky130_ip \
      pixi run python ~/undine-projects/sky130_ip/scripts/gen_vrf_conv.py

Writes (testbenches only; no cell, symbol or intent is touched):
  tb_ana_dac_r2r8_lin     transient code staircase 0..255 (1 us per code, D<k> from PULSE sources): sample v(OUT)
                          at n*1u + 0.9u and compute INL / DNL / monotonicity offline (endpoint fit).
  tb_ana_dac_r2r8_glitch  major-carry step 0x7F -> 0x80 (1 us) -> 0x7F (3 us), 100 ps data edges, CL on OUT.
  tb_ana_sar8_sys         8-bit SAR ADC: ana_cdac8 + ana_comp_strongarm + an ideal SAR controller made of
                          behavioural sources (see SAR below), sine input for a coherent 256-point FFT.
  tb_ana_sar8_sys_icmp    tb_ana_sar8_sys with an ideal comparator (reference: isolates the CDAC)
  tb_ana_sar8_sys_ideal   tb_ana_sar8_sys with an ideal comparator and an ideal CDAC (reference: the controller and
                          the FFT set-up alone; ENOB ~ 8)
  tb_ana_cdac8_vrf_ped    ana_cdac8 hold pedestal TOP - VIN (sample-switch charge injection) for VIN 0.1 .. 1.7 V
  tb_ana_sar8_sys_s6      tb_ana_sar8_sys with 6 sampling clocks (120 ns; conversion 280 ns, fs 3.571 MS/s)
  tb_ana_cdac8_vrf_ron    ana_cdac8 sample-switch on-resistance against VIN (DC, TOP forced 1 mV above VIN)
  tb_ana_sar8_sys_dc      the same ADC converting 14 DC inputs (one per conversion), CODEOUT = the output code.

SAR timing (controller clock 50 MHz, Tclk = 20 ns; one conversion = 10 Tclk = 200 ns, fs = 5 MS/s):
  [0, 40n)       SAMPLE = 1, D = 1000_0000 (top-plate sampling at the midscale code, ana-sig's convention)
  cycle c = 1..8 starts at 40n + (c-1)*20n: bit k = 8 - c is on trial (D<k> = 1), the bits above hold their
                 decisions, the bits below are 0. The comparator (INP = TOP, INN = VREF/2) is strobed at mid-cycle
                 (CLK rises 10 ns into the cycle = the falling edge of the controller clock); its OUTP is copied
                 into the decision node B<k> during a 3 ns window 16 ns into the cycle (an ideal track / hold:
                 a B-source current 10 mS * (OUTP - B<k>) into 1 pF, zero outside the window).
  The code of conversion n is B7..B0 (0 / 1.8 V), valid from (n+1)*200n - 1n to (n+1)*200n + 56n:
  sample it at (n+1)*200n + 20n.
"""
from __future__ import annotations

import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from gen_ana_sig_lib import Tb  # noqa: E402

T_CODE = 1e-6          # R-2R staircase: time per code
TCLK = 20e-9
TCONV = 10 * TCLK
TSAMP = 2 * TCLK
VREF = 1.8


def n(x):
    """Seconds -> an ngspice number in ns."""
    return f"{x * 1e9:.4f}".rstrip("0").rstrip(".") + "n"      # plain decimal (no exponent), 1 fs resolution


def r2r_pins(dmap):
    return {"VDD": "VDD", "VREFP": "VREFP", "VREFN": "0", **dmap, "OUT": "OUT", "VSS": "0"}


def gen_r2r_lin():
    t = Tb("tb_ana_dac_r2r8_lin")
    t.vsrc("Vdd", "VDD", "0", "1.8")
    t.vsrc("Vrp", "VREFP", "0", "1.8")
    for k in range(8):
        w = 2 ** k * T_CODE
        # D<k> = bit k of floor(t / T_CODE): rises at 2^k T, high 2^k T, period 2^(k+1) T
        t.vsrc(f"Vd{k}", f"D{k}", "0", f"PULSE(0 1.8 {w:g} 1n 1n {w - 1e-9:g} {2 * w:g})")
    t.dut("ana_dac_r2r8", "x1", r2r_pins({f"D{k}": f"D{k}" for k in range(8)}))
    t.code("s1", "* sample v(OUT) at n*1u + 0.9u (n = 0..255) and compute INL / DNL offline\n"
                 ".tran 10n 256u\n.save v(OUT) v(D0) v(D7)")
    t.write()


def gen_r2r_glitch():
    t = Tb("tb_ana_dac_r2r8_glitch")
    t.vsrc("Vdd", "VDD", "0", "1.8")
    t.vsrc("Vrp", "VREFP", "0", "1.8")
    t.vsrc("Vhi", "DH", "0", "PWL(0 0 1u 0 1.0001u 1.8 3u 1.8 3.0001u 0)")      # D7: 0x7F -> 0x80 -> 0x7F
    t.vsrc("Vlo", "DL", "0", "PWL(0 1.8 1u 1.8 1.0001u 0 3u 0 3.0001u 1.8)")    # D6..D0
    t.cap("CL", "OUT", "0", "100f")
    t.dut("ana_dac_r2r8", "x1", r2r_pins({f"D{k}": ("DH" if k == 7 else "DL") for k in range(8)}))
    t.code("s1", "\n".join([
        ".tran 0.1n 5u",
        ".save v(OUT) v(DH) v(DL)",
        ".meas tran v7f FIND v(OUT) AT=0.99u",
        ".meas tran v80 FIND v(OUT) AT=2.99u",
        ".meas tran vmaxu MAX v(OUT) FROM=1u TO=1.2u",
        ".meas tran vminu MIN v(OUT) FROM=1u TO=1.2u",
        ".meas tran vmaxd MAX v(OUT) FROM=3u TO=3.2u",
        ".meas tran vmind MIN v(OUT) FROM=3u TO=3.2u",
        # glitch impulse (area of the error against an ideal step): computed offline from sample_waveform
    ]))
    t.write()


def sar_core(t, vin_value, cmp="real", dac="real", nsamp=2):
    """Supplies, the input, the ideal SAR controller, ana_cdac8 and ana_comp_strongarm.

    cmp="ideal" replaces the comparator with a continuous ideal one (OUTP = 1.8 V when TOP > VCMP);
    dac="ideal" replaces the CDAC with an ideal top-plate-sampling DAC (TOP = VH - VREF (D - 128) / 256, VH = VIN
    tracked while SAMPLE = 1). nsamp = sampling time in controller clocks (dig_sar_ctrl SAMPLE_CYCLES). Both are references that check the controller and the FFT set-up themselves."""
    TSAMP, TCONV = nsamp * TCLK, (nsamp + 8) * TCLK      # sampling: nsamp controller clocks
    t.vsrc("Vdd", "VDD", "0", "1.8")
    t.vsrc("Vrp", "VREFP", "0", str(VREF))
    t.vsrc("Vcm", "VCMP", "0", str(VREF / 2))          # comparator INN = (VREFP + VREFN) / 2
    t.vsrc("Vin", "VIN", "0", vin_value)
    eps = 0.1e-9
    # Edges of different sources are offset by a few ps (o_*): exactly coincident PULSE breakpoints of different
    # sources, rounded differently after many periods, made ngspice stop ("Timestep too small") at 61.8 us.
    o_smp, o_tr7 = 3e-12, 5e-12

    def o_tr(k):
        return (13 + 2 * k) * 1e-12

    t.vsrc("Vsmp", "SAMPLE", "0", f"PULSE(1.8 0 {n(TSAMP - eps + o_smp)} 0.1n 0.1n {n(TCONV - TSAMP - 2 * eps)} "
                                  f"{n(TCONV)})")
    t.vsrc("Vclk", "CLK", "0", f"PULSE(0 1.8 {n(TCLK / 2)} 0.1n 0.1n {n(TCLK / 2 - 2 * eps)} {n(TCLK)})")
    for k in range(8):
        c = 8 - k                                    # the cycle that tries bit k
        tc = TSAMP + (c - 1) * TCLK                  # its start
        if k == 7:                                   # D7 = 1 during sampling and cycle 1
            ofs = o_tr7
            t.vsrc("Vtr7", "TR7", "0", f"PULSE(1.8 0 {n(tc + TCLK - eps + ofs)} 0.1n 0.1n "
                                       f"{n(TCONV - tc - TCLK - 2 * eps)} {n(TCONV)})")
        else:
            ofs = o_tr(k)
            t.vsrc(f"Vtr{k}", f"TR{k}", "0", f"PULSE(0 1.8 {n(tc + ofs)} 0.1n 0.1n {n(TCLK - 2 * eps)} {n(TCONV)})")
        if k > 0:                                    # after its cycle: D<k> = decision B<k>
            # AF<k> rises while TR<k> falls (7 ps earlier: D<k> overshoots by < 0.13 V for 0.1 ns when B<k> = 1)
            ta = tc + TCLK - eps + ofs - 7e-12
            t.vsrc(f"Vaf{k}", f"AF{k}", "0", f"PULSE(0 1.8 {n(ta)} 0.1n 0.1n {n(TCONV - (tc + TCLK) - eps)} "
                                             f"{n(TCONV)})")
        t.vsrc(f"Vlat{k}", f"LAT{k}", "0", f"PULSE(0 1.8 {n(tc + 16e-9)} 0.1n 0.1n 2.8n {n(TCONV)})")
        # ideal track / hold of OUTP into B<k> while LAT<k> = 1 (tau = 1p / 10 mS = 0.1 ns)
        t.inst("devices/bsource.sym", f"Bh{k}", {"p": f"B{k}", "m": "0"}, VAR="I",
               FUNC=f"10m*(v(B{k})-v(OUTP))*v(LAT{k})/1.8")
        t.cap(f"Ch{k}", f"B{k}", "0", "1p")
        dk = f"v(TR{k})" + (f"+v(AF{k})*v(B{k})/1.8" if k > 0 else "")
        t.bsrc(f"Bd{k}", f"D{k}", "0", dk)
    t.bsrc("Bcode", "CODEOUT", "0", "+".join(f"{2 ** k}*u(v(B{k})-0.9)" for k in range(8)))
    if dac == "real":
        t.dut("ana_cdac8", "xdac", {"VDD": "VDD", "VREFP": "VREFP", "VIN": "VIN", "SAMPLE": "SAMPLE",
                                    **{f"D{k}": f"D{k}" for k in range(8)}, "TOP": "TOP", "VREFN": "0", "VSS": "0"})
    else:
        t.inst("devices/bsource.sym", "Bvh", {"p": "VH", "m": "0"}, VAR="I",
               FUNC="10m*(v(VH)-v(VIN))*v(SAMPLE)/1.8")
        t.cap("Cvh", "VH", "0", "1p")
        code = "+".join(f"{2 ** k}*v(D{k})" for k in range(8))
        t.bsrc("Btop", "TOP", "0", f"v(VH)-{VREF:g}*(({code})/1.8-128)/256")
    if cmp == "real":
        t.dut("ana_comp_strongarm", "xcmp", {"VDD": "VDD", "CLK": "CLK", "INP": "TOP", "INN": "VCMP",
                                             "OUTP": "OUTP", "OUTN": "OUTN", "VSS": "0"})
    else:
        t.bsrc("Bcmp", "OUTP", "0", "0.9+0.9*tanh(1e5*(v(TOP)-v(VCMP)))")
        t.bsrc("Bcmpn", "OUTN", "0", "1.8-v(OUTP)")
    t.cap("Cop", "OUTP", "0", "10f")
    t.cap("Con", "OUTN", "0", "10f")


# FFT: 256 points at fs = 5 MS/s, fin_bin 13 -> fin = 253.906 kHz; -1 dBFS (0.802 V peak around VREF/2)
# (64 points were too coarse for an 8-bit ADC: the quantisation error of a short coherent record is periodic and
#  piles up in a few bins.)
FFT_POINTS, FFT_BIN = 256, 13
FIN = FFT_BIN / (FFT_POINTS * TCONV)
VAMP = 0.5 * VREF * 10 ** (-1 / 20)
FFT_START = TCONV + 20e-9
FFT_STOP = FFT_START + (FFT_POINTS - 1) * TCONV + 50e-9

# DC inputs: code centres (c + 0.5) LSB, plus near-rail inputs
DC_CODES = [2, 17, 64, 100, 126, 127, 128, 129, 150, 192, 222, 240, 253]
DC_VIN = [(c + 0.5) * VREF / 256 for c in DC_CODES] + [0.9 + 0.3e-3]


def gen_sar_sys(name="tb_ana_sar8_sys", cmp="real", dac="real", nsamp=2):
    t = Tb(name)
    tconv = (nsamp + 8) * TCLK
    fin = FFT_BIN / (FFT_POINTS * tconv)
    start = tconv + 20e-9
    stop = start + (FFT_POINTS - 1) * tconv + 50e-9
    sar_core(t, f"SIN({VREF / 2:g} {VAMP:.5g} {fin:.10g})", cmp=cmp, dac=dac, nsamp=nsamp)
    t.code("s1", "\n".join([
        f"* ideal SAR controller in behavioural sources; codes B7..B0 valid at {n(start)} + k * {n(tconv)}",
        f"* comparator: {cmp}, CDAC: {dac}, sampling {n(nsamp * TCLK)} ({nsamp} clocks of {n(TCLK)})",
        f"* spectrum: bits B0..B7, fs {1 / tconv:.6g}, points {FFT_POINTS}, start {n(start)}, fin_bin {FFT_BIN}",
        f".tran 0.2n {n(stop)}",
        ".save v(VIN) v(TOP) v(OUTP) v(CODEOUT) " + " ".join(f"v(B{k})" for k in range(8)),
    ]))
    t.write()


def gen_sar_dc():
    t = Tb("tb_ana_sar8_sys_dc")
    pwl = []
    for i, v in enumerate(DC_VIN):           # VIN changes at the start of each conversion (during SAMPLE)
        t0 = i * TCONV
        pwl += [f"{n(t0 + (1e-9 if i else 0))} {v:.6g}", f"{n(t0 + TCONV)} {v:.6g}"]
    sar_core(t, "PWL(" + " ".join(pwl) + ")")
    meas = [f".meas tran c{i} FIND v(CODEOUT) AT={n((i + 1) * TCONV + 20e-9)}" for i in range(len(DC_VIN))]
    t.code("s1", "\n".join([
        "* DC inputs (one per conversion): " + ", ".join(f"{v:.5g}" for v in DC_VIN),
        "* ideal codes (floor(VIN / LSB)): " + ", ".join(str(int(v / (VREF / 256))) for v in DC_VIN),
        f".tran 0.2n {n((len(DC_VIN) + 1) * TCONV + 50e-9)}",
        ".save v(VIN) v(TOP) v(OUTP) v(CODEOUT) " + " ".join(f"v(B{k})" for k in range(8)),
        *meas,
    ]))
    t.write()


PED_VIN = [0.1 + 0.1 * i for i in range(17)]     # 0.1 .. 1.7 V


def gen_cdac_ped():
    """ana_cdac8 hold pedestal (sample-switch charge injection + clock feedthrough) against VIN: D = 1000_0000
    throughout, one 100 ns slot per VIN (sample 0..40 ns, hold 40..100 ns); ped<i> = TOP - VIN at 90 ns."""
    t = Tb("tb_ana_cdac8_vrf_ped")
    t.vsrc("Vdd", "VDD", "0", "1.8")
    t.vsrc("Vrp", "VREFP", "0", str(VREF))
    pwl = []
    for i, v in enumerate(PED_VIN):
        t0 = i * 100e-9
        pwl += [f"{n(t0 + (1e-9 if i else 0))} {v:.4g}", f"{n(t0 + 100e-9)} {v:.4g}"]
    t.vsrc("Vin", "VIN", "0", "PWL(" + " ".join(pwl) + ")")
    t.vsrc("Vsmp", "SAMPLE", "0", "PULSE(1.8 0 39.9n 0.1n 0.1n 59.8n 100n)")
    t.vsrc("Vd7", "D7", "0", "1.8")
    t.cap("Ccmp", "TOP", "0", "10f")
    t.dut("ana_cdac8", "xdac", {"VDD": "VDD", "VREFP": "VREFP", "VIN": "VIN", "SAMPLE": "SAMPLE",
                                **{f"D{k}": ("D7" if k == 7 else "0") for k in range(8)}, "TOP": "TOP", "VREFN": "0",
                                "VSS": "0"})
    meas = []
    for i in range(len(PED_VIN)):
        at = n(i * 100e-9 + 90e-9)
        meas += [f".meas tran vt{i} FIND v(TOP) AT={at}", f".meas tran vi{i} FIND v(VIN) AT={at}",
                 f".meas tran ped{i} param='vt{i}-vi{i}'"]
    t.code("s1", "\n".join([
        "* VIN per 100 ns slot: " + ", ".join(f"{v:.4g}" for v in PED_VIN),
        f".tran 20p {n(len(PED_VIN) * 100e-9)}", ".save v(VIN) v(TOP) v(SAMPLE)", *meas]))
    t.write()


RON_VIN = [0.1 * i for i in range(19)]           # 0 .. 1.8 V


def gen_cdac_ron():
    """ana_cdac8 sample switch on-resistance against VIN (SAMPLE = 1): TOP forced 1 mV above VIN, r<i> = 1 mV / I."""
    t = Tb("tb_ana_cdac8_vrf_ron")
    t.vsrc("Vdd", "VDD", "0", "1.8")
    t.vsrc("Vrp", "VREFP", "0", str(VREF))
    t.vsrc("Vin", "VIN", "0", "0.9")
    t.vsrc("Vsmp", "SAMPLE", "0", "1.8")
    t.vsrc("Vd7", "D7", "0", "1.8")
    t.bsrc("Btop", "TOPX", "0", "v(VIN)+1m")
    t.vsrc("Vm", "TOPX", "TOP", "0")
    t.dut("ana_cdac8", "xdac", {"VDD": "VDD", "VREFP": "VREFP", "VIN": "VIN", "SAMPLE": "SAMPLE",
                                **{f"D{k}": ("D7" if k == 7 else "0") for k in range(8)}, "TOP": "TOP", "VREFN": "0",
                                "VSS": "0"})
    meas = [f".meas dc i{i} FIND i(Vm) AT={v:.3g}" for i, v in enumerate(RON_VIN)]
    meas += [f".meas dc r{i} param='1m/i{i}'" for i in range(len(RON_VIN))]
    t.code("s1", "\n".join(["* sample-switch Ron = 1 mV / i(Vm) at VIN = 0 .. 1.8 V (step 0.1 V)",
                            ".dc Vin 0 1.8 0.05", *meas]))
    t.write()


def gen_comp_hys():
    """StrongARM threshold for a rising and a falling slow ramp (+-15 mV around VCM 0.9 V), clocked as in the SAR."""
    t = Tb("tb_ana_comp_strongarm_hys")
    t.vsrc("Vdd", "VDD", "0", "1.8")
    t.vsrc("Vclk", "CLK", "0", f"PULSE(0 1.8 {n(TCLK / 2)} 0.1n 0.1n {n(TCLK / 2 - 0.2e-9)} {n(TCLK)})")
    t.vsrc("Vcm", "INN", "0", "0.9")
    t.vsrc("Vdp", "INP", "INN", "PWL(0 -15m 4u 15m 8u -15m)")
    t.cap("CP", "OUTP", "0", "10f")
    t.cap("CN", "OUTN", "0", "10f")
    t.dut("ana_comp_strongarm", "x1", {"VDD": "VDD", "CLK": "CLK", "INP": "INP", "INN": "INN", "OUTP": "OUTP",
                                       "OUTN": "OUTN", "VSS": "0"})
    t.code("s1", "\n".join([".tran 50p 8u", ".save all",
                            ".meas tran vth_r FIND par('v(INP)-v(INN)') WHEN v(OUTP)=0.9 RISE=1 TD=60n",
                            ".meas tran vth_f FIND par('v(INP)-v(INN)') WHEN v(OUTP)=0.9 FALL=1 TD=4u"]))
    t.write()


if __name__ == "__main__":
    gen_comp_hys()
    gen_r2r_lin()
    gen_r2r_glitch()
    gen_sar_sys()
    gen_sar_sys("tb_ana_sar8_sys_icmp", cmp="ideal")              # reference: ideal comparator, real CDAC
    gen_sar_sys("tb_ana_sar8_sys_ideal", cmp="ideal", dac="ideal")  # reference: ideal comparator and CDAC
    gen_sar_sys("tb_ana_sar8_sys_s6", nsamp=6)                    # 120 ns sampling (6 clocks), fs 3.57 MS/s
    gen_sar_dc()
    gen_cdac_ped()
    gen_cdac_ron()
    print("wrote tb_ana_comp_strongarm_hys, tb_ana_dac_r2r8_lin, tb_ana_dac_r2r8_glitch, tb_ana_sar8_sys "
          "(+ _icmp, _ideal, _s6), tb_ana_sar8_sys_dc, tb_ana_cdac8_vrf_ped, _ron")
