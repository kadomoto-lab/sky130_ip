"""Integration items for the sky130_ana_ip / sky130_dig_ip cells (0.3.0).

Adds to the real cells' intents:
  - a stand-in declaration (id xs1, kind context, rule {type: stand_in, cell, accuracy}) for every analog cell with
    a behavioural <cell>_beh (scripts/gen_standins.py), its accuracy from the spec-by-spec comparison (check_specs at
    tt, once real and once with substitute {<cell>: <cell>_beh});
  - integration constraints (ids ci1.., kind constraint, rule {type: integration, ports: [...]}) with the numbers an
    integrator needs and where they come from (mostly the sky130_soc tape-out-ready examples).

Idempotent: items are matched by id; an existing item keeps its uid and is replaced in place, others are appended.
Items with source.by agent:integration that are no longer listed here are removed. Rerun after any gen_* generator
that rewrites an intent:  UNDINE_SRC=~/undine/pubJ ~/bin/upy scripts/gen_integration.py
"""
import os
import re
import sys
from pathlib import Path

import yaml

sys.path.insert(0, os.path.join(os.environ.get("UNDINE_SRC", os.path.expanduser("~/undine/pubJ")), "server"))
from undine.design import intent  # noqa: E402

ROOT = Path(__file__).resolve().parent.parent
ANA = "sky130_ana_ip"
DIG = "sky130_dig_ip"
BY = "agent:integration"

DIODE = ("sky130_fd_pr diode_2 (sky130_fd_sc_hd__diode_2 antenna cells) carries a broken SPICE model in this PDK: "
         "area 4.347e11 / pj 2.64e6 where 0.4347 / 2.64 are meant (um with scale 1u), so a post-layout netlist with "
         "one on a net conducts ~0.86 mA at 0.27 V forward and pulls the node (the SAR VCM went to 0.47 V in "
         "sky130_soc). The real junction leaks ~43 pA at 0.5 V reverse, 125 C.")
DIODE_WHY = ("Found in sky130_soc post-layout runs; a top that lets the digital flow put antenna diodes on analog "
             "nets, or extracts a macro that has them (dig_clk_div 4, dig_ram_sp 201), must patch the model or "
             "simulate without them.")

