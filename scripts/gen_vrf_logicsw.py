"""Verification testbenches (agent vrf-logicsw) for ana_comp_strongarm, ana_comp_hyst, ana_amux4, ana_level_up,
ana_level_down, ana_sh. Writes tb_ana_*_vrf*.sch and, for check_specs with conditions, a small intent with the
verification measures on each testbench itself (the DUT intents are not touched).

    cd ~/oca-gui-ref/upstream/undine-eda && PATH=$HOME/.pixi/bin:$PATH UNDINE_PROJECT=sky130_ip \
      pixi run python ~/undine-projects/sky130_ip/scripts/gen_vrf_logicsw.py
"""
from __future__ import annotations

import sys
from pathlib import Path

import yaml

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
from schgen import Sch, sym_ref, write_cell_file  # noqa: E402

LIB = HERE.parent / "libs" / "sky130_ana_ip"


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
        self.inst(sym_ref("sky130_ana_ip", cell), name, pins)


LIM = {   # (testbench, id) -> limits (a verifier's pass / fail line)
    ("tb_ana_level_up_vrf", "v1"): dict(max=1e-9), ("tb_ana_level_up_vrf", "v2"): dict(max=1e-9),
    ("tb_ana_level_up_vrf", "v3"): dict(min=-0.05), ("tb_ana_level_up_vrf", "v4"): dict(max=0.05),
    ("tb_ana_level_up_vrf", "v5"): dict(max=1.95), ("tb_ana_level_up_vrf", "v6"): dict(min=-0.15),
    ("tb_ana_level_up_vrf", "v7"): dict(max=10e-9), ("tb_ana_level_up_vrf", "v8"): dict(max=10e-9),
    ("tb_ana_level_down_vrf", "v1"): dict(max=1e-9), ("tb_ana_level_down_vrf", "v2"): dict(max=1e-9),
    ("tb_ana_level_down_vrf", "v3"): dict(max=1.95), ("tb_ana_level_down_vrf", "v4"): dict(min=-0.15),
    ("tb_ana_level_down_vrf", "v5"): dict(max=10e-9),
    ("tb_ana_amux4_vrf", "v1"): dict(max=100e-6), ("tb_ana_amux4_vrf", "v2"): dict(max=10e-15),
    ("tb_ana_amux4_vrf", "v3"): dict(max=1), ("tb_ana_amux4_vrf", "v4"): dict(max=1),
    ("tb_ana_amux4_vrf", "v5"): dict(min=-10e-15), ("tb_ana_amux4_vrf", "v6"): dict(max=0),
    ("tb_ana_amux4_vrf", "v7"): dict(max=0), ("tb_ana_amux4_vrf", "v8"): dict(max=1),
    ("tb_ana_amux4_vrf_code", "v1"): dict(max=100e-6), ("tb_ana_amux4_vrf_code", "v2"): dict(max=100e-6),
    ("tb_ana_amux4_vrf_code", "v3"): dict(max=10e-15),
    ("tb_ana_comp_strongarm_vrf", "v1"): dict(max=1.2e-9), ("tb_ana_comp_strongarm_vrf", "v2"): dict(max=1.2e-9),
    ("tb_ana_comp_strongarm_vrf", "v3"): dict(max=0.9), ("tb_ana_comp_strongarm_vrf", "v4"): dict(min=1.6),
    ("tb_ana_comp_strongarm_vrf", "v5"): dict(min=1.7), ("tb_ana_comp_strongarm_vrf", "v6"): dict(min=1.7),
    ("tb_ana_comp_strongarm_vrf", "v7"): dict(min=1.7), ("tb_ana_comp_strongarm_vrf", "v8"): dict(max=0.1),
    ("tb_ana_comp_strongarm_vrf", "v9"): dict(min=0),
    ("tb_ana_comp_strongarm_vrf_os", "v1"): dict(min=-15e-3, max=15e-3),
    ("tb_ana_comp_hyst_vrf", "v1"): dict(min=0), ("tb_ana_comp_hyst_vrf", "v2"): dict(max=0),
    ("tb_ana_comp_hyst_vrf", "v3"): dict(min=10e-3, max=30e-3), ("tb_ana_comp_hyst_vrf", "v4"): dict(min=-5e-3, max=5e-3),
    ("tb_ana_comp_hyst_vrf", "v5"): dict(max=0), ("tb_ana_comp_hyst_vrf", "v6"): dict(max=0),
    ("tb_ana_sh_vrf", "v1"): dict(min=-10e-3, max=10e-3), ("tb_ana_sh_vrf", "v2"): dict(min=-10e-3, max=10e-3),
    ("tb_ana_sh_vrf", "v3"): dict(min=-1e-3, max=1e-3), ("tb_ana_sh_vrf", "v4"): dict(min=-1e-3, max=1e-3),
    ("tb_ana_sh_vrf", "v5"): dict(min=-3e-3, max=3e-3), ("tb_ana_sh_vrf", "v6"): dict(min=-3e-3, max=3e-3),
    ("tb_ana_sh_vrf", "v7"): dict(min=-2e-3, max=2e-3),
    ("tb_ana_sh_vrf", "v9"): dict(min=-1e-3, max=1e-3), ("tb_ana_sh_vrf", "v10"): dict(min=-1e-3, max=1e-3),
    ("tb_ana_sh_vrf", "v11"): dict(min=-10e-3, max=10e-3), ("tb_ana_sh_vrf", "v12"): dict(min=-10e-3, max=10e-3),
    ("tb_ana_sh_vrf", "v13"): dict(min=-10e-3, max=10e-3), ("tb_ana_sh_vrf", "v14"): dict(min=-10e-3, max=10e-3), ("tb_ana_sh_vrf", "v8"): dict(min=-2e-3, max=2e-3),
}


