"""Verification testbenches (agent vrf-timing) for ana_ring_osc, ana_relax_osc (+ ana_rosc_cmp), ana_temp_sense,
ana_vref_div. Writes only tb_ana_*_vrf*.sch and a small intent per testbench holding the verification measures (for
check_specs over corners / temperatures / mismatch); the DUT cells and their intents are not touched.

    upy ~/undine-projects/sky130_ip/scripts/gen_vrf_timing.py [tb ...]      # default: all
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
TBS = {}


def tb(fn):
    TBS[fn.__name__.removeprefix("gen_")] = fn
    return fn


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

    def bsrc(self, name, p, m, value):
        self.inst("devices/bsource.sym", name, {"p": p, "m": m}, VAR="V", FUNC=value)

    def dut(self, cell, name, pins):
        self.inst(sym_ref(LIBNAME, cell), name, pins)


def intent(cell, notes, items):
    """items: (id, text, spec dict with measure, min / max, ...)"""
    doc = {"version": 1, "notes": notes, "ports": {}, "supplies": {}, "items": []}
    for sid, text, sp in items:
        sp = dict(sp)
        sp.setdefault("testbench", cell)
        sp.setdefault("missing", "fail")
        doc["items"].append({"id": sid, "kind": "spec", "text": text, "spec": sp,
                             "source": {"by": "agent:vrf-timing"}})

    class NoAlias(yaml.SafeDumper):
        def ignore_aliases(self, data):
            return True
    write_cell_file(LIB, cell, ".intent.yaml", yaml.dump(doc, Dumper=NoAlias, sort_keys=False, width=110))


def pwl(points):
    return "PWL(" + " ".join(f"{t:.6g} {v:g}" for t, v in points) + ")"


def toggles(t0, widths, edge, hi=1.8):
    """EN toggling from t0: widths alternate high / low (s); ends high."""
    pts = [(0, 0), (t0, 0)]
    t, lvl = t0, 0.0
    for w in widths:
        nxt = hi if lvl == 0 else 0.0
        pts += [(t + edge, nxt), (t + edge + w, nxt)]
        t, lvl = t + edge + w, nxt
    if lvl == 0:
        pts.append((t + edge, hi))
    return pwl(pts)


def periods(sig, k0, n, val, td=None):
    tdx = f" TD={td}" if td else ""
    return [f".meas tran p{sig}_{k} TRIG v({sig}) VAL={val} RISE={k}{tdx} TARG v({sig}) VAL={val} RISE={k + 1}{tdx}"
            for k in range(k0, k0 + n)]


# ============================================================================================== ring oscillator
@tb
def gen_tb_ana_ring_osc_vrf_start():
    """a: VDD 0 -> 1.8 V in 200 ns, EN = VDD; b: VDD step in 1 ns, EN = VDD; c: VDD 1.8 V, EN toggled with 0.2..3 ns
    pulses then high, plus EN low glitches of 0.1 ns (300 ns) and 0.5 ns (400 ns). Oscillation checked 450..600 ns."""
    c = "tb_ana_ring_osc_vrf_start"
    t = Tb(c)
    t.vsrc("Vdda", "VDDA", "0", pwl([(0, 0), (10e-9, 0), (210e-9, 1.8)]))
    t.vsrc("Vddb", "VDDB", "0", pwl([(0, 0), (10e-9, 0), (11e-9, 1.8)]))
    t.vsrc("Vddc", "VDDC", "0", "1.8")
    e = 20e-12
    en = toggles(10e-9, [0.2e-9, 0.3e-9, 0.5e-9, 0.5e-9, 1e-9, 1e-9, 1.5e-9, 0.7e-9, 2e-9, 2e-9, 3e-9, 0.3e-9], e)
    en = en[:-1] + f" 300n 1.8 {300e-9 + e:g} 0 {300.1e-9 + e:g} 0 {300.1e-9 + 2 * e:g} 1.8" \
                   f" 400n 1.8 {400e-9 + e:g} 0 {400.5e-9 + e:g} 0 {400.5e-9 + 2 * e:g} 1.8)"
    t.vsrc("Venc", "ENC", "0", en)
    for x, sup, enn in (("a", "VDDA", "VDDA"), ("b", "VDDB", "VDDB"), ("c", "VDDC", "ENC")):
        t.cap(f"CL{x}", f"O{x.upper()}", "0", "50f")
        t.dut("ana_ring_osc", f"x{x}", {"VDD": sup, "VSS": "0", "EN": enn, "OUT": f"O{x.upper()}"})
    m = [".tran 10p 600n"]
    for x in "ABC":
        m += [f".meas tran tp{x} TRIG v(O{x}) VAL=0.9 RISE=1 TD=450n TARG v(O{x}) VAL=0.9 RISE=11 TD=450n",
              f".meas tran mn{x} MIN v(O{x}) FROM=450n TO=600n",
              f".meas tran mx{x} MAX v(O{x}) FROM=450n TO=600n"]
    m += [".meas tran t1a WHEN v(OA)=0.9 RISE=1", ".meas tran t1b WHEN v(OB)=0.9 RISE=1",
          ".meas tran t1c TRIG v(ENC) VAL=0.9 RISE=7 TARG v(OC) VAL=0.9 RISE=1 TD=40n"]
    t.code("sim", "\n".join(m))
    t.write()
    items = []
    for x in "ABC":
        items += [(f"f{x.lower()}", f"case {x.lower()}: frequency 450..600 ns (still oscillating)",
                   dict(measure=f"10/tp{x}", min=200e6)),
                  (f"sw{x.lower()}", f"case {x.lower()}: OUT swing 450..600 ns", dict(measure=f"mx{x}-mn{x}", min=1.6))]
    intent(c, "vrf-timing: ana_ring_osc start-up (VDD ramps with EN high, fast EN toggling)", items)


# th = first fall - first rise after TD: negative when the fall comes first (then high time = T + th)
DUTY = "({th}+{tp}/10*(1-{th}/abs({th}))/2)/({tp}/10)*100"
RING_VDD = ["1.6", "1.7", "1.8", "1.9", "2.0"]


@tb
def gen_tb_ana_ring_osc_vrf_vdd():
    """Frequency, duty (at VDD/2) and supply current vs VDD 1.6..2.0 V (EN = VDD, 50 fF)."""
    c = "tb_ana_ring_osc_vrf_vdd"
    t = Tb(c)
    m = [".tran 10p 260n"]      # window from 150 ns: at ss -40 C / 1.6 V the ring leaves its DC point only at ~80 ns
    items = []
    for v in RING_VDD:
        k = v.replace(".", "")
        t.vsrc(f"Vd{k}", f"VD{k}", "0", v)
        t.cap(f"CL{k}", f"O{k}", "0", "50f")
        t.dut("ana_ring_osc", f"x{k}", {"VDD": f"VD{k}", "VSS": "0", "EN": f"VD{k}", "OUT": f"O{k}"})
        h = float(v) / 2
        m += [f".meas tran tp{k} TRIG v(O{k}) VAL={h:g} RISE=1 TD=150n TARG v(O{k}) VAL={h:g} RISE=11 TD=150n",
              f".meas tran th{k} TRIG v(O{k}) VAL={h:g} RISE=1 TD=150n TARG v(O{k}) VAL={h:g} FALL=1 TD=150n",
              f".meas tran id{k} AVG i(Vd{k}) FROM=150n TO=250n"]
        items += [(f"f{k}", f"frequency at VDD {v} V", dict(measure=f"10/tp{k}", min=200e6, max=700e6)),
                  (f"d{k}", f"duty at VDD {v} V (VDD/2)", dict(measure=DUTY.format(th=f"th{k}", tp=f"tp{k}"), min=40, max=60))]
    items.append(("kv", "supply sensitivity (f2.0 - f1.6) / 0.4 V / f1.8 in %/V",
                  dict(measure="(tp16-tp20)/(tp16*tp20)/0.4*tp18*100", max=200)))
    t.code("sim", "\n".join(m))
    t.write()
    intent(c, "vrf-timing: ana_ring_osc frequency / duty vs VDD", items)


@tb
def gen_tb_ana_ring_osc_vrf_noise():
    """Period-by-period (40 periods): q clean 1.8 V (numerical floor), r 20 mV 7 MHz supply ripple, n 10 mV rms white
    supply noise (trnoise, 25 GHz bandwidth)."""
    c = "tb_ana_ring_osc_vrf_noise"
    t = Tb(c)
    t.vsrc("Vq", "VQ", "0", "1.8")
    t.vsrc("Vr", "VR", "0", "SIN(1.8 0.02 7Meg)")
    t.vsrc("Vn", "VN", "0", "DC 1.8 TRNOISE(10m 20p 0 0)")
    m = [".tran 5p 200n"]
    for x in "QRN":
        t.cap(f"CL{x}", f"O{x}", "0", "50f")
        t.dut("ana_ring_osc", f"x{x.lower()}", {"VDD": f"V{x}", "VSS": "0", "EN": f"V{x}", "OUT": f"O{x}"})
        m += periods(f"O{x}", 20, 40, 0.9)
    t.code("sim", "\n".join(m))
    t.write()


# ============================================================================================== relaxation oscillator
@tb
def gen_tb_ana_relax_osc_vrf_start():
    """a: VDD 0 -> 1.8 V in 10 us with EN = VDD; b: VDD step in 10 ns with EN = VDD; c: EN toggled 5 ns .. 600 ns then
    high; d: running, EN low glitches of 20 ns (7.1 us), 50 ns (13.37 us), 200 ns (17.6 us). Checked 25..40 us."""
    c = "tb_ana_relax_osc_vrf_start"
    t = Tb(c)
    t.vsrc("Vdda", "VDDA", "0", pwl([(0, 0), (1e-6, 0), (11e-6, 1.8)]))
    t.vsrc("Vddb", "VDDB", "0", pwl([(0, 0), (1e-6, 0), (1.01e-6, 1.8)]))
    t.vsrc("Vdd", "VDD", "0", "1.8")
    e = 1e-9
    t.vsrc("Venc", "ENC", "0", toggles(1e-6, [5e-9, 5e-9, 20e-9, 20e-9, 50e-9, 50e-9, 120e-9, 30e-9, 300e-9, 10e-9,
                                              600e-9, 100e-9], e))
    pts = [(0, 0), (1e-6, 0), (1e-6 + e, 1.8)]
    for t0, w in ((7.1e-6, 20e-9), (13.37e-6, 50e-9), (17.6e-6, 200e-9)):
        pts += [(t0, 1.8), (t0 + e, 0), (t0 + e + w, 0), (t0 + 2 * e + w, 1.8)]
    t.vsrc("Vend", "END", "0", pwl(pts))
    for x, sup, enn in (("a", "VDDA", "VDDA"), ("b", "VDDB", "VDDB"), ("c", "VDD", "ENC"), ("d", "VDD", "END")):
        X = x.upper()
        t.cap(f"CL{x}", f"C{X}", "0", "100f")
        t.dut("ana_relax_osc", f"x{x}", {"VDD": sup, "VSS": "0", "EN": enn, "CLK": f"C{X}"})
    # 1 ns step: at 2 ns ngspice once ran away (res_xhigh_po's negative voltage coefficient: node rm -> 160 kV)
    m = [".tran 1n 40u"]
    items = []
    for X in "ABCD":
        m += [f".meas tran rm{X} MAX v(x{X.lower()}.rm)", f".meas tran rn{X} MIN v(x{X.lower()}.rm)",f".meas tran tp{X} TRIG v(C{X}) VAL=0.9 RISE=1 TD=25u TARG v(C{X}) VAL=0.9 RISE=11 TD=25u",
              f".meas tran th{X} TRIG v(C{X}) VAL=0.9 RISE=1 TD=25u TARG v(C{X}) VAL=0.9 FALL=1 TD=25u",
              f".meas tran mn{X} MIN v(C{X}) FROM=25u TO=40u", f".meas tran mx{X} MAX v(C{X}) FROM=25u TO=40u"]
        items += [(f"f{X.lower()}", f"case {X.lower()}: frequency 25..40 us", dict(measure=f"10/tp{X}", min=1.5e6, max=2.5e6)),
                  (f"sw{X.lower()}", f"case {X.lower()}: CLK swing", dict(measure=f"mx{X}-mn{X}", min=1.6)),
                  (f"rm{X.lower()}", f"case {X.lower()}: sanity, |v(rm)| (between RTX and RTH) under 2 V (no numerical runaway)",
                   dict(measure=f"max(rm{X}, -rn{X})", max=2.0))]
    m += [".meas tran t1a WHEN v(CA)=0.9 RISE=1", ".meas tran t1b WHEN v(CB)=0.9 RISE=1"]
    for k, t0 in enumerate((7.1e-6, 13.37e-6, 17.6e-6)):
        m.append(f".meas tran trec{k} TRIG v(END) VAL=0.9 RISE={k + 2} TARG v(CD) VAL=0.9 RISE=1 TD={t0 + 0.25e-6:g}")
    t.code("sim", "\n".join(m))
    t.write()
    intent(c, "vrf-timing: ana_relax_osc start-up (VDD ramps with EN high, fast EN toggling, EN glitches)", items)


@tb
def gen_tb_ana_relax_osc_vrf_vdd():
    """Frequency, duty (at VDD/2) and current vs VDD 1.6..2.0 V with EN = VDD (no EN above VDD)."""
    c = "tb_ana_relax_osc_vrf_vdd"
    t = Tb(c)
    m = [".tran 1n 12u"]
    items = []
    for v in RING_VDD:
        k = v.replace(".", "")
        t.vsrc(f"Vd{k}", f"VD{k}", "0", v)
        t.cap(f"CL{k}", f"C{k}", "0", "100f")
        # EN steps to VDD at 0.5 us: with EN = VDD at t = 0 the DC solver can land on a spurious point (node rm
        # between RTX / RTH at +-1e5 V: res_xhigh_po / res_high_po voltage coefficients), seen at ff -40 C
        t.vsrc(f"Ve{k}", f"E{k}", "0", pwl([(0, 0), (0.5e-6, 0), (0.501e-6, float(v))]))
        t.dut("ana_relax_osc", f"x{k}", {"VDD": f"VD{k}", "VSS": "0", "EN": f"E{k}", "CLK": f"C{k}"})
        h = float(v) / 2
        m += [f".meas tran tp{k} TRIG v(C{k}) VAL={h:g} RISE=1 TD=3u TARG v(C{k}) VAL={h:g} RISE=11 TD=3u",
              f".meas tran th{k} TRIG v(C{k}) VAL={h:g} RISE=1 TD=3u TARG v(C{k}) VAL={h:g} FALL=1 TD=3u",
              f".meas tran id{k} AVG i(Vd{k}) FROM=3u TO=11u"]
        items += [(f"f{k}", f"frequency at VDD {v} V", dict(measure=f"10/tp{k}", min=1.7e6, max=2.3e6)),
                  (f"d{k}", f"duty at VDD {v} V", dict(measure=DUTY.format(th=f"th{k}", tp=f"tp{k}"), min=45, max=55))]
    items.append(("kv", "supply sensitivity |f2.0 - f1.6| / 0.4 V / f1.8 in %/V",
                  dict(measure="abs(tp16-tp20)/(tp16*tp20)/0.4*tp18*100", max=10)))
    t.code("sim", "\n".join(m))
    t.write()
    intent(c, "vrf-timing: ana_relax_osc frequency / duty vs VDD (EN = VDD)", items)


@tb
def gen_tb_ana_relax_osc_vrf_noise():
    """Period by period (30 periods from the 5th): q clean, r 50 mV 100 kHz supply ripple, s 50 mV 1.1 MHz ripple,
    n 10 mV rms white supply noise (trnoise, 500 MHz bandwidth)."""
    c = "tb_ana_relax_osc_vrf_noise"
    t = Tb(c)
    t.vsrc("Vq", "VQ", "0", "1.8")
    t.vsrc("Vr", "VR", "0", "SIN(1.8 0.05 100k)")
    t.vsrc("Vs", "VS", "0", "SIN(1.8 0.05 1.1Meg)")
    t.vsrc("Vn", "VN", "0", "DC 1.8 TRNOISE(10m 1n 0 0)")
    t.vsrc("Ven", "EN", "0", pwl([(0, 0), (0.5e-6, 0), (0.501e-6, 1.75)]))   # EN <= min VDD (1.75 V)
    m = [".tran 1n 18.5u"]
    for x in "QRSN":
        t.cap(f"CL{x}", f"C{x}", "0", "100f")
        t.dut("ana_relax_osc", f"x{x.lower()}", {"VDD": f"V{x}", "VSS": "0", "EN": "EN", "CLK": f"C{x}"})
        m += periods(f"C{x}", 5, 30, 0.9)
    t.code("sim", "\n".join(m))
    t.write()


@tb
def gen_tb_ana_relax_osc_vrf_rc():
    """As tb_ana_relax_osc (EN 1 -> 12 us, 100 fF) plus a sanity measure on the node rm between RTX and RTH, and the
    PDK corner symbol. NOTE: Undine ignores the corner symbol (it always writes its own .lib ... tt), so check_specs /
    run_simulation give tt here. The resistor / MIM corners (hh, ll, hl, lh, ss_hh, ff_ll, ss_hl, ff_lh) were run by
    taking this testbench's Undine netlist (runs/<job>/netlist.cir) and replacing its .lib line by
    `.lib $PDK/libs.tech/ngspice/sky130.lib.spice <corner>` with ngspice -b on kafka (see notes in the vrf-timing
    report). Use it also with check_specs mismatch (the rm measure flags the numerical runaway)."""
    _relax_rc("tt")


def _relax_rc(corner):
    c = "tb_ana_relax_osc_vrf_rc" + ("" if corner == "tt" else "_" + corner)
    t = Tb(c)
    t.inst("sky130_fd_pr/corner.sym", "CORNER", {}, corner=corner)
    t.vsrc("Vdd", "VDD", "0", "1.8")
    t.vsrc("Ven", "EN", "0", "PWL(0 0 1u 0 1.001u 1.8 12u 1.8 12.001u 0)")
    t.cap("CL", "CLK", "0", "100f")
    t.dut("ana_relax_osc", "x1", {"VDD": "VDD", "VSS": "0", "EN": "EN", "CLK": "CLK"})
    t.code("sim", "\n".join([
        ".tran 1n 13u",
        ".meas tran tper TRIG v(clk) VAL=0.9 RISE=3 TARG v(clk) VAL=0.9 RISE=13",
        ".meas tran thi TRIG v(clk) VAL=0.9 RISE=5 TARG v(clk) VAL=0.9 FALL=5",
        ".meas tran tp1 TRIG v(clk) VAL=0.9 RISE=5 TARG v(clk) VAL=0.9 RISE=6",
        ".meas tran rmx MAX v(x1.rm)", ".meas tran rmn MIN v(x1.rm)"]))
    t.write()
    items = [("f", "frequency (R / C corner as the condition)", dict(measure="10/tper", min=1.8e6, max=2.2e6)),
             ("d", "duty", dict(measure="thi/tp1*100", min=45, max=55)),
             ("rm", "sanity: |v(rm)| under 2 V", dict(measure="max(rmx, -rmn)", max=2))]
    intent(c, f"vrf-timing: ana_relax_osc frequency at the model library corner {corner} (R / MIM spread)", items)


# ---------------------------------------------------------------------------------------------- comparator
CMP_IB = "4.3u"     # ~ (1.8 - 0.75) V / RBI (xhigh_po 0p35, L = 42 um, ~244 kOhm) in ana_relax_osc


def cmp_inst(t, x, inp, inn):
    t.isrc(f"Ib{x}", "VDD", f"IB{x}", CMP_IB)
    t.nfet(f"MB{x}", d=f"IB{x}", g=f"IB{x}", s="0", b="0", W=2, L=1)       # same diode as MNB in ana_relax_osc
    t.cap(f"CO{x}", f"O{x}", "0", "10f")
    t.dut("ana_rosc_cmp", f"x{x}", {"VDD": "VDD", "VSS": "0", "INP": inp, "INN": inn, "IBN": f"IB{x}", "EN": "VDD",
                                    "OUT": f"O{x}"})


@tb
def gen_tb_ana_rosc_cmp_vrf_os():
    """Offset: INP triangle +-50 mV around INN (1.08 V = 0.6 VDD and 0.72 V = 0.4 VDD), 5 mV/us."""
    c = "tb_ana_rosc_cmp_vrf_os"
    t = Tb(c)
    t.vsrc("Vdd", "VDD", "0", "1.8")
    items = []
    m = [".tran 20n 41u"]
    for x, vn in (("H", 1.08), ("L", 0.72)):
        t.vsrc(f"Vn{x}", f"N{x}", "0", f"{vn}")
        t.vsrc(f"Vp{x}", f"P{x}", "0", pwl([(0, vn - 0.05), (0.5e-6, vn - 0.05), (20.5e-6, vn + 0.05), (40.5e-6, vn - 0.05)]))
        cmp_inst(t, x, f"P{x}", f"N{x}")
        t.bsrc(f"Bd{x}", f"D{x}", "0", f"v(P{x})-v(N{x})")
        m += [f".meas tran vu{x} FIND v(D{x}) WHEN v(O{x})=0.9 RISE=1",
              f".meas tran vd{x} FIND v(D{x}) WHEN v(O{x})=0.9 FALL=1 TD=20.5u"]
        items += [(f"os{x}", f"offset at INN {vn} V (mean of up / down trips)",
                   dict(measure=f"(vu{x}+vd{x})/2", min=-0.03, max=0.03)),
                  (f"hy{x}", f"trip difference up - down at INN {vn} V", dict(measure=f"vu{x}-vd{x}", min=-0.005, max=0.005))]
    t.code("sim", "\n".join(m))
    t.write()
    intent(c, "vrf-timing: ana_rosc_cmp offset at the two oscillator thresholds", items)


@tb
def gen_tb_ana_rosc_cmp_vrf_dly():
    """Delay: INP ramp through INN at the oscillator's slope (1.17 V/us: (VDD - 0.6 VDD) / RC) up through 1.08 V (R)
    and down through 0.72 V (F); step 1.03 -> 1.09 V (S: ends 10 mV above INN)."""
    c = "tb_ana_rosc_cmp_vrf_dly"
    t = Tb(c)
    t.vsrc("Vdd", "VDD", "0", "1.8")
    t.vsrc("VnR", "NR", "0", "1.08")
    t.vsrc("VpR", "PR", "0", pwl([(0, 0.98), (0.5e-6, 0.98), (0.5e-6 + 0.2 / 1.17e6, 1.18)]))
    t.vsrc("VnF", "NF", "0", "0.72")
    t.vsrc("VpF", "PF", "0", pwl([(0, 0.82), (0.5e-6, 0.82), (0.5e-6 + 0.2 / 1.17e6, 0.62)]))
    t.vsrc("VpS", "PS", "0", pwl([(0, 1.03), (0.5e-6, 1.03), (0.5e-6 + 0.1e-9, 1.09)]))
    cmp_inst(t, "R", "PR", "NR")
    cmp_inst(t, "F", "PF", "NF")
    cmp_inst(t, "S", "PS", "NR")
    m = [".tran 10p 1.2u",
         ".meas tran tdr TRIG v(PR) VAL=1.08 RISE=1 TARG v(OR) VAL=0.9 RISE=1",
         ".meas tran tdf TRIG v(PF) VAL=0.72 FALL=1 TARG v(OF) VAL=0.9 FALL=1",
         ".meas tran tds TRIG v(PS) VAL=1.08 RISE=1 TARG v(OS) VAL=0.9 RISE=1"]
    t.code("sim", "\n".join(m))
    t.write()
    items = [("tdr", "delay, rising ramp through 0.6 VDD", dict(measure="tdr", max=20e-9)),
             ("tdf", "delay, falling ramp through 0.4 VDD", dict(measure="tdf", max=20e-9)),
             ("tds", "delay, step 1.03 -> 1.09 V (INN 1.08 V), from INP = INN", dict(measure="tds", max=50e-9))]
    intent(c, "vrf-timing: ana_rosc_cmp delay at the oscillator's ramp", items)


# ============================================================================================== temperature sensor
TS_T = sorted(list(range(-40, 126, 5)) + [27])


def tn(T):
    return f"m{-T}" if T < 0 else f"p{T}"


@tb
def gen_tb_ana_temp_sense_vrf():
    """DC temperature sweep -40..125 C: 0 unloaded (every 5 C), r1 1 MOhm load, r10 10 MOhm load, ip / in +-1 uA
    injected into VPTAT (output resistance)."""
    c = "tb_ana_temp_sense_vrf"
    t = Tb(c)
    t.vsrc("Vdd", "VDD", "0", "1.8")
    for x in ("0", "R1", "R10", "IP", "IN"):
        t.dut("ana_temp_sense", f"x{x.lower()}", {"VDD": "VDD", "VSS": "0", "VPTAT": f"V{x}"})
    t.res("RL1", "VR1", "0", "1Meg")
    t.res("RL10", "VR10", "0", "10Meg")
    t.isrc("Iip", "0", "VIP", "1u")       # 1 uA flows from 0 through the source into VIP
    t.isrc("Iin", "VIN", "0", "1u")       # 1 uA drawn out of VIN
    m = [".dc temp -40 125 5"]
    m += [f".meas dc {tn(T)} FIND v(V0) AT={T}" for T in TS_T]
    for x in ("R1", "R10", "IP", "IN"):
        m += [f".meas dc {x.lower()}_{tn(T)} FIND v(V{x}) AT={T}" for T in (-40, 27, 125)]
    t.code("sim", "\n".join(m))
    t.write()
    S = 2.041e-3
    items = [
        ("v27", "VPTAT at 27 C (unloaded)", dict(measure="p27", min=0.54, max=0.68)),
        ("slope", "slope -40..125 C in mV/C", dict(measure="(p125-m40)/165*1000", min=1.8, max=2.4)),
        ("e125", "temperature error at 125 C after a one-point trim at 27 C with the nominal slope 2.041 mV/C (C)",
         dict(measure=f"(p125-p27)/{S}-98", min=-2, max=2)),
        ("em40", "temperature error at -40 C after a one-point trim at 27 C (C)",
         dict(measure=f"(m40-p27)/{S}+67", min=-2, max=2)),
        ("t27raw", "untrimmed temperature reading at 27 C with the datasheet formula (C)",
         dict(measure=f"(p27-0.636)/{S}+27", min=17, max=37)),
        ("zout", "output resistance at 27 C (+-1 uA)", dict(measure="(ip_p27-in_p27)/2e-6", max=200e3)),
        ("dr1", "error from a 1 MOhm load at 27 C (mV)", dict(measure="(p27-r1_p27)*1000", max=30)),
        ("dr10", "error from a 10 MOhm load at 27 C (mV)", dict(measure="(p27-r10_p27)*1000", max=3)),
    ]
    intent(c, "vrf-timing: ana_temp_sense linearity, load sensitivity, trimmed / untrimmed error (mismatch)", items)


# ============================================================================================== vref_div
VD_PINS = lambda x, vref="VREF": {"VDD": "VDD", "VSS": "0", "VREF": vref, "OUT75": f"A{x}", "OUT50": f"B{x}",  # noqa
                                  "OUT25": f"C{x}"}


@tb
def gen_tb_ana_vref_div_vrf_dc():
    """Tap accuracy and buffer offset at VREF 1.2 V (for mismatch Monte Carlo: resistors, MOSFETs)."""
    c = "tb_ana_vref_div_vrf_dc"
    t = Tb(c)
    t.vsrc("Vdd", "VDD", "0", "1.8")
    t.vsrc("Vref", "VREF", "0", "1.2")
    t.dut("ana_vref_div", "x1", VD_PINS("1"))
    t.code("sim", "\n".join([".dc Vref 1.19 1.21 0.01",
                             ".meas dc a FIND v(A1) AT=1.2", ".meas dc b FIND v(B1) AT=1.2",
                             ".meas dc c FIND v(C1) AT=1.2", ".meas dc top FIND v(x1.top) AT=1.2"]))
    t.write()
    items = [("e75", "OUT75 error (%)", dict(measure="(a/0.9-1)*100", min=-0.5, max=0.5)),
             ("e50", "OUT50 error (%)", dict(measure="(b/0.6-1)*100", min=-0.5, max=0.5)),
             ("e25", "OUT25 error (%)", dict(measure="(c/0.3-1)*100", min=-0.5, max=0.5)),
             ("r50", "OUT50 / ladder top ratio error (resistors only, %)", dict(measure="(b/top/0.5-1)*100", min=-0.5, max=0.5)),
             ("vos", "buffer offset top - VREF (mV)", dict(measure="(top-1.2)*1000", min=-5, max=5))]
    intent(c, "vrf-timing: ana_vref_div tap accuracy and buffer offset (mismatch MC)", items)


@tb
def gen_tb_ana_vref_div_vrf_step():
    """VREF 1.0 -> 1.2 V at 5 us (10 ns edge), 1.2 -> 1.21 V at 25 us (10 ns edge). a: 10 pF on each tap,
    b: 0.2 pF per tap (as tb_ana_vref_div_step). The buffer output (x.top) is observed directly."""
    c = "tb_ana_vref_div_vrf_step"
    t = Tb(c)
    t.vsrc("Vdd", "VDD", "0", "1.8")
    t.vsrc("Vref", "VREF", "0", pwl([(0, 1.0), (5e-6, 1.0), (5.01e-6, 1.2), (25e-6, 1.2), (25.01e-6, 1.21)]))
    for x, cl in (("a", "10p"), ("b", "0.2p")):
        X = x.upper()
        t.dut("ana_vref_div", f"x{x}", VD_PINS(X))
        for p in "ABC":
            t.cap(f"C{p}{x}", f"{p}{X}", "0", cl)
    m = [".tran 2n 45u"]
    for x in "ab":
        X = x.upper()
        m += [f".meas tran tmx{X} MAX v(x{x}.top) FROM=5u TO=25u", f".meas tran tfin{X} FIND v(x{x}.top) AT=24.9u",
              f".meas tran smx{X} MAX v(x{x}.top) FROM=25u TO=45u", f".meas tran sfin{X} FIND v(x{x}.top) AT=44.9u",
              f".meas tran smn{X} MIN v(x{x}.top) FROM=25.02u TO=45u",
              f".meas tran bmx{X} MAX v(B{X}) FROM=5u TO=25u", f".meas tran bfin{X} FIND v(B{X}) AT=24.9u"]
    t.code("sim", "\n".join(m))
    t.write()
    items = []
    for X in "AB":
        items += [(f"ovt{X.lower()}", f"case {X.lower()}: buffer output overshoot, 0.2 V step (mV)",
                   dict(measure=f"(tmx{X}-tfin{X})*1000", max=10)),
                  (f"ovs{X.lower()}", f"case {X.lower()}: buffer output overshoot, 10 mV step (% of step)",
                   dict(measure=f"(smx{X}-sfin{X})/0.01*100", max=20)),
                  (f"st{X.lower()}", f"case {X.lower()}: OUT50 settles to 0.1 % (s)",
                   dict(measure=f"settle(v(B{X}), tol=0.6m, from=5.01u, to=24.9u)", max=15e-6)),
                  (f"stt{X.lower()}", f"case {X.lower()}: buffer output settles to 0.1 % (s)",
                   dict(measure=f"settle(v(x{X.lower()}.top), tol=1.2m, from=5.01u, to=24.9u)", max=5e-6))]
    intent(c, "vrf-timing: ana_vref_div buffer stability / settling with 10 pF per tap", items)


@tb
def gen_tb_ana_vref_div_vrf_ac():
    """Closed-loop buffer response VREF -> x.top (peaking = phase margin) with 10 pF (a) / 0.2 pF (b) per tap."""
    c = "tb_ana_vref_div_vrf_ac"
    t = Tb(c)
    t.vsrc("Vdd", "VDD", "0", "1.8")
    t.vsrc("Vref", "VREF", "0", "DC 1.2 AC 1")
    for x, cl in (("a", "10p"), ("b", "0.2p")):
        X = x.upper()
        t.dut("ana_vref_div", f"x{x}", VD_PINS(X))
        for p in "ABC":
            t.cap(f"C{p}{x}", f"{p}{X}", "0", cl)
    m = [".ac dec 40 10 1G"]
    for x in "ab":
        X = x.upper()
        m += [f".meas ac pk{X} MAX vdb(x{x}.top)", f".meas ac f3{X} WHEN vdb(x{x}.top)=-3 FALL=1",
              f".meas ac g10{X} FIND vdb(x{x}.top) AT=10"]
    t.code("sim", "\n".join(m))
    t.write()
    items = []
    for X in "AB":
        items += [(f"pk{X.lower()}", f"case {X.lower()}: closed-loop peaking (dB)", dict(measure=f"pk{X}-g10{X}", max=1.5)),
                  (f"bw{X.lower()}", f"case {X.lower()}: closed-loop -3 dB bandwidth", dict(measure=f"f3{X}", min=100e3))]
    intent(c, "vrf-timing: ana_vref_div buffer closed-loop response", items)


if __name__ == "__main__":
    names = sys.argv[1:] or list(TBS)
    for n in names:
        TBS[n]()
        print("wrote", n)