STANDINS = {
    "ana_tgate": "tt check_specs 2/2 real and stand-in. Ron 590 vs 584 Ohm (+1 %); off leakage fitted at -40/27/125 C "
                 "(3.4 pA / 1.0 nA / 0.24 uA at 1.8 V). No charge injection, no corner or VDD dependence.",
    "ana_pfd": "6/6 both. UP-DN width at 1 ns / 50 ps / 8 ns errors: 1.000 vs 1.009 ns, 50 vs 56.8 ps, 8.00 vs 7.98 ns; "
               "reset pulse 231 vs 229 ps. Ideal edges, tt only. Always powers up with UP = DN = 0 (flip-flops ic=0); the real "
               "cell can power up latched, so check the flush (ci1) with the real ana_pfd. Static phase offset and VCTRL ripple are not reproduced in a loop (PLL top 4 vs 50 ps): judge them with the real cells.",
    "ana_cp": "9/9 both. UP/DN 19.7 vs 19.68/19.81 uA; compliance 0.990 vs 0.990/0.991. Fixed 0.97 % mismatch (real "
              "1.6 % at 27 C, 5.2 % at 125 C), no charge sharing (net charge ~0 vs 1.2 fC), leakage 0.09 vs 5 pA. "
              "Static phase offset and VCTRL ripple are not reproduced in a loop (PLL top 4 vs 50 ps): judge them with the real cells.",
    "ana_vco_cs": "7/7 both. f(0.6 V) 61.0 vs 60.9 MHz at 27 C, within 3.1 % over -40..125 C and at 1.6 V; Kvco 347.0 vs "
                  "347.1 MHz/V; Idd 100.6 vs 99.9 uA. No supply pushing (0 vs 5.2 %/100 mV); start-up 114-126 vs "
                  "139-140 ns.",
    "ana_ibias_bmr": "9/9 both. IOUT_N0 8.53 vs 8.47 uA (+0.7 %), -40/125 C 6.87/10.78 vs 6.82/10.71 uA; VDD 1.6->2.0 V "
                     "change 3.24/3.64 % vs 3.25/3.33 % (N/P); start-up within 5.4 %; Idd 33.9 vs 34.2 uA. Real "
                     "diode-connected output devices, so VBN/VBP DC levels match.",
    "ana_comp_strongarm": "9/9 both. Decision time 367/275 ps vs 367/281 ps at 1 mV (rise/fall); no overdrive or CM "
                          "dependence (10 mV: 367 vs 317 ps; CM 0.85 V: 367 vs 409 ps). Fixed 80 uV offset, no noise or "
                          "kickback; power 28.8 vs 25.4 uW.",
    "ana_cdac8": "11/11 both. LSB 7.026 vs 7.039 mV; track 6.84 vs 6.74 ns; sample Ron 122/150/191 vs 114/150/195 Ohm; "
                 "pedestal 1.41 vs 1.43 mV with no VIN dependence; settling 0.1 vs 0.85 ns. SAR ENOB 7.81-7.85 vs "
                 "7.80-7.84 (real comparator).",
    "ana_bgr": "11/14 (s10, s13, s14 measure amplifier nodes the stand-in lacks), 14/14 real. VREF 1.149 vs 1.149 V, "
               "TC 12.34 vs 12.34 ppm/C, PSRR 10 Hz / 100 kHz -58.5/-50.3 vs -60.4/-50.9 dB; start-up 6.85 vs "
               "7.31 us; Idd 16.7 vs 16.66 uA. No start-up overshoot, no mismatch.",
    "ana_por": "12/12 both. Release 1.446 vs 1.446 V; brown-out 1.283 vs 1.281 V; release delay 12.5/12.9 vs "
               "12.7/12.8 us (10 us / 100 ns ramp); Idd 4.0 vs 4.2 uA; power-cycle pulse 10.1 vs 7.8 us.",
    "ana_ring_osc": "6/6 both. f 417.2 vs 417.1 MHz (27 C), 446.9 vs 446.8 MHz (-40 C); duty 55.3 vs 56.0 %; Idd 155 vs "
                    "151 uA; off current 1.3 nA. Ideal edges, no jitter.",
    "ana_relax_osc": "10/10 both. f 2.001 vs 2.000 MHz, VDD 1.6/2.0 V within 0.6 %; duty 50.06 vs 50.12 %; Idd 19.6 vs "
                     "22.5 uA (worst); supply-ripple frequency change 3.08 vs 2.30 %. RT/CT are instances: vary "
                     "ana_relax_osc_beh/RT.value / CT.value for the R/C spread.",
    "ana_ldo": "24/24 both. VOUT 1.807 vs 1.810 V; line 3.45 vs 4.27 mV/V; load step 106 vs 142/147 mV; Iq 242.1 vs "
               "242.5 uA; Isc 52.6 vs 53.7 mA; limit 45 vs 37 mA. Loop more damped than real (PM 96 vs 75 deg, GM 43 "
               "vs 15 dB): do not use it to judge LDO stability. Start-up 19.1 vs 16.1 us; supply gain not modelled.",
}