def intent(cell, notes, items):
    doc = {"version": 1, "notes": notes, "ports": {}, "supplies": {}, "items": []}
    for sid, text, sp in items:
        sp = {"measure": sp["measure"], **LIM.get((cell, sid), {}), **{k: v for k, v in sp.items() if k != "measure"}}
        sp.setdefault("testbench", cell)
        doc["items"].append({"id": sid, "kind": "spec", "text": text, "spec": sp,
                             "source": {"by": "agent:vrf-logicsw"}})
    class NoAlias(yaml.SafeDumper):
        def ignore_aliases(self, data):
            return True
    write_cell_file(LIB, cell, ".intent.yaml", yaml.dump(doc, Dumper=NoAlias, sort_keys=False, width=110))


# ------------------------------------------------------------------ level shifters: stress + low-supply function
def gen_level_up():
    cell = "tb_ana_level_up_vrf"
    t = Tb(cell)
    t.vsrc("Vdd", "VDD", "0", "1.8")
    t.vsrc("Vddh", "VDDH", "0", "3.63")
    t.vsrc("Vp", "P01", "0", "PULSE(0 1 5n 100p 100p 10n 20n)")
    t.bsrc("Bin", "IN", "0", "v(P01)*v(VDD)")           # IN swings 0 .. VDD whatever VDD is
    t.cap("CL", "OUT", "0", "20f")
    t.bsrc("Bon", "ONRM", "0", "v(OUT)/v(VDDH)")          # OUT normalised to VDDH (for the delay .meas)
    t.dut("ana_level_up", "x1", {"VDD": "VDD", "VDDH": "VDDH", "IN": "IN", "OUT": "OUT", "VSS": "0"})
    t.code("s1", ".tran 10p 40n\n.save all")
    t.write()
    tran = {"type": "tran", "step": "10p", "stop": "40n"}
    core = ["IN", "x1.inb", "x1.inbuf"]
    items = [
        ("v1", "IN rise -> OUT rise (VDDH/2)", dict(measure="tr", analysis=tran, missing="fail",
         meas=".meas tran tr TRIG v(P01) VAL=0.5 RISE=2 TARG v(ONRM) VAL=0.5 RISE=2")),
        ("v2", "IN fall -> OUT fall", dict(measure="tf", analysis=tran, missing="fail",
         meas=".meas tran tf TRIG v(P01) VAL=0.5 FALL=2 TARG v(ONRM) VAL=0.5 FALL=2")),
        ("v3", "OUT high minus VDDH", dict(measure="voh", analysis=tran,
         meas=".meas tran voh FIND par('v(OUT)-v(VDDH)') AT=34n")),
        ("v4", "OUT low", dict(measure="vol", analysis=tran, meas=".meas tran vol FIND v(OUT) AT=39n")),
        ("v5", "max node voltage on the 1.8 V devices (IN, inb, inbuf, VDD)", dict(
            measure="max(mx_in, mx_inb, mx_inbuf, mx_vdd)", analysis=tran,
            meas=[f".meas tran mx_{n.split('.')[-1].lower()} MAX v({n})" for n in core] + [".meas tran mx_vdd MAX v(VDD)"])),
        ("v6", "min node voltage on the 1.8 V devices", dict(
            measure="min(mn_in, mn_inb, mn_inbuf)", analysis=tran,
            meas=[f".meas tran mn_{n.split('.')[-1].lower()} MIN v({n})" for n in core])),
        ("v7", "VDDH static current, IN high", dict(measure="-ih", analysis=tran,
         meas=".meas tran ih AVG i(Vddh) FROM=31n TO=34n")),
        ("v8", "VDDH static current, IN low", dict(measure="-il", analysis=tran,
         meas=".meas tran il AVG i(Vddh) FROM=21n TO=24n")),
    ]
    intent(cell, "vrf-logicsw: ana_level_up stress (VDDH 3.63 V) and low-VDD function", items)