# (strength, ports, text, reason)
CONSTRAINTS = {
    "ana_pfd": [
        ("must", ["REF", "FB", "UP", "DN"],
         "ana_pfd has no reset. Before using UP/DN after power-up, a reset, or opening a loop that had not locked, "
         "flush it with one REF and one FB edge together (skew within +-400 ps, e.g. both through OR gates driven by "
         "one pulse), or close the loop and wait for lock before opening it. Without this, UP or DN can stay "
         "latched. Phase errors close to +-2 pi that fall inside the reset pulse (0.32..0.59 ns over corners) are "
         "lost; there is no dead zone for small errors (50 ps lead -> 50 ps).",
         "sky130_soc soc_tt_pll (B1 review problem 1): without the paired flush (pll_glue_beh_nopair) a latched PFD left "
         "VCTRL 0.22 V off and the measured Kvco 38 % low (201 vs 326.5 MHz/V); with it, tb_pll_pfd_flush (job "
         "20261205-085726-0009) ends with UP = DN = 0 from the states 0 / UP / DN for any skew within +-400 ps. "
         "Reset pulse and 50 ps lead: ana_pfd s2/s4."),
    ],
    "ana_cp": [
        ("should", ["OUT", "UP", "DN"],
         "Budget the residual charge-pump error in the loop: net charge 1.2-1.3 fC per locked cycle, UP/DN mismatch "
         "1.6 % (tt 27 C) .. 5.2 % (125 C), 6.4 % post-layout (ff 125 C); static phase offset tens of ps (15-92 ps "
         "schematic, 204 ps post-layout ss -40 C). Keep VOUT within 0.5..1.3 V (compliance >= 90 % at 0.4/1.4 V).",
         "ana_cp specs s3/s6/s7 (check_specs tt); sky130_soc soc_tt_pll tile schematic and post-layout runs."),
        ("must", ["IBIAS"],
         "Feed IBIAS with a 10 uA sink-side reference (ana_ibias_bmr IOUT_P0 or an equal mirror); the pin sits at "
         "~0.85 V at 10 uA. Output current is ~1.97 x IBIAS.",
         "ana_cp intent and stand-in fit (IBIAS diode 111e-6*(V-0.55)^2)."),
    ],
    "ana_vco_cs": [
        ("should", ["VCTRL", "OUT"],
         "Design the loop for Kvco 196..376 MHz/V, not the 347 MHz/V tt schematic value: 242 (ss -40 C) .. 376 (ff "
         "27 C) MHz/V schematic, 271 tt / 196 ss -40 C / 309 ff 27 C post-layout; supply pushing up to 5 % per "
         "100 mV, so give VDD its own clean supply.",
         "ana_vco_cs s3/s5; sky130_soc tb_pll_vco corner sweep and the soc_tt_pll post-layout tile."),
    ],
    "ana_ibias_bmr": [
        ("should", ["IOUT_N0", "IOUT_N1", "IOUT_P0", "IOUT_P1", "VBN", "VBP"],
         "Size downstream blocks for 0.65..1.75 x the nominal 8.5 uA (5.4..14.8 uA): MOS corners give 6.8..11.3 uA, "
         "the poly resistor spread (not in the corners) adds the rest; mismatch sigma 4.9 %. It starts only above "
         "VDD ~1.35 V. VBN ~0.72 V / VBP ~0.52 V below VDD are gate-only taps: no DC load.",
         "ana_ibias_bmr s1-s3/s9 and the sky130_soc power tile runs."),
    ],
    "ana_tgate": [
        ("should", ["A", "B", "EN"],
         "Off leakage with 1.8 V across at 125 C: 0.24 uA tt schematic, 1.22 uA ff and 2.5 uA fs post-layout (the "
         "stand-in models the tt 0.24 uA, so a top run with it is optimistic): for a high-impedance node (loop filter, held sample) use a T-switch (two series gates, middle node tied to a fixed level) "
         "instead of one gate.",
         "sky130_soc soc_tt_pll: a single gate on the loop-filter tap gave 4.6 / 7.7 ns phase offset at 125 C; the "
         "T-switch brought it to <= 93 ps."),
        ("should", ["A", "B"], DIODE, DIODE_WHY),
    ],
    "ana_cdac8": [
        ("must", ["VIN"],
         "Drive VIN from a low impedance or put >= 5 pF on it: with a 500 Ohm source the sampling kick pulls the VIN "
         "pin itself below ground, to -0.110 V at tt (-0.25 V at ss -40 C) at the start of each later conversion and "
         "to -0.70 V (-0.82 V at ss -40 C) at the first, which forward-biases the sample switch junction (spec s13 "
         "asks > -0.3 V). The codes stay within 1 LSB DC error; discard the first code after enable (bootstrap not "
         "yet charged). Gain error from the pedestal is +0.21 % / -2.1 mV.",
         "sky130_soc soc_tt_sar run 20261205-055258-000b (A1 SAR fix report); ana_cdac8 s13."),
        ("should", ["SAMPLE"],
         "Hold SAMPLE high >= 5 ns before each conversion (track 6.7 ns to 1 mV at tt, 30 ns spec) and keep the "
         "bootstrap off between conversions.",
         "ana_cdac8 s5/s8."),
        ("should", ["D0", "D1", "D2", "D3", "D4", "D5", "D6", "D7", "TOP", "VREFP", "VREFN"],
         "Pins: D0..D7 on the bottom edge, TOP on met4, VREFP / VREFN on met3; sky130_soc places the macro R90 in "
         "the SAR tile so TOP meets the comparator INP directly. Keep TOP short and shielded (floating ~5.1 pF).",
         "ana_cdac8 layout and the sky130_soc soc_tt_sar floorplan."),
    ],
    "ana_comp_strongarm": [
        ("should", ["INP", "INN", "CLK"],
         "Budget the in-situ threshold, not the 80 uV schematic offset: +3.1 mV (+2.0..+3.8, history-dependent) "
         "with a floating 5.1 pF CDAC top plate, which dips 1-10 mV at the strobe; mismatch sigma 4.2-4.6 mV. Keep "
         "the input common mode within 0.85..1.2 V.",
         "sky130_soc soc_tt_sar transient runs; ana_comp_strongarm s6-s9."),
        ("should", ["INN", "INP"], DIODE, DIODE_WHY),
    ],
    "ana_bgr": [
        ("should", ["VREF"],
         "VREF has ~100 kOhm output resistance: buffer it before any DC load and keep the wiring away from "
         "switching nets; untrimmed spread is +-23 mV (mismatch) around 1.149 V, and it overshoots during start-up.",
         "ana_bgr s9/s7; the sky130_soc power tile (tb_ana_power_sys sys_vmx: 1.856 V LDO peak at start-up)."),
    ],
    "ana_ldo": [
        ("must", ["VOUT", "VSENSE"],
         "Load capacitance 0.47..2.2 nF on VOUT (stability only verified in that range); connect VSENSE to VOUT at "
         "the load.",
         "ana_ldo s4-s4d (phase margin over 45 deg, gain margin over 8 dB at the range ends)."),
        ("must", ["IBIAS", "VREF"],
         "IBIAS 3..9 uA (5 uA nominal, e.g. one ana_ibias_bmr output); VREF from ana_bgr (1.15 V). Without bias the "
         "output stays off (< 0.1 V).",
         "ana_ldo s8/s12/s13 and the stand-in fit."),
    ],
    "ana_por": [
        ("should", ["RST_N"],
         "Release threshold 1.38..1.54 V, delay 9.5..13 us over corners; RST_N drives ~1 kOhm: buffer it before a "
         "large reset net, and keep the digital reset synchronised (dig_reset_sync).",
         "ana_por s1/s6/s7 corner runs; sky130_soc Caravel MCU reset tree."),
    ],
    "ana_relax_osc": [
        ("should", ["CLK"],
         "Frequency follows the poly resistor and MIM capacitor: expect -22 / +30 % around 2 MHz, so trim or "
         "measure it before using it as a time base.",
         "ana_relax_osc corner runs (R/C spread not in the MOS corners)."),
        ("should", [],
         "Tiny Tapeout's FEOL deck still flags 2 MR_licon.CON.xx in this layout: the square poly contacts of a dummy "
         "resistor strip inside urpm, lower left corners at (0.145, 20.665) and (0.145, 52.865) um. A tile with this "
         "cell fails that precheck until these contacts are redrawn (the resistor PCell uses 0.19 x 2.0 um bars). KLayout "
         "and Magic DRC with the PDK decks are clean.",
         "ana_relax_osc.oas under the Tiny Tapeout FEOL deck (sky130A_mr.drc)."),
    ],
    "dig_ram_sp": [
        ("must", ["clk", "addr", "wdata", "we", "be", "cs", "rdata"],
         "Time the macro per corner: clk->rdata 2.1 ns (ff) .. 5.7 ns (ss); inputs need hold 1.17 / 1.78 / 3.27 ns "
         "(ff / tt / ss) after clk. It is a flop RAM: 878.19 x 888.91 um (0.78 mm2), 120,316 instances, 42 mW at a "
         "20 ns clock.",
         "sky130_soc cf_sta_macros.sh STA per corner on its re-hardened copy (same RTL); hardening jobs 20261205-011632-0007 / 20261205-022713-0007."),
        ("should", ["clk", "addr", "wdata", "rdata"],
         "The package macro has its pins where the intent puts them (clk, cs, we, be, addr, wdata on W, rdata on E). "
         "To put them elsewhere, harden it again with a pin-order file (sky130_soc did, all pins on S, so its LEF "
         "differs from this one). Rename the GDS cells on import (they clash with other macros' cell names). It "
         "holds 201 diode_2 antenna cells: see the diode constraint.",
         "Package hardening run 20261129-132437-0001 (cs-f391ec) LEF; sky130_soc Caravel MCU integration "
         "(flows/dig_ram_sp.pin_order.cfg, C1 build report)."),
        ("should", ["clk"], DIODE, DIODE_WHY),
    ],
    "dig_reset_sync": [
        ("should", ["rst_n", "rst_n_out"],
         "Verilator lint (Undine lint_rtl) reports SYNCASYNCNET on the `sr` shift chain (dig_reset_sync.sv line 14) "
         "in every top that contains it, because the vector is both reset asynchronously and used as data; it is a "
         "false positive for a reset synchroniser: waive it in the top. The package-side fix (split `sr` into "
         "separate registers) is planned, not done in 0.3.0.",
         "sky130_soc Caravel MCU lint of cf_mcu_core, user_project_wrapper and tb_cf_mcu_soc (C1 build and fix "
         "reports); lint_rtl dig_soc_top in this package."),
    ],
    "dig_clk_div": [
        ("should", ["clk", "rst_n", "en"] + [f"div[{i}]" for i in range(15, -1, -1)],
         "The hardened macro has its W-edge met3 pins at 4.08 um pitch (clk y 3.06, rst_n 7.14, en 11.22, div[0] "
         "15.3 .. div[15] 76.5 um); route them at least 3.68 um apart (LibreLane min distance). div < 2 acts as 2 "
         "and div is taken once per output period. It holds 4 diode_2 cells (see the diode constraint).",
         "sky130_soc soc_tt_pll / Caravel integration."),
        ("should", ["clk_out"], DIODE, DIODE_WHY),
    ],
    "dig_sar_ctrl": [
        ("must", ["cmp", "clk", "sample"],
         "It samples cmp on the rising clk edge: strobe the comparator with the inverted clock (ana_comp_strongarm "
         "CLK = ~clk) so the decision is ready. Reset / idle hold sample = 0, and dac sits at 0x00 until "
         "the first start (the first trial code, midscale 0x80, appears with sample = 1), so the bottom plates see "
         "code 0 before the first conversion.",
         "sky130_soc soc_tt_sar (ana_cdac8 + ana_comp_strongarm + dig_sar_ctrl)."),
    ],
}