def gen_level_down():
    cell = "tb_ana_level_down_vrf"
    t = Tb(cell)
    t.vsrc("Vdd", "VDD", "0", "1.8")
    t.vsrc("Vinh", "VINH", "0", "3.63")
    t.vsrc("Vp", "P01", "0", "PULSE(0 1 5n 100p 100p 10n 20n)")
    t.bsrc("Bin", "IN", "0", "v(P01)*v(VINH)")
    t.cap("CL", "OUT", "0", "20f")
    t.bsrc("Bon", "ONRM", "0", "v(OUT)/v(VDD)")
    t.dut("ana_level_down", "x1", {"VDD": "VDD", "IN": "IN", "OUT": "OUT", "VSS": "0"})
    t.code("s1", ".tran 10p 40n\n.save all")
    t.write()
    tran = {"type": "tran", "step": "10p", "stop": "40n"}
    items = [
        ("v1", "IN rise -> OUT rise", dict(measure="tr", analysis=tran, missing="fail",
         meas=".meas tran tr TRIG v(P01) VAL=0.5 RISE=2 TARG v(ONRM) VAL=0.5 RISE=2")),
        ("v2", "IN fall -> OUT fall", dict(measure="tf", analysis=tran, missing="fail",
         meas=".meas tran tf TRIG v(P01) VAL=0.5 FALL=2 TARG v(ONRM) VAL=0.5 FALL=2")),
        ("v3", "max of inb / OUT (the 1.8 V inverter's nodes)", dict(measure="max(mx_inb, mx_out)", analysis=tran,
         meas=[".meas tran mx_inb MAX v(x1.inb)", ".meas tran mx_out MAX v(OUT)"])),
        ("v4", "min of inb / OUT", dict(measure="min(mn_inb, mn_out)", analysis=tran,
         meas=[".meas tran mn_inb MIN v(x1.inb)", ".meas tran mn_out MIN v(OUT)"])),
        ("v5", "VDD static current IN high", dict(measure="-ih", analysis=tran,
         meas=".meas tran ih AVG i(Vdd) FROM=31n TO=34n")),
    ]
    intent(cell, "vrf-logicsw: ana_level_down stress (IN 3.63 V)", items)


# ------------------------------------------------------------------ amux4 break-before-make
def gen_amux4():
    base = {"VDD": "VDD", "IN0": "IN0", "IN1": "IN1", "IN2": "IN2", "IN3": "IN3", "OUT": "OUT", "VSS": "0", "EN": "VDD"}
    # (a) code 0 <-> 1 (SEL0 toggles): IN0 = 0 V, IN1 = 1.8 V hard sources. Charge into the source being left
    #     while the new one drives = shoot-through (break-before-make would make it ~0, apart from OUT's own charge).
    cell = "tb_ana_amux4_vrf"
    t = Tb(cell)
    t.vsrc("Vdd", "VDD", "0", "1.8")
    t.vsrc("Vi0", "IN0", "0", "0")
    t.vsrc("Vi1", "IN1", "0", "1.8")
    t.vsrc("Vi2", "IN2", "0", "0.9")
    t.vsrc("Vi3", "IN3", "0", "0.9")
    t.vsrc("Vs0", "SEL0", "0", "PULSE(0 1.8 10n 100p 100p 20n 40n)")
    t.vsrc("Vs1", "SEL1", "0", "0")
    t.cap("CL", "OUT", "0", "1p")
    t.dut("ana_amux4", "x1", {**base, "SEL0": "SEL0", "SEL1": "SEL1"})
    t.code("s1", ".tran 5p 50n\n.save all")
    t.write()
    tran = {"type": "tran", "step": "5p", "stop": "50n"}
    items = [
        # SEL0 rises at 10 n: channel 0 (0 V) -> channel 1 (1.8 V); current from OUT into IN0 = shoot-through
        ("v1", "peak current IN1 -> OUT -> IN0 at SEL 0->1", dict(measure="ipk01", analysis=tran,
         meas=".meas tran ipk01 MAX i(Vi0) FROM=9.9n TO=14n")),
        ("v2", "charge into IN0 at SEL 0->1", dict(measure="q01", analysis=tran,
         meas=".meas tran q01 INTEG i(Vi0) FROM=9.9n TO=14n")),
        ("v3", "peak current IN1 -> IN0 at SEL 1->0 (out of IN1 into OUT while IN0 on)", dict(measure="ipk10",
         analysis=tran, meas=".meas tran ipk10 MAX i(Vi0) FROM=29.9n TO=34n")),
        ("v4", "charge into IN0 at SEL 1->0 (minus is OUT discharge)", dict(measure="q10", analysis=tran,
         meas=".meas tran q10 INTEG i(Vi0) FROM=29.9n TO=34n")),
        ("v5", "charge out of IN1 at SEL 1->0 (shoot-through part)", dict(measure="q1_10", analysis=tran,
         meas=".meas tran q1_10 INTEG i(Vi1) FROM=29.9n TO=34n")),
        ("v6", "en1 rises (0.9) before en0 falls: overlap of the nMOS gates at 0->1", dict(measure="tov01",
         analysis=tran, meas=[".meas tran ta WHEN v(x1.en1)=0.9 RISE=1", ".meas tran tb WHEN v(x1.en0)=0.9 FALL=1",
                              ".meas tran tov01 param='tb-ta'"])),
        ("v7", "pMOS overlap at 0->1: enb1 falls before enb0 rises", dict(measure="tovp01", analysis=tran,
         meas=[".meas tran tc WHEN v(x1.enb1)=0.9 FALL=1", ".meas tran td WHEN v(x1.enb0)=0.9 RISE=1",
               ".meas tran tovp01 param='td-tc'"])),
        ("v8", "OUT charge from IN1 total at 0->1 (for reference: CL*1.8 = 1.8 pC)", dict(measure="-q1_01",
         analysis=tran, meas=".meas tran q1_01 INTEG i(Vi1) FROM=9.9n TO=14n")),
    ]
    intent(cell, "vrf-logicsw: ana_amux4 break-before-make", items)
    # (b) code 1 -> 2 (SEL0 falls, SEL1 rises together): unselected channels IN0 / IN3 at 0.9 V must not conduct
    cell = "tb_ana_amux4_vrf_code"
    t = Tb(cell)
    t.vsrc("Vdd", "VDD", "0", "1.8")
    t.vsrc("Vi0", "IN0", "0", "0.9")
    t.vsrc("Vi1", "IN1", "0", "0")
    t.vsrc("Vi2", "IN2", "0", "1.8")
    t.vsrc("Vi3", "IN3", "0", "0.9")
    t.vsrc("Vs0", "SEL0", "0", "PULSE(1.8 0 10n 100p 100p 20n 40n)")
    t.vsrc("Vs1", "SEL1", "0", "PULSE(0 1.8 10n 100p 100p 20n 40n)")
    t.cap("CL", "OUT", "0", "1p")
    t.dut("ana_amux4", "x1", {**base, "SEL0": "SEL0", "SEL1": "SEL1"})
    t.code("s1", ".tran 5p 50n\n.save all")
    t.write()
    items = [
        ("v1", "peak |i| into IN0 / IN3 at code 1->2", dict(measure="max(abs(a0), abs(b0), abs(a3), abs(b3))",
         analysis=tran, meas=[".meas tran a0 MAX i(Vi0) FROM=9.9n TO=14n", ".meas tran b0 MIN i(Vi0) FROM=9.9n TO=14n",
                              ".meas tran a3 MAX i(Vi3) FROM=9.9n TO=14n", ".meas tran b3 MIN i(Vi3) FROM=9.9n TO=14n"])),
        ("v2", "peak current into IN1 (old channel) at 1->2", dict(measure="pk1", analysis=tran,
         meas=".meas tran pk1 MAX i(Vi1) FROM=9.9n TO=14n")),
        ("v3", "charge into IN1 at 1->2", dict(measure="qq1", analysis=tran,
         meas=".meas tran qq1 INTEG i(Vi1) FROM=9.9n TO=14n")),
    ]
    intent(cell, "vrf-logicsw: ana_amux4 code 1 -> 2 with two SEL bits changing", items)