class _NoAlias(yaml.SafeDumper):
    def ignore_aliases(self, data):
        return True


def items_for(cell: str) -> list[dict]:
    out = []
    lib = ANA if cell.startswith("ana_") else DIG
    if cell in STANDINS:
        out.append({"id": "xs1", "kind": "context",
                    "text": f"Behavioural stand-in for tops: {lib}/{cell}_beh, same pins in the same order. Use "
                            f"substitute {{{lib}/{cell}: {lib}/{cell}_beh}} in check_specs / run_simulation / sweep.",
                    "rule": {"type": "stand_in", "cell": f"{lib}/{cell}_beh", "accuracy": STANDINS[cell]},
                    "source": {"by": BY}})
    for n, (strength, ports, text, reason) in enumerate(CONSTRAINTS.get(cell, []), 1):
        out.append({"id": f"ci{n}", "kind": "constraint", "strength": strength, "text": text,
                    "rule": {"type": "integration", "ports": ports}, "reason": reason, "source": {"by": BY}})
    return out


def _blocks(lines: list[str]) -> list[list[str]]:
    """The top-level item blocks of an `items:` section (each starts with '- ' at column 0)."""
    out: list[list[str]] = []
    for ln in lines:
        if ln.startswith("- "):
            out.append([ln])
        elif out:
            out[-1].append(ln)
    return out


def apply(cell: str) -> bool:
    """Rewrite only the integration items, as text, so the rest of the file keeps its generator's layout."""
    lib = ANA if cell.startswith("ana_") else DIG
    path = ROOT / "libs" / lib / cell / f"{cell}.intent.yaml"
    before = path.read_text()
    lines = before.splitlines()
    top = [i for i, ln in enumerate(lines) if ln and not ln[0].isspace() and not ln.startswith(("- ", "#"))]
    if "items:" in lines:
        a = lines.index("items:")
        b = next((i for i in top if i > a), len(lines))
    else:
        a = next((i for i in top if lines[i].startswith("views:")), len(lines))
        lines[a:a] = ["items:"]
        b = a + 1
    head, body, tail = lines[:a + 1], lines[a + 1:b], lines[b:]
    blocks = _blocks(body)
    keep, uids = [], {}
    for bl in blocks:
        text = "\n".join(bl)
        mine = re.search(r"^ {4}by: " + re.escape(BY) + r"\s*$", text, re.M)
        if mine:
            hit = re.match(r"- id: (\S+)", bl[0])
            uid = re.search(r"^ {2}uid: (\S+)", text, re.M)
            if hit and uid:
                uids[hit.group(1)] = uid.group(1)
        else:
            keep.append(bl)
    want = items_for(cell)
    for it in want:
        it["uid"] = uids.get(it["id"]) or intent.new_uid()
    added = yaml.dump(want, Dumper=_NoAlias, sort_keys=False, width=118, allow_unicode=True).splitlines() if want else []
    text = "\n".join(head + [ln for bl in keep for ln in bl] + added + tail) + "\n"
    model = intent.load_text(text) if hasattr(intent, "load_text") else intent.normalize(yaml.safe_load(text))
    ids = [it["id"] for it in model["items"]]
    assert all(it["id"] in ids for it in want), cell
    if text == before:
        return False
    path.write_text(text)
    return True