# ------------------------------------------------------------------ StrongARM: tiny inputs, CM range, reset
def sa_pulse(dv, period=10e-9):
    h = dv / 2
    return f"PULSE({h:g} {-h:g} {period:g} 20p 20p {period - 20e-12:g} {2 * period:g})"


def gen_strongarm():
    cell = "tb_ana_comp_strongarm_vrf"
    t = Tb(cell)
    t.vsrc("Vdd", "VDD", "0", "1.8")
    t.vsrc("Vclk", "CLK", "0", "PULSE(0 1.8 4.95n 50p 50p 4.95n 10n)")
    t.vsrc("Vcm", "CM", "0", "0.9")
    t.vsrc("Vdp", "INP", "CM", sa_pulse(1e-3))
    t.inst("devices/vcvs.sym", "Edn", {"p": "INN", "m": "CM", "cp": "CM", "cm": "INP"}, value="1")
    t.cap("CP", "OUTP", "0", "10f")
    t.cap("CN", "OUTN", "0", "10f")
    t.dut("ana_comp_strongarm", "x1", {"VDD": "VDD", "CLK": "CLK", "INP": "INP", "INN": "INN", "OUTP": "OUTP",
                                       "OUTN": "OUTN", "VSS": "0"})
    t.code("s1", ".tran 10p 80n\n.save all")
    t.write()
    tran = {"type": "tran", "step": "10p", "stop": "80n"}
    items = [
        # INP-INN = +dv for CLK edges at 4.95, 24.95, 44.95, 64.95 n; -dv at 14.95, 34.95, 54.95, 74.95 n
        ("v1", "decision time OUTP rise (edge at 64.95 n, +dv)", dict(measure="tdr", analysis=tran, missing="fail",
         meas=".meas tran tdr TRIG v(CLK) VAL=0.9 TD=60n RISE=1 TARG v(OUTP) VAL=0.9 TD=60n RISE=1")),
        ("v2", "decision time OUTP fall (edge at 54.95 n, -dv)", dict(measure="tdf", analysis=tran, missing="fail",
         meas=".meas tran tdf TRIG v(CLK) VAL=0.9 TD=50n RISE=1 TARG v(OUTP) VAL=0.9 TD=50n FALL=1")),
        ("v3", "max of min(OUTP, OUTN) after the first decision (both high?)", dict(measure="bothhi", analysis=tran,
         meas=".meas tran bothhi MAX par('min(v(OUTP),v(OUTN))') FROM=6.5n TO=80n")),
        ("v4", "OUTP+OUTN at the end of evaluation (both low = unresolved), min over 4 late cycles",
         dict(measure="min(s1, s2, s3, s4)", analysis=tran, meas=[
             f".meas tran s{i} FIND par('v(OUTP)+v(OUTN)') AT={t0}n" for i, t0 in
             enumerate((49.9, 59.9, 69.9, 79.9), 1)])),
        ("v5", "reset: min of xn, xp, dn, dp just before the CLK rise at 64.95 n (after a - decision)",
         dict(measure="min(r1, r2, r3, r4)", analysis=tran, meas=[
             f".meas tran r{i} FIND v(x1.{n}) AT=64.9n" for i, n in enumerate(("xn", "xp", "dn", "dp"), 1)])),
        ("v6", "reset: min of xn, xp, dn, dp just before the CLK rise at 74.95 n (after a + decision)",
         dict(measure="min(q1, q2, q3, q4)", analysis=tran, meas=[
             f".meas tran q{i} FIND v(x1.{n}) AT=74.9n" for i, n in enumerate(("xn", "xp", "dn", "dp"), 1)])),
        ("v7", "OUTP correct after the + decision at 64.95 n (value at 69.9 n)", dict(measure="op_hi", analysis=tran,
         meas=".meas tran op_hi FIND v(OUTP) AT=69.9n")),
        ("v8", "OUTP after the - decision at 74.95 n (value at 79.9 n)", dict(measure="op_lo", analysis=tran,
         meas=".meas tran op_lo FIND v(OUTP) AT=79.9n")),
        ("v9", "xn/xp separation at 0.5 ns after the CLK rise at 64.95 n", dict(measure="abs(dx)", analysis=tran,
         meas=".meas tran dx FIND par('v(x1.xn)-v(x1.xp)') AT=65.45n")),
    ]
    intent(cell, "vrf-logicsw: ana_comp_strongarm tiny-input / metastability / CM range / reset", items)

    # offset vs common mode (for Monte Carlo): +-25 mV ramp, 100 MHz
    cell = "tb_ana_comp_strongarm_vrf_os"
    t = Tb(cell)
    t.vsrc("Vdd", "VDD", "0", "1.8")
    t.vsrc("Vclk", "CLK", "0", "PULSE(0 1.8 4.95n 50p 50p 4.95n 10n)")
    t.vsrc("Vcm", "CM", "0", "0.9")
    t.vsrc("Vdp", "INP", "CM", "PWL(0 -12.5m 4.1u 12.5m)")
    t.inst("devices/vcvs.sym", "Edn", {"p": "INN", "m": "CM", "cp": "CM", "cm": "INP"}, value="1")
    t.cap("CP", "OUTP", "0", "10f")
    t.cap("CN", "OUTN", "0", "10f")
    t.dut("ana_comp_strongarm", "x1", {"VDD": "VDD", "CLK": "CLK", "INP": "INP", "INN": "INN", "OUTP": "OUTP",
                                       "OUTN": "OUTN", "VSS": "0"})
    t.code("s1", ".tran 50p 4.1u\n.save all")
    t.write()
    items = [
        ("v1", "offset: INP-INN where OUTP first goes high (ramp -25 .. +25 mV)", dict(
            measure="vos", missing="fail", analysis={"type": "tran", "step": "50p", "stop": "4.1u"},
            meas=".meas tran vos FIND par('v(INP)-v(INN)') WHEN v(OUTP)=0.9 RISE=1 TD=60n")),
    ]
    intent(cell, "vrf-logicsw: ana_comp_strongarm offset vs CM", items)