# example tops: copies of the system testbenches whose intent makes the runs use the stand-ins by default
EXAMPLES = {
    "tb_ana_pll_sys": ["ana_pfd", "ana_cp", "ana_vco_cs"],
    "tb_ana_sar8_sys": ["ana_cdac8", "ana_comp_strongarm"],
    "tb_ana_power_sys": ["ana_bgr", "ana_ibias_bmr", "ana_ldo", "ana_por"],
}


def _renamed(v, old: str, new: str):
    """`v` with the keys that name instances of testbench `old` (conditions: "<tb>/<inst>.<prop>") renamed to `new`."""
    if isinstance(v, dict):
        return {(new + k[len(old):] if isinstance(k, str) and k.startswith(old + "/") else k): _renamed(x, old, new)
                for k, x in v.items()}
    if isinstance(v, list):
        return [_renamed(x, old, new) for x in v]
    return v


def example(tb: str) -> bool:
    lib = ROOT / "libs" / ANA
    new = f"{tb}_beh"
    (lib / new).mkdir(exist_ok=True)
    changed = False
    sch = (lib / tb / f"{tb}.sch").read_text()
    dst = lib / new / f"{new}.sch"
    if not dst.is_file() or dst.read_text() != sch:
        dst.write_text(sch)
        changed = True
    src = intent.load(lib / tb / f"{tb}.intent.yaml")
    cells = {f"{ANA}/{c}": f"{ANA}/{c}_beh" for c in EXAMPLES[tb]}
    m = intent.empty()
    m["notes"] = (f"Example top with behavioural stand-ins: a copy of {tb} (same schematic) whose intent substitutes "
                  f"{', '.join(c + '_beh' for c in EXAMPLES[tb])} for the transistor-level cells in every run of it "
                  f"(constraint c1, rule type substitute). Compare with {tb} to see what the stand-ins change; in a run, "
                  f"substitute {{{ANA}/<cell>: null}} netlists that cell as itself again. "
                  f"Written by scripts/gen_integration.py.")
    specs = []
    for it in src["items"]:
        if it.get("kind") == "spec" and (it.get("spec") or {}).get("testbench") == tb:
            it = {k: v for k, v in it.items() if k != "uid"}
            it["spec"] = {**_renamed(it["spec"], tb, new), "testbench": new}
            specs.append(it)
    old = intent.load(lib / new / f"{new}.intent.yaml")
    olduid = {it["id"]: it.get("uid") for it in old["items"]}
    m["items"] = [{"id": "c1", "kind": "constraint", "strength": "must",
                   "text": "Netlist the analog blocks as their behavioural stand-ins.",
                   "rule": {"type": "substitute", "cells": cells},
                   "reason": "Fast top-level runs (see the sky130_ana_ip README, Integrating this library).",
                   "source": {"by": BY}}] + specs
    for it in m["items"]:
        it["uid"] = olduid.get(it["id"]) or intent.new_uid()
    text = intent.dump(m)
    p = lib / new / f"{new}.intent.yaml"
    if not p.is_file() or p.read_text() != text:
        p.write_text(text)
        changed = True
    return changed


if __name__ == "__main__":
    cells = sys.argv[1:] or sorted(set(STANDINS) | set(CONSTRAINTS))
    for c in cells:
        print(c, "updated" if apply(c) else "unchanged")
    if not sys.argv[1:]:
        for tb in EXAMPLES:
            print(tb + "_beh", "updated" if example(tb) else "unchanged")