# ------------------------------------------------------------------ comp_hyst: slow ramp + sine noise
def gen_hyst():
    cell = "tb_ana_comp_hyst_vrf"
    t = Tb(cell)
    t.vsrc("Vdd", "VDD", "0", "1.8")
    t.isrc("Ib", "VDD", "IBIAS", "10u")
    t.vsrc("Vref", "INN", "0", "0.9")
    t.vsrc("Vramp", "MID", "INN", "PWL(0 -30m 200u 30m 400u -30m)")     # 0.3 mV/us
    t.vsrc("Vn", "INP", "MID", "SIN(0 0 1Meg)")
    t.cap("CL", "OUT", "0", "20f")
    t.dut("ana_comp_hyst", "x1", {"VDD": "VDD", "INP": "INP", "INN": "INN", "IBIAS": "IBIAS", "OUT": "OUT", "VSS": "0"})
    t.code("s1", ".tran 10n 400u\n.save all")
    t.write()
    tran = {"type": "tran", "step": "10n", "stop": "400u", "tmax": "10n"}
    m = [".meas tran vtr FIND par('v(MID)-v(INN)') WHEN v(OUT)=0.9 RISE=1",
         ".meas tran vtf FIND par('v(MID)-v(INN)') WHEN v(OUT)=0.9 FALL=1"]
    items = [
        ("v1", "rising trip (ramp only, rel. to INN)", dict(measure="vtr", analysis=tran, meas=m[0], missing="fail")),
        ("v2", "falling trip", dict(measure="vtf", analysis=tran, meas=m[1], missing="fail")),
        ("v3", "hysteresis", dict(measure="vtr-vtf", analysis=tran, meas=m, missing="fail")),
        ("v4", "centre", dict(measure="(vtr+vtf)/2", analysis=tran, meas=m, missing="fail")),
        ("v5", "second rising edge (chatter) time: must not exist", dict(measure="tr2", analysis=tran,
         meas=".meas tran tr2 WHEN v(OUT)=0.9 RISE=2")),
        ("v6", "second falling edge (chatter) time: must not exist", dict(measure="tf2", analysis=tran,
         meas=".meas tran tf2 WHEN v(OUT)=0.9 FALL=2")),
    ]
    intent(cell, "vrf-logicsw: ana_comp_hyst slow ramp with a sine on top", items)


# ------------------------------------------------------------------ sample-and-hold: full-scale acquisition
def sh_sample(tacq):
    """S high [0,1u]; high [3u, 3u+T]; high [9u, 9u+T]; 2 ns edges."""
    T = tacq
    pts = [(0, 1.8), (1e-6, 1.8), (1.002e-6, 0), (3e-6, 0), (3.002e-6, 1.8), (3.002e-6 + T, 1.8),
           (3.004e-6 + T, 0), (9e-6, 0), (9.002e-6, 1.8), (9.002e-6 + T, 1.8), (9.004e-6 + T, 0)]
    return "PWL(" + " ".join(f"{a:.6g} {b:g}" for a, b in pts) + ")"


def gen_sh():
    cell = "tb_ana_sh_vrf"
    t = Tb(cell)
    t.vsrc("Vdd", "VDD", "0", "1.8")
    t.isrc("Ib", "VDD", "IBIAS", "10u")
    # VIN: 0.5 -> 1.5 at 2u (in hold), 1.5 -> 0.5 at 6u (in hold), 0.5 -> 1.5 at 12u (in hold)
    t.vsrc("Vin", "VIN", "0", "PWL(0 0.5 2u 0.5 2.01u 1.5 6u 1.5 6.01u 0.5 12u 0.5 12.01u 1.5)")
    t.vsrc("Vs", "SAMPLE", "0", sh_sample(0.5e-6))
    t.cap("CL", "OUT", "0", "10p")
    t.res("RL", "OUT", "0", "10k")
    t.dut("ana_sh", "x1", {"VDD": "VDD", "VIN": "VIN", "SAMPLE": "SAMPLE", "IBIAS": "IBIAS", "OUT": "OUT", "VSS": "0"})
    t.code("s1", ".tran 2n 15u\n.save all")
    t.write()
    tran = {"type": "tran", "step": "2n", "stop": "15u"}
    items = [
        ("v1", "held OUT - 1.5 V (acquired 0.5 -> 1.5, read at 5.9 us)", dict(measure="e1", analysis=tran,
         meas=".meas tran e1 FIND par('v(OUT)-1.5') AT=5.9u")),
        ("v2", "held OUT - 0.5 V (acquired 1.5 -> 0.5, read at 11.9 us)", dict(measure="e2", analysis=tran,
         meas=".meas tran e2 FIND par('v(OUT)-0.5') AT=11.9u")),
        ("v3", "hold node - 1.5 V at the SAMPLE fall (2nd)", dict(measure="h1", analysis=tran,
         meas=".meas tran h1 FIND par('v(x1.hold)-1.5') WHEN v(SAMPLE)=0.9 FALL=2")),
        ("v4", "hold node - 0.5 V at the SAMPLE fall (3rd)", dict(measure="h2", analysis=tran,
         meas=".meas tran h2 FIND par('v(x1.hold)-0.5') WHEN v(SAMPLE)=0.9 FALL=3")),
        ("v5", "OUT - 1.5 V at the SAMPLE fall (buffer tracking)", dict(measure="o1", analysis=tran,
         meas=".meas tran o1 FIND par('v(OUT)-1.5') WHEN v(SAMPLE)=0.9 FALL=2")),
        ("v6", "OUT - 0.5 V at the SAMPLE fall (3rd)", dict(measure="o2", analysis=tran,
         meas=".meas tran o2 FIND par('v(OUT)-0.5') WHEN v(SAMPLE)=0.9 FALL=3")),
        ("v7", "droop holding 1.5 V with VIN 0.5 V (6.4 -> 8.9 us)", dict(measure="d1", analysis=tran,
         meas=[".meas tran d1a FIND v(OUT) AT=6.4u", ".meas tran d1b FIND v(OUT) AT=8.9u", ".meas tran d1 param='d1b-d1a'"])),
        ("v8", "droop holding 0.5 V with VIN 1.5 V (12.4 -> 14.9 us)", dict(measure="d2", analysis=tran,
         meas=[".meas tran d2a FIND v(OUT) AT=12.4u", ".meas tran d2b FIND v(OUT) AT=14.9u", ".meas tran d2 param='d2b-d2a'"])),
        ("v9", "acquisition error of the hold node, just before SAMPLE falls (acquired 1.5 V)", dict(measure="hb1-1.5",
         analysis=tran, meas=".meas tran hb1 FIND v(x1.hold) WHEN v(SAMPLE)=1.79 FALL=2")),
        ("v10", "acquisition error of the hold node, just before SAMPLE falls (acquired 0.5 V)", dict(measure="hb2-0.5",
         analysis=tran, meas=".meas tran hb2 FIND v(x1.hold) WHEN v(SAMPLE)=1.79 FALL=3")),
        ("v11", "pedestal on the hold node at 1.5 V (hold at 5.9 us minus just before SAMPLE falls)", dict(
         measure="ha1-hb1", analysis=tran, meas=[".meas tran hb1 FIND v(x1.hold) WHEN v(SAMPLE)=1.79 FALL=2",
                                                 ".meas tran ha1 FIND v(x1.hold) AT=5.9u"])),
        ("v12", "pedestal on the hold node at 0.5 V", dict(
         measure="ha2-hb2", analysis=tran, meas=[".meas tran hb2 FIND v(x1.hold) WHEN v(SAMPLE)=1.79 FALL=3",
                                                 ".meas tran ha2 FIND v(x1.hold) AT=11.9u"])),
        ("v13", "buffer error in hold at 1.5 V: OUT - hold at 5.9 us", dict(measure="bo1", analysis=tran,
         meas=".meas tran bo1 FIND par('v(OUT)-v(x1.hold)') AT=5.9u")),
        ("v14", "buffer error in hold at 0.5 V: OUT - hold at 11.9 us", dict(measure="bo2", analysis=tran,
         meas=".meas tran bo2 FIND par('v(OUT)-v(x1.hold)') AT=11.9u")),
    ]
    intent(cell, "vrf-logicsw: ana_sh full-scale acquisition", items)


if __name__ == "__main__":
    for f in (gen_level_up, gen_level_down, gen_amux4, gen_strongarm, gen_hyst, gen_sh):
        f()
        print("wrote", f.__name__)
