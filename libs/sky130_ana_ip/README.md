# sky130_ana_ip

Analog building blocks for SKY130A at 1.8 V, plus 3.3 V level shifters and a 3.3 V to 1.8 V LDO. The package has
references (bandgap, PTAT sensor, reference divider), bias generation and distribution, three OTAs and a unity-gain
buffer, three comparators, switches and a 4:1 mux, level shifters, a POR, three oscillators, PLL blocks (PFD, charge
pump, VCO), two 8-bit DACs (R-2R and a SAR capacitor DAC) and a sample-and-hold.

Each of the 28 `ana_*` cells is a folder, `<cell>/`, that holds:

- a schematic (`.sch`) and a symbol (`.sym`);
- a DRC- and LVS-clean layout (`.oas`): KLayout DRC, Magic DRC, KLayout LVS and Netgen LVS all
  pass on the top cell;
- a netlist description (`.netlist.yaml`);
- an intent file (`.intent.yaml`) with machine-checkable specs, which `check_specs` runs with the `tb_*` testbenches
  that the package also ships.

Twelve of them also have a behavioural stand-in, `<cell>_beh/` (a schematic of B sources and XSPICE primitives with
the real cell's pins), for fast top-level runs; see [section 4](#4-integrating-this-library).

| | |
|---|---|
| Package | `sky130_ana_ip` 0.3.0, Apache-2.0 |
| Changes since 0.3.0 | Fixes. Layouts: psdm kept off the poly gate contacts (Tiny Tapeout `MR_licon.SP.6`), the dummy resistor contacts of `ana_relax_osc` redrawn (`MR_licon.CON`), the inner `fb` label of `ana_ldo`, which made an extra pin, removed, and nsdm cut back off the p+ substrate taps of `ana_temp_sense` and `ana_ibias_mirror` (n/psd.8). Schematics: the `ana_bgr` capacitor plates and the `ana_vbuf` fingers match the layout, and `ana_relax_osc` has the layout's dummy resistor (`RDUM`, all terminals on VSS). The R / MIM corner testbenches `tb_ana_bgr_vrf_rc_*` run on any machine. Ports and symbols are unchanged |
| Changes in 0.3.0 | Integration-ready: behavioural stand-ins `<cell>_beh` for 12 cells (`ana_tgate`, `ana_pfd`, `ana_cp`, `ana_vco_cs`, `ana_ibias_bmr`, `ana_comp_strongarm`, `ana_cdac8`, `ana_bgr`, `ana_por`, `ana_ring_osc`, `ana_relax_osc`, `ana_ldo`), each declared in the real cell's intent (`xs1`, rule type `stand_in`) with its spec-by-spec agreement; integration constraints (rule type `integration`) with numbers from the sky130_soc tape-out-ready examples; example tops `tb_ana_pll_sys_beh`, `tb_ana_sar8_sys_beh`, `tb_ana_power_sys_beh`; section 4 of this README. The transistor-level cells, their layouts and specs are those of 0.2.0. Only additions and intent changes (pkg check requires a patch bump); released as a minor version to mark the new integration interface, together with `sky130_dig_ip` 0.3.0 |
| Changes in 0.2.0 | One folder per cell: each cell's files moved from the top of the library into its cell folder (`ana_bgr/ana_bgr.sch`, `.sym`, `.oas`, ...), as Undine's project format 4 arranges a library, and a schematic places a cell as `sky130_ana_ip/<cell>/<cell>.sym`. The cells themselves are those of 0.1.1. Needs an Undine with cell folders (project format 4); an older Undine installs 0.1.x only. A minor version, since in 0.x that is the breaking one |
| Changes in 0.1.1 | The first public release, from https://github.com/kadomoto-lab/sky130_ip and the default package index. The cells are those of 0.1.0; only the manifest's `repository` changed |
| PDK | SKY130A, primitives `sky130_fd_pr`. Drawn and checked on PDK commit `8afc8346a57f` (`8afc8346a57fe1ab7934ba5a6056ea8b43078e71`), the only commit the manifest accepts |
| Supplies | 1.8 V core (1.6..2.0 V for most cells). `ana_level_up` also uses VDDH 3.3 V, and `ana_ldo` runs from VIN 3.0..3.6 V |
| Temperature | Specs at -40 / 27 / 125 C where the intent lists those temperatures, otherwise at 27 C |
| Sibling package | `sky130_dig_ip` (digital `dig_*` cells, `libs/sky130_dig_ip` in the same repository). For example, `dig_sar_ctrl` drives `ana_cdac8` and `ana_comp_strongarm` |

---

## 1. Using the package

```sh
# from the Undine checkout (pixi environment)
# the repository holds two packages (sky130_ana_ip, sky130_dig_ip), so the release tag is <name>-v<version>
# from the default package index (kadomoto-lab/undine-index):
pixi run python -m undine pkg add <project> sky130_ana_ip
# or straight from git:
pixi run python -m undine lib add <project> sky130_ana_ip https://github.com/kadomoto-lab/sky130_ip.git --rev sky130_ana_ip-v0.3.0 --subdir libs/sky130_ana_ip
```

Since 0.2.0 the package uses Undine's cell folders (one folder per cell, `<cell>/<cell>.sch`), so it needs an Undine with project
format 4; a project on an older Undine stays on 0.1.x (`pkg add <project> sky130_ana_ip@~0.1`, or
`--rev sky130_ana_ip-v0.1.1`).

To use a cell, place its symbol in your schematic by its folder path, `sky130_ana_ip/<cell>/<cell>.sym` (for example
`C {sky130_ana_ip/ana_ota_5t/ana_ota_5t.sym}`). In a layout, place the cell by name.
Undine copies the layout cell, and the `sky130_fd_pr__*` PCell variant cells it instantiates, into your library. The
package exports the 28 `ana_*` cells and the 12 `ana_*_beh` stand-ins (a schematic and a copy of the real cell's symbol, no
layout: use them through `substitute`, or place one directly). The other cells are installed but stay internal, and no symbol picker lists them:

- the `sky130_fd_pr__*` PCell variants and `pnp_bjt_*`, which the layouts use;
- the `tb_*` testbenches.

The testbenches are part of the package because the specs in `<cell>/<cell>.intent.yaml` name them. To re-check a cell in
your project, for example after a PDK move:

```sh
undine call check_specs lib=sky130_ana_ip cell=ana_bgr corners:='["tt","ss","ff"]'
undine call check_specs lib=sky130_ana_ip cell=ana_bgr extracted:='["sky130_ana_ip/ana_bgr"]'   # post-layout
```

The specs whose text says "judge with check_specs mismatch {runs: N}" are mismatch specs. A nominal run passes
them, and their real check is a Monte Carlo yield run (`mismatch:={"runs":40}`).

### Conventions

- **Symbols**: supplies on the top (VDD, VDDH, VIN) and ground on the bottom (VSS). Inputs on the left (W), outputs
  on the right (E). Port names are upper case.
- **Layouts**: VDD rail along the top edge and VSS rail along the bottom edge, both full-width met1 in most cells.
  Signal pins sit at the cell edge on the side the symbol gives, so cells tile in a top level. Exceptions are listed
  in the table and under Limitations.
- **Port labels**: one label per port, on the port's net, using the `li1.label`, `met1.label` or `met2.label`
  purposes (datatype 5). Most supplies use met1 and most signals use met2. Pins on other layers:
  - `ana_level_up` OUT and `ana_sh` VIN on met3.label;
  - `ana_cdac8` VREFP / VREFN on met3.label and TOP on met4.label;
  - `ana_schmitt` IN and `ana_ring_osc` EN on li1;
  - `ana_bgr_amp` VDD on an li1 label on the n-tap ring, under the met1 rail.
- **Taps**: the device PCells are drawn without a bulk (`bulk none`). The top cell supplies every body tie through
  tap rows or guard rings: Magic latch-up rules are clean on every top cell, and LVS checks the bulk terminals.
- **Bias currents**: an `IBIAS` / `IBN` pin takes a current *sunk into* the cell (10 uA unless noted), as from a pMOS
  source such as `ana_ibias_bmr` IOUT_P0 or `ana_ibias_mirror` IOUT_P0/P1. `ana_ldo` IBIAS takes 5 uA (3..9 uA works).
- **Corners**: `tt / ss / ff` (and `sf / fs` where the intent lists them) vary the MOSFETs only (see Limitations).

---

## 2. Cells

"Post-layout worst" is the worst value over the corners and temperatures listed in each spec. Specs with no
temperatures are run at 27 C; where a cell was also simulated at -40 / 125 C (`ana_ota_fc`, `ana_ota_miller`, `ana_pfd`, `ana_vbuf`), the row gives
the worst over those temperatures too, with the point named. The values come from `check_specs` on the extracted
layout, in the final verification round of each cell. The Ext column gives the extraction used: RC, C (capacitance
only), or RC with `res_nets` (see Limitations). Sizes are the layout bounding box in um (W x H).
Every cell meets every spec, both on the schematic and post-layout.

| Cell | Function | Ports | Key specs: limit -> post-layout worst | Ext | Size (um) |
|---|---|---|---|---|---|
| `ana_amux4` | 4:1 analog mux, LVT transmission gates, SEL decoder with break-before-make, EN | VDD, VSS, IN0..IN3, SEL0, SEL1, EN, OUT | Ron <= 1 k (1.1 k at -40 C) -> 1075.5 Ohm (ss -40 C); off-channel leakage <= 8 uA at 125 C -> 3.62 uA (ff); SEL settle <= 10 ns -> 3.59 ns; BBM charge +-20 fC -> 5.6 fC; BBM interval >= 10 ps -> 305 ps | RC | 32.2 x 43.5 |
| `ana_bgr` | Bandgap reference, ~1.15 V | VDD, VSS, VREF | VREF 1.12..1.18 V -> 1.1434 V; TC < 60 ppm/C -> 23.98; line < 5 mV/V (12 at 125 C) -> 1.40 (27 C), 3.675 (125 C); PSRR 100 kHz <= -20 dB -> -36.8 dB; start-up < 60 us -> 7.72 us; Idd < 25 uA -> 16.8 uA; mismatch (40 runs, tt/ss/ff) VREF >= 1.12 V -> 1.12285 V | C | 118.0 x 85.7 |
| `ana_bgr_amp` | Amplifier inside `ana_vref_div` (NMOS pair, lvt mirror load) | VDD, VSS, INP, INN, IBN, OUT | No specs of its own; `ana_vref_div` specs pass with its extracted layout | RC | 21.9 x 43.5 |
| `ana_cdac8` | 8-bit binary-weighted MIM C-DAC for a SAR ADC, top-plate sampling (255 x 3x3 um units, ~5.1 pF) | VDD, VSS, VREFP, VREFN, VIN, SAMPLE, D0..D7, TOP | LSB 6.8..7.25 mV -> 7.078 mV; carry DNL +-0.5 LSB -> -0.054; MSB settle <= 5 ns -> 1.81 ns; SAR system ENOB >= 7.3 -> 7.459 (ss 125 C, C ext.); sample Ron <= 600 Ohm -> 390 Ohm | RC (+C for ENOB) | 109.5 x 108.0 |
| `ana_comp_hyst` | Continuous-time comparator with ~20 mV built-in hysteresis | VDD, VSS, INP, INN, IBIAS, OUT | Hysteresis 10..30 mV -> 21.6..25.8 mV; centre +-5 mV -> < 0.02 mV; delay <= 20 ns -> 13.9 ns rise / 15.0 ns fall (ss); Idd <= 60 uA -> ~44 uA. Post-layout at 27 C only | C (also RC) | 17.5 x 30.9 |
| `ana_comp_strongarm` | Clocked StrongARM latch comparator with NOR SR latch, input CM 0.85..1.2 V | VDD, VSS, CLK, INP, INN, OUTP, OUTN | Decision at 1 mV <= 1.2 ns -> 0.910 ns (ss); at 10 mV <= 0.8 ns -> 0.742 ns; at CM 0.85 V <= 1.2 ns -> 1.083 ns; power at 100 MHz <= 50 uW -> 34.3 uW. 27 C only | RC with res_nets | 26.1 x 17.5 |
| `ana_cp` | Current-steering charge pump, 20 uA, replica buffer (`ana_ota_5t`) | VDD, VSS, UP, DN, IBIAS, OUT | I_UP / I_DN 17..23 uA -> 18.48 / 18.20 uA; UP/DN mismatch <= 5 % (7 % at 125 C) -> 6.39 % (ff 125 C); net charge < 5 fC -> 3.73 fC; leakage < 1 nA -> 15.5 pA | C | 51.5 x 40.0 |
| `ana_dac_r2r8` | 8-bit R-2R voltage DAC (xhigh_po units), CMOS leg switches, unbuffered | VDD, VSS, VREFP, VREFN, D0..D7, OUT | INL +-0.25 LSB -> 0.139; DNL +-0.25 LSB -> 0.136; Zout 70..120 k -> 96.4 k; half-scale settle <= 1.5 us -> 600 ns; carry glitch into 100 fF <= 0.26 V -> 0.238 V; with 10 pF <= 7 mV -> 4.99 mV. 27 C only | RC with res_nets | 110.5 x 175.1 |
| `ana_ibias_bmr` | Self-biased beta-multiplier current reference, ~9 uA | VDD, VSS, VBN, VBP, IOUT_N0, IOUT_N1, IOUT_P0, IOUT_P1 | IOUT_N0 6..14 uA -> 7.98 uA (ff); over -40..125 C 4.5..18 uA -> up to 10.79 uA; VDD 1.6..2.0 V < 5 % -> 3.58 %; start-up < 30 us -> 8.28 us; Idd < 70 uA -> 34.1 uA; mismatch (40 runs, tt/ss/ff) -> 7.34 uA min | RC | 44.3 x 30.4 |
| `ana_ibias_mirror` | Wide-swing cascode bias distribution, 1x / 2x of IREF (10 uA in) | VDD, VSS, IREF, IOUT_N0, IOUT_N1, IOUT_P0, IOUT_P1 | NMOS outputs within 3 % -> 0.076 %; PMOS outputs within 4 % -> 1.39 %; Rout >= 20 MOhm -> 37.9 MOhm; compliance <= 2 % -> 0.79 % | C | 45.4 x 45.6 |
| `ana_ldo` | LDO 3.3 V -> 1.8 V, 0..10 mA, CL 0.47..2.2 nF external; soft start, bias-OK detector, current limit | VIN, VSS, VREF, IBIAS, VSENSE, VOUT | VOUT 1.78..1.82 V -> 1.8078 V; line < 8 mV/V -> 6.60; PM > 45 deg -> 54.85 deg; GM > 8 dB -> 11.18 dB; load-step peak <= 1.98 V -> 1.9725 V (ss 125 C); Iq < 300 uA -> 235 uA; short circuit 20..100 mA -> 57.6 mA; 24/24 specs met | RC | 205.0 x 163.0 |
| `ana_level_down` | Level shifter 3.3 V (or 1.8 V) logic -> 1.8 V logic | VDD, VSS, IN, OUT | Delay <= 1 ns -> 0.719 ns (ss); at VDD 1.6 V, input 3.63 V <= 1 ns -> 0.998 ns; static IDD <= 30 nA at 125 C -> 3.02 nA; OUT <= 1.95 V -> 1.9365 V | RC (VSS lumped) | 9.4 x 10.1 |
| `ana_level_up` | Level shifter 1.8 V -> 3.3 V (cross-coupled g5v0d10v5 latch) | VDD, VDDH, VSS, IN, OUT | Delay <= 1 ns -> 0.496 ns rise / 0.633 ns fall; at VDD 1.6 / VDDH 3.0 V <= 1 ns -> 0.748 ns; VOH >= 3.25 V -> 3.300 V; VDDH leakage <= 30 nA at 125 C -> 16.0 nA (sf) | RC | 23.2 x 14.0 |
| `ana_ota_5t` | Five-transistor OTA, 1 pF load | VDD, VSS, INP, INN, IBIAS, OUT | Gain >= 40 dB -> 42.0 dB; UGBW >= 15 MHz -> 26.97 MHz; PM >= 60 deg -> 65.4 deg; Idd <= 40 uA -> 29.3 uA; offset +-8 mV -> 2.3 mV (systematic). 27 C only | RC with res_nets (VSS lumped) | 25.8 x 40.0 |
| `ana_ota_fc` | Folded-cascode OTA, LVT pMOS input (input CM includes ground), 2 pF | VDD, VSS, INP, INN, IBIAS, OUT | Gain >= 60 dB -> 72.6 dB; UGF >= 10 MHz -> 13.53 MHz; PM >= 60 deg -> 71.7 deg; Idd <= 100 uA -> 85.3 uA; loop gain at VCM -0.1 V >= 55 dB -> 57.35 dB (ss 125 C); M1 margin >= 30 mV -> 41 mV (ss 125 C) | RC | 45.2 x 38.4 |
| `ana_ota_miller` | Two-stage Miller op-amp with power-down (EN), 5 pF | VDD, VSS, INP, INN, IBIAS, EN, OUT | Gain >= 60 dB -> 67.1 dB; UGB >= 10 MHz -> 10.46 MHz; PM (5 pF) >= 55 deg -> 56.3 deg (ff 125 C); Idd <= 160 uA -> 111.6 uA; EN = 0 current <= 100 nA -> 2.85 nA; 1 % settle <= 300 ns -> 93.8 ns | RC | 58.4 x 42.8 |
| `ana_pfd` | Tri-state phase-frequency detector, no dead zone | VDD, VSS, REF, FB, UP, DN | 1 ns lead 1 ns +-50 ps -> 1.0223 ns (ss -40 C); 50 ps lead 25..75 ps -> 71.1 ps (ss -40 C; 67.5 ps at 27 C); reset pulse 0.1..0.8 ns -> 0.318..0.590 ns; 8 ns lead 7.9..8.1 ns -> 7.910 ns (ss -40 C) | RC | 32.2 x 17.9 |
| `ana_por` | Power-on reset with brown-out, ~1.45 V release, ~11 us delay | VDD, VSS, RST_N | Release 1.35..1.6 V (27 C) -> 1.397 V; over temp 1.2..1.7 V -> 1.559 V; brown-out 1.1..1.5 V -> 1.363 V; delay 3..40 us -> 13.0 us; Idd < 5 uA -> 4.535 uA | C | 53.6 x 61.0 |
| `ana_relax_osc` | RC relaxation oscillator, 2 MHz target, EN | VDD, VSS, EN, CLK | f 1.8..2.2 MHz -> 1.832 MHz (ss); over temp 1.7..2.3 MHz -> 1.807 MHz; at VDD 1.6 / 2.0 V -> 1.762 MHz (ss -40 C); duty 45..55 % -> 50.26 %; Irun < 50 uA -> 24.4 uA; ripple spread < 5 % -> 2.10 % | RC | 64.5 x 57.5 |
| `ana_ring_osc` | Enable-able 7-stage ring oscillator, ~340 MHz | VDD, VSS, EN, OUT | f (27 C) tt 330..450 / ss 270..380 / ff 390..520 MHz -> 342.2 / 284.0 / 399.6 MHz; over temp 250..550 MHz -> 261.8..423.6 MHz; Irun < 300 uA -> 166.9 uA; Ioff < 100 nA -> 22 nA | RC | 24.3 x 7.3 |
| `ana_rosc_cmp` | Comparator inside `ana_relax_osc` | VDD, VSS, INP, INN, IBN, EN, OUT | Systematic offset +-5 mV -> -1.11 mV (ss -40 C); rise delay < 25 ns -> 24.48 ns (125 C); fall delay < 25 ns -> 18.05 ns | RC | 27.2 x 16.6 |
| `ana_schmitt` | CMOS Schmitt-trigger input buffer, non-inverting | VDD, VSS, IN, OUT | VT+ 0.95..1.35 V -> 1.191..1.214 V; VT- 0.45..0.85 V -> 0.602..0.661 V; hysteresis >= 0.25 V -> 0.530 V. 27 C only | C | 6.2 x 7.0 pitch (bbox 6.4 x 7.1) |
| `ana_sh` | Sample-and-hold: `ana_tgate` + ~2 pF MIM + `ana_vbuf`, 0.5..1.5 V | VDD, VSS, VIN, SAMPLE, IBIAS, OUT | Tracking <= 3 mV -> 0.141 mV; pedestal (1.2 V) +-2 mV -> -1.13 mV; droop <= 2 mV -> 0.968 mV; pedestal at 0.5 / 1.5 V +-2 mV -> -1.53 mV | RC (and C) | 82.0 x 42.5 |
| `ana_temp_sense` | PTAT temperature sensor with buffered output, ~2.06 mV/C | VDD, VSS, VPTAT | Slope 1.8..2.4 mV/C -> 2.064; VPTAT (27 C) 0.54..0.68 V -> 0.6253 V; linearity < 3 mV -> 0.635 mV; Idd < 40 uA -> 30.7 uA; Rout < 1 k -> 100 Ohm | C | 180.3 x 170.0 |
| `ana_tgate` | LVT CMOS transmission gate with EN inverter | VDD, VSS, A, EN, B | Ron <= 1 k (1.1 k at -40 C) -> 1065.5 Ohm (ss -40 C); off leakage <= 50 nA (3 uA at 125 C) -> 1.22 uA (ff 125 C) | RC | 15.5 x 7.6 |
| `ana_vbuf` | Unity-gain buffer (two-stage Miller follower), 10 k // 10 pF load | VDD, VSS, VIN, IBIAS, OUT | Offset +-3 mV -> 0.38 mV; 0.1 % settle < 1 us -> 217 ns; -3 dB BW >= 2 MHz -> 8.32 MHz; Iq <= 200 uA -> 129 uA; loop gain at 0.9 V >= 55 dB -> 57.05 dB (ff 125 C) | RC | 46.5 x 42.5 |
| `ana_vco_cs` | Current-starved 5-stage ring VCO, ~80..180 MHz | VDD, VSS, VCTRL, OUT | f(0.6 V) <= 110 MHz -> 76.8 MHz; f(1.6 V) >= 170 MHz -> 180.2 MHz (ss -40 C); Kvco 200..500 MHz/V -> 240 MHz/V; Idd <= 150 uA -> 115.9 uA; start-up <= 300 ns -> 187 ns | RC | 45.0 x 13.9 |
| `ana_vref_div` | Buffered reference fractions 3/4, 1/2, 1/4 of VREF | VDD, VSS, VREF, OUT75, OUT50, OUT25 | Tap error <= 0.5 % -> 0.203 %; OUT50 Rout < 130 k -> 127.98 k (tt -40 C); Idd < 40 uA -> 27.2 uA; settle < 10 us -> 0.60 us; mismatch (100 runs, tt) tap error 0.364 %, buffer offset 3.76 mV (limit 5) | RC with res_nets | 47.7 x 417.0 |

The full spec lists, with the exact conditions, are in `<cell>/<cell>.intent.yaml`. The design notes there give the
topology, the operating range and how to bias each cell.

---

## 3. Limitations

Read these before you use a cell in a chip.

### Verification coverage

- **Monte Carlo mismatch is run at tt only** for most cells. Post-layout Monte Carlo was run only for `ana_bgr` and
  `ana_ibias_bmr` (40 runs at tt/ss/ff), `ana_vref_div` (100 runs at tt), `ana_temp_sense` (100 runs at tt, by the
  author; the verifier checked s11..s13 nominally) and `ana_relax_osc` (see below). For the following cells the mismatch specs
  were checked only nominally post-layout, or only on the schematic:
  - the amplifier and comparator offsets (`ana_ota_5t`, `ana_ota_fc`, `ana_ota_miller`, `ana_vbuf`,
    `ana_comp_strongarm` (not re-run after its tail and latch were resized), `ana_rosc_cmp` s5);
  - `ana_cp` s9, `ana_ibias_mirror` s9/s10 and the `ana_dac_r2r8` INL/DNL yield.
- **Resistor, MIM and BJT models are not corner-varied.** The PDK's `tt / ss / ff / sf / fs` sections vary only the
  MOSFETs. Undine's `check_specs` offers only those corners, so every number in the table is for typical R and C.
  - Ratios are not affected to first order: the bandgap, the PTAT slope, LDO VOUT, the `ana_vref_div` taps, the POR
    threshold and the DAC linearity.
  - Absolute values that depend on a resistor or a MIM cap move by roughly +-20 % in silicon: the `ana_ibias_bmr`
    current (~0.65..1.75 x of nominal over the R sections), the `ana_relax_osc` frequency (-21 / +29 % with the
    model library's R / MIM corners), the POR delay, the `ana_vref_div` tap resistance (s6) and the `ana_dac_r2r8`
    output impedance.
  - The R / MIM corners were run with ngspice directly, outside `check_specs`, except the `rc_*` specs of
    `tb_ana_bgr_vrf_ramp` (`ana_bgr` vref and `ana_ibias_bmr` in0). Plan a trim where an absolute value matters.
- Some post-layout runs cover only part of the spec conditions:
  - 27 C only: `ana_comp_hyst`, `ana_comp_strongarm`, `ana_ota_5t`, `ana_schmitt` and `ana_dac_r2r8` (their
    specs list no other temperatures);
  - `ana_amux4` and `ana_tgate` post-layout leakage was run at tt/ss/ff only, not at sf / fs;
  - for some long transients (`ana_ldo`, `ana_vco_cs`, `ana_pfd`, `ana_sh` RC), the verifier reused the author's
    simulation runs on the identical extracted netlist instead of re-running them.

### Thin margins and known weak spots

- **`ana_tgate` Ron**: 1065.5 Ohm against 1100 Ohm at ss -40 C, a margin of 34.5 Ohm. The layout adds ~40 Ohm at
  every corner. **`ana_amux4`** uses the same switch and has 24 Ohm of margin (1075.5 Ohm). Any series routing in a
  top level eats into this.
- **`ana_dac_r2r8`**:
  - The major-carry glitch into 100 fF is 0.238 V against a 0.26 V limit (37 LSB). Add a deglitch capacitor
    (10 pF gives < 5 mV) or a buffer for glitch-sensitive loads.
  - The R-2R row has **no end dummies**: the edge units RT2 and RL7b see the guard ring.
  - The output is unbuffered (Zout ~96 kOhm, typical R).
  - The post-layout INL/DNL yield (Monte Carlo) has not been re-checked.
- **`ana_relax_osc`**:
  - The frequency sits low in its window: tt is ~1.85 MHz against 1.8..2.2 MHz (target 2.0 MHz). The worst cases
    are 1.832 MHz at ss (+32 kHz margin) and 1.762 MHz at VDD 1.6 V, ss -40 C (+62 kHz margin). This comes from the
    schematic, not from the layout.
  - Post-layout Monte Carlo of s10 (C extraction, tt 27 C, 150 seeds): 149 runs met, 1 gave no value (it did not
    oscillate, a numerical failure). Mean 1.847 MHz, sigma 13 kHz, min 1.803 MHz: the mean is only about 3.6 sigma
    above the 1.8 MHz limit.
  - The R / MIM spread above comes on top of all this: trim RT for an absolute frequency.
- **`ana_ldo`**:
  - s7b (VOUT peak on 0 <-> 10 mA load steps with 1 us edges) is 1.9725 V against 1.98 V at ss 125 C, 1 nF: only
    **7.5 mV of margin**. s1 (VOUT) has 12 mV of margin.
  - Keep load edges >= ~1 us: with 100 ns edges, VOUT peaks at up to ~2.02 V for < 0.2 us.
  - CL must be 0.47..2.2 nF (not in the cell).
  - PSRR falls to ~12..16 dB at 100 kHz.
  - There is no enable pin.
  - The testbenches set a `.nodeset` on the internal net `fb`. The layout has no label on it (a label would make it a
    pin), so a post-layout netlist keeps the name only if the extraction takes net names from LVS, as Undine's does.
  - The intent notes still give RZ as ~23 kOhm; it is ~17 kOhm (L = 3 um).
- **`ana_sh`**:
  - Droop is 0.97 mV over 2 us (limit 2 mV), against 1.6 uV on the schematic. It comes from ~3.5 fF of
    VIN-to-hold coupling inside the child `ana_tgate`; fixing it means changing `ana_tgate`.
  - The pedestal at the range ends (s4) is -1.53 mV against +-2 mV.
  - The input range is 0.5..1.5 V, while `ana_vbuf`'s own spec range starts at 0.6 V.
- **`ana_comp_strongarm`**: the specs are at 27 C. Post-layout at ss **-40 C**, the decision time at VCM 0.85 V is
  1.312 ns, over the 1.2 ns limit, and s3 is exactly at its 0.8 ns limit. At 125 C everything passes. The layout
  parasitics cost ~0.6 ns at cold / slow. The systematic offset is 0.52 mV post-layout, because the set and reset
  nodes are routed asymmetrically.
- **`ana_level_down`**: s4 (VDD 1.6 V, input 3.63 V, ss) is 0.998 ns against 1 ns. That is 1.8 ps of margin, with no
  room for extra load on OUT.
- **`ana_ring_osc`**:
  - At ff the frequency is 399.6 MHz against a 390 MHz minimum (+2.5 %).
  - At 125 C (outside the 27 C spec point) the disabled current reaches ~1 uA at ff.
  - The intent notes still say "L = 0.5 um, ~390 MHz tt"; the devices are L = 0.48 um and tt is ~342 MHz post-layout.
- **`ana_rosc_cmp`**: the rising delay is 24.48 ns against 25 ns at 125 C (2 % margin).
- **`ana_ota_miller`**: the phase margin at 5 pF is 56.3 deg against 55 deg at ff 125 C, and UGB is 10.46 MHz against
  10 MHz.
- **`ana_vref_div`**:
  - OUT50 Rout is 127.98 kOhm against 130 kOhm (1.6 %). It is set by the absolute resistor value, so it also moves
    with the R spread.
  - The ladder units sit in a plain linear order with no end dummies.
- **`ana_ota_fc`**: the M1 saturation margin at ss 125 C is 41 mV against 30 mV, and the loop gain at VCM -0.1 V is
  57.35 dB against 55 dB. Both margins are just as thin on the schematic. Schematic and layout differ by ~9 % in
  supply current, because the layout splits the devices into narrow units.
- **`ana_vco_cs`**: there is no supply regulation. Supply pushing reaches 7.15 %/100 mV at ss -40 C (limit 10 % at
  -40 / 125 C) and 2.95 %/100 mV at 27 C (limit 5 %). f(1.6 V) has ~6 % margin at ss -40 C. Phase noise is not
  characterised.
- **`ana_pfd`**: the specs list no temperature, but at ss -40 C two margins are thin: the 50 ps-lead output is
  71.1 ps against a 75 ps maximum (3.9 ps), and the 8 ns-lead output is 7.910 ns against a 7.9 ns minimum (10 ps).
- **`ana_temp_sense` mismatch**: the author's 100-run post-layout Monte Carlo (tt) passes, but with little margin:
  s11 worst 30.96 mV (limit 35 mV), s12 slope error 1.909 % (limit 2 %), s13 trimmed error 1.92 C (limit 2 C).
- **`ana_cp`**: the post-layout UP/DN mismatch is 6.39 % against 7 % at ff 125 C. The currents are ~6 % below the
  schematic values (18.5 uA against 19.7 uA), still inside 17..23 uA.

### Layout and integration

- **`ana_cdac8` pin placement**: the D0..D7 labels are on the **bottom edge** (y = 0.25 um), not on the W side that
  the symbol shows, and VDD is labelled at the left edge rather than on a top rail. This works, but route the SAR
  controller's bus to the bottom edge.
- **Standalone PCell variant cells fail Magic DRC.** The generated `sky130_fd_pr__*` variant cells have no taps of
  their own, so checked alone they fail Magic's latch-up and tap rules (LU.2, LU.3, nwell.4). A few pfet w4 variants
  also show licon.7 at the cell-edge n-tap. The taps are in the `ana_*` top cells, which are clean in KLayout and in
  Magic, latch-up rules included. Do not place a variant cell on its own without adding taps. Some variant cells
  are left over and placed by nothing, for example 8 g5v0d10v5 variants from `ana_level_down` and 5 resistor
  variants from `ana_por`. They are harmless.
- **Full-RC extraction quirk.** A default `extract_parasitics mode=rc` can leave the subcircuit's supply ports (VDD
  and/or VSS) unconnected from their extracted resistor networks. Magic's extresist creates the network, but the port
  node gets no connection. The DUT is then unpowered, and the post-layout specs fail, although `ports.match` reports
  true. This was seen on `ana_comp_strongarm`, `ana_por`, `ana_dac_r2r8`, `ana_vref_div`, `ana_level_down` and
  `ana_ota_5t`. Use `mode=c`, or `mode=rc` with `res_nets` listing the signal nets (the supplies then stay one node),
  as the post-layout numbers above do.
- **Testbench code a consumer must trust or cannot run.**
  - `tb_ana_dac_r2r8` (the INL/DNL testbench of `ana_dac_r2r8`) has a `.control` block, so in a consumer's project
    `check_specs` on that cell is refused until the package is trusted (`python -m undine lib trust <project>
    sky130_ana_ip`).
  - The seven `tb_ana_bgr_vrf_rc_*` testbenches (used only by the verification specs in
    `tb_ana_bgr_vrf_ramp/tb_ana_bgr_vrf_ramp.intent.yaml`, for the R / MIM corners) read their model section with
    `.lib $::SKYWATER_MODELS/sky130.lib.spice <section>`. Undine puts the ngspice folder of the PDK in use for the
    variable, so they run on any machine and in a consumer's project without trust (the listing at install still
    counts them as include paths). Leave `corners` out when you check these specs: a corner replaces the section.
    Xschem's own netlister does not fill in the variable here.
- **RC extraction fails on the bipolar cells.** On nets that end on a `pnp_05v5` terminal (`ana_bgr`, `ana_temp_sense`),
  Magic RC extraction crashes, so those cells were verified with C extraction only (wire resistance not modelled; at
  ~17..31 uA it is negligible). A fresh RC extraction of `ana_comp_hyst` did not converge in transient ("Timestep
  too small"). Its C extraction and an earlier RC extraction simulate and pass.
- **Floating dummies**: the poly / diffusion dummies at the ends of matched rows float in `ana_ota_fc`,
  `ana_comp_hyst`, `ana_rosc_cmp` and `ana_cp`'s `ana_ota_5t` child (they show up as floating nets in extraction).
  DRC and LVS are clean.
- **Matching**: most pairs and mirrors are common-centroid (ABBA) arrays. The following are not:
  - `ana_comp_hyst`: the input pair is two single fingers side by side, and the bias mirror is ratioed by width;
  - `ana_vref_div` and the `ana_relax_osc` ladder: linear order, with no interleaving;
  - `ana_temp_sense`: R1 and RT are built from units of different lengths.
  Many arrays have no end dummies (`ana_bgr_amp`, `ana_vbuf`, `ana_cp` mirrors, `ana_dac_r2r8`, `ana_vref_div`).
  The specs pass with these layouts.
- **Abutment**: `ana_schmitt`'s IN li1 end and OUT met2 stub stick out ~0.1 um past the rails, so abut copies at a
  ~6.4 um pitch. Several cells (`ana_comp_hyst`, `ana_ota_5t`, `ana_cp`, `ana_level_down`) have implant or guard-ring
  edges 0.1..0.9 um outside the rail span; see the bounding boxes. The `ana_level_down` 5 V guard ring needs the
  hvi spacing to 1.8 V neighbours.
- **Pins that a router must reach**: `ana_schmitt` IN is on li1, `ana_level_up` OUT and `ana_sh` VIN on met3, and
  `ana_cdac8` TOP on met4. `ana_ota_fc` routes on met3 inside the cell. `ana_cp` OUT sits in the bottom-right corner,
  inside the VSS rail band.
- **Weak substrate straps**: the VSS tap networks of `ana_level_up`, `ana_ibias_bmr` and `ana_ring_osc` have path
  resistances of 1.4..14 kOhm (li1-only tap strips). They carry no DC current, and the specs pass with them
  extracted.

---

## 4. Integrating this library

A top that puts several of these blocks together (a PLL, a SAR ADC, a power-up chain) is slow to simulate at
transistor level and has rules of its own that no single cell's specs check. Since 0.3.0 the package carries both:
behavioural stand-ins for the slow blocks, and integration constraints in the cells' intents.

### Behavioural stand-ins

Twelve cells have a pin-identical behavioural stand-in `<cell>_beh` (same pins in the same order; its symbol is a copy of
the real cell's). The real cell's intent declares it with a context item, id `xs1`:
`rule: {type: stand_in, cell: "sky130_ana_ip/<cell>_beh", accuracy: "..."}`. The stand-ins are B sources, plain
devices and XSPICE digital primitives with no `file=` and no `.control`, so a consumer runs them without trusting the
package.

Simulate a top with the stand-ins by passing `substitute` to `run_simulation`, `check_specs` or `sweep`; every instance
of the cell, at any depth, is netlisted as its stand-in:

```sh
undine call run_simulation lib=mylib cell=tb_my_pll \
  substitute:='{"sky130_ana_ip/ana_pfd":"sky130_ana_ip/ana_pfd_beh","sky130_ana_ip/ana_cp":"sky130_ana_ip/ana_cp_beh","sky130_ana_ip/ana_vco_cs":"sky130_ana_ip/ana_vco_cs_beh"}'
```

To make the stand-ins the default of a testbench, put a constraint in the testbench's own intent (a run's own
`substitute` still wins; map a cell to `null` there to netlist it as itself):

```yaml
items:
- id: c1
  kind: constraint
  strength: must
  text: Netlist the analog blocks as their behavioural stand-ins.
  rule:
    type: substitute
    cells:
      sky130_ana_ip/ana_cdac8: sky130_ana_ip/ana_cdac8_beh
      sky130_ana_ip/ana_comp_strongarm: sky130_ana_ip/ana_comp_strongarm_beh
```

Three example tops do exactly that: `tb_ana_pll_sys_beh`, `tb_ana_sar8_sys_beh` and `tb_ana_power_sys_beh` are copies
of the system testbenches `tb_ana_pll_sys` (PFD + CP + VCO), `tb_ana_sar8_sys` (CDAC + comparator + ideal SAR logic)
and `tb_ana_power_sys` (bandgap + bias + LDO + POR, with its specs) whose intents substitute the stand-ins. Run one
next to its original to see what the stand-ins change.

Stand-in parameters that vary with conditions, like any instance property: `ana_ibias_bmr_beh/Vk.value` (current
scale, 1 = nominal; 0.65..1.75 covers the resistor spread), `ana_relax_osc_beh/RT.value` / `CT.value` (311k / 2p:
the R/C spread), keyed by the stand-in cell and its instance, for example
`conditions:='{"ana_ibias_bmr_beh/Vk.value":[0.65,1,1.75]}'`.

**Accuracy.** Every stand-in was compared spec by spec with the real cell: the cell's own `check_specs` at tt (with
the temperatures each spec lists), once as is and once with `substitute {cell: cell_beh}`. The models were fitted at
tt; they do not follow process corners or device mismatch, so judge corners, mismatch and post-layout with the real
cells.

| Stand-in | Specs met (real / stand-in) | Agreement (stand-in vs real, tt) | Not modelled |
|---|---|---|---|
| `ana_tgate_beh` | 2/2 / 2/2 | Ron 590 vs 584 Ohm; off leakage fitted at -40 / 27 / 125 C (3.4 pA / 1.0 nA / 0.24 uA) | charge injection, VDD dependence, corners (post-layout ff / fs leak 1.22 / 2.5 uA at 125 C) |
| `ana_pfd_beh` | 6/6 / 6/6 | UP-DN width 1.000 vs 1.009 ns (1 ns), 50 vs 56.8 ps (50 ps), 8.00 vs 7.98 ns; reset pulse 231 vs 229 ps | edge rates, supply dependence; always powers up with UP = DN = 0, while the real cell can power up latched (check the flush with the real `ana_pfd`); static phase offset in a loop |
| `ana_cp_beh` | 9/9 / 9/9 | UP / DN 19.7 vs 19.68 / 19.81 uA; compliance 0.990 vs 0.990 | mismatch is a fixed 0.97 % (real 1.6 % at 27 C, 5.2 % at 125 C); no charge sharing (net charge ~0 vs 1.2 fC); leakage 0.09 vs 5 pA; static phase offset and ripple in a loop |
| `ana_vco_cs_beh` | 7/7 / 7/7 | f(0.6 V) 61.0 vs 60.9 MHz at 27 C, within 3.1 % over -40..125 C and at 1.6 V; Kvco 347.0 vs 347.1 MHz/V; Idd 100.6 vs 99.9 uA; start-up 114..126 vs 139..140 ns | supply pushing (0 vs up to 5.2 % per 100 mV), jitter |
| `ana_ibias_bmr_beh` | 9/9 / 9/9 | IOUT 8.53 vs 8.47 uA (+0.7 %), -40 / 125 C within 0.7 %; VDD 1.6 -> 2.0 V change 3.24 / 3.64 vs 3.25 / 3.33 % (N / P); start-up within 5.4 %; Idd 33.9 vs 34.2 uA | corners (use `Vk`) |
| `ana_comp_strongarm_beh` | 9/9 / 9/9 | decision time 367 / 275 ps vs 367 / 281 ps at 1 mV (rise / fall); power 28.8 vs 25.4 uW | overdrive and CM dependence (10 mV: 367 vs 317 ps), noise, kickback, offset is a fixed 80 uV |
| `ana_cdac8_beh` | 11/11 / 11/11 | LSB 7.026 vs 7.039 mV; track 6.84 vs 6.74 ns; sample Ron 122 / 150 / 191 vs 114 / 150 / 195 Ohm; pedestal 1.41 vs 1.43 mV; SAR ENOB (real comparator) 7.81..7.85 vs 7.80..7.84 | VIN-dependent pedestal, settling (0.1 vs 0.85 ns), bootstrap start-up |
| `ana_bgr_beh` | 14/14 / 11/14 | VREF 1.149 vs 1.149 V; TC 12.34 vs 12.34 ppm/C; PSRR 10 Hz / 100 kHz -58.5 / -50.3 vs -60.4 / -50.9 dB; start-up 6.85 vs 7.31 us; Idd 16.7 vs 16.66 uA | amplifier nodes (s10, s13, s14 have nothing to measure), start-up overshoot, mismatch |
| `ana_por_beh` | 12/12 / 12/12 | release 1.446 vs 1.446 V; brown-out 1.283 vs 1.281 V; release delay 12.5 / 12.9 vs 12.7 / 12.8 us; Idd 4.0 vs 4.2 uA | power-cycle pulse 10.1 vs 7.8 us |
| `ana_ring_osc_beh` | 6/6 / 6/6 | f 417.2 vs 417.1 MHz (27 C), 446.9 vs 446.8 MHz (-40 C); duty 55.3 vs 56.0 %; Idd 155 vs 151 uA | jitter, edge shape |
| `ana_relax_osc_beh` | 10/10 / 10/10 | f 2.001 vs 2.000 MHz; VDD 1.6 / 2.0 V within 0.6 %; duty 50.06 vs 50.12 %; Idd 19.6 vs 22.5 uA | supply-ripple sensitivity 3.08 vs 2.30 % |
| `ana_ldo_beh` | 24/24 / 24/24 | VOUT 1.807 vs 1.810 V; line 3.45 vs 4.27 mV/V; load step 106 vs 142 / 147 mV; Iq 242.1 vs 242.5 uA; Isc 52.6 vs 53.7 mA; start-up 19.1 vs 16.1 us | loop dynamics (PM 96 vs 75 deg, GM 43 vs 15 dB: do not judge LDO stability with it), supply gain at high frequency |

System runs (tt, 27 C), real cells vs the stand-ins:

| Top | Real cells | Stand-ins | Run time (real -> stand-ins) |
|---|---|---|---|
| `tb_ana_pll_sys` (12 us transient, 160 MHz out) | locks at 11.5 us; VCTRL 0.9489 V, ripple 0.08 mV pp; phase error 50 ps; supply 215 uA | locks at the same edge; VCTRL 0.9460 V, ripple 0.21 mV pp; phase error 4 ps; supply 169 uA | 122 s -> 5.3 s (23x) |
| `tb_ana_sar8_sys` (5 MS/s, 256-point FFT, record from conversion 1) | ENOB 7.80 (`ana_cdac8` s6); DC error 1 LSB (s7) | ENOB 7.87; DC error 1 LSB | 126 s -> 14 s (9x) |
| `tb_ana_power_sys` (check_specs, 8 specs) | 7/8 met (sys_n2 has no value in either); VOUT peak at start-up 1.856 V, release 149 us, VIN current 1.40 mA | 7/8; VOUT peak 1.806 V (no bandgap overshoot), release 167 us, VIN current 1.24 mA; VREF 1.1491 vs 1.1494 V | |

The PLL row agrees on lock time and VCTRL but not on static phase offset (4 vs 50 ps), ripple or supply current:
those come from the charge pump's residual error and leakage, which the stand-ins do not reproduce. Judge static
phase offset and ripple with the real cells.

The SAR record must start after conversion 0: from 220 ns (conversion 0 included, its bootstrap capacitor not yet
charged) the real cells give ENOB 7.07 and the stand-ins still 7.87, because the stand-in has no bootstrap start-up.

Not given a stand-in, with the reason:

- `ana_ota_5t`, `ana_ota_fc`, `ana_ota_miller`, `ana_vbuf`: few devices and no long time constants, and the loop
  dynamics are what an integrator checks; a macro-model would hide exactly that.
- `ana_comp_hyst`, `ana_schmitt`, `ana_level_up`, `ana_level_down`, `ana_ibias_mirror`, `ana_vref_div`,
  `ana_temp_sense`, `ana_sh`: small and fast already; the real cell costs little in a top.
- `ana_amux4`, `ana_dac_r2r8`: switch and resistor networks, already fast; their glitches need the real ladder.
- `ana_bgr_amp`, `ana_rosc_cmp`: sub-blocks of `ana_bgr` / `ana_relax_osc`, covered by those stand-ins.

The stand-ins are generated: `scripts/gen_standins.py` (models, fitted data in `scripts/standin_data/`), and
`scripts/gen_integration.py` writes the `xs1` declarations, the constraints below and the example tops. Re-run
`gen_integration.py` after any `gen_*` generator that rewrites an intent.

### Integration constraints

The cells' intents carry constraints of kind `constraint` with `rule: {type: integration, ports: [...]}` (ids `ci1`..,
`source.by: agent:integration`): what a top must (`must`) or should (`should`) do around those ports, each with its
numbers and its source in `reason`. Most come from the sky130_soc tape-out-ready examples (Tiny Tapeout PLL and SAR tiles,
a Caravel MCU) that use this package. Undine keeps rule types it does not know "for people only", so they show in the
intent and in reviews and are not checked by a flow yet. In short:

| Cell | Strength | Ports | Constraint |
|---|---|---|---|
| `ana_pfd` | must | REF, FB, UP, DN | it has no reset: after power-up, a reset or opening an unlocked loop, flush it with one REF and one FB edge together (skew within +-400 ps, tb_pll_pfd_flush job 20261205-085726-0009), or close the loop and wait for lock; otherwise UP or DN can stay latched (VCTRL 0.22 V off, Kvco 38 % low: 201 vs 326.5 MHz/V). No dead zone for small errors; near-2 pi errors inside the 0.32..0.59 ns reset pulse are lost |
| `ana_cp` | should | OUT, UP, DN | budget net charge 1.2..1.3 fC per cycle, mismatch 1.6 % (27 C) .. 5.2 % (125 C), 6.4 % post-layout; static phase offset 15..92 ps schematic, 204 ps post-layout (ss -40 C); keep VOUT 0.5..1.3 V |
| `ana_cp` | must | IBIAS | a 10 uA reference into IBIAS (pin at ~0.85 V); output ~1.97 x IBIAS |
| `ana_vco_cs` | should | VCTRL, OUT | design the loop for Kvco 196..376 MHz/V (corners and post-layout), not 347; supply pushing up to 5 % per 100 mV |
| `ana_ibias_bmr` | should | outputs, VBN, VBP | size for 0.65..1.75 x 8.5 uA (5.4..14.8 uA with the resistor spread), mismatch sigma 4.9 %; starts above VDD ~1.35 V; VBN / VBP are gate-only taps |
| `ana_tgate` | should | A, B, EN | off leakage at 125 C, 1.8 V across: 0.24 uA tt schematic (what the stand-in models), 1.22 uA ff / 2.5 uA fs post-layout: use a T-switch on a high-impedance node (a single gate gave a 4.6 / 7.7 ns PLL phase offset, the T-switch <= 93 ps) |
| `ana_cdac8` | must | VIN | low source impedance or >= 5 pF on VIN: with a 500 Ohm source the kick pulls the VIN pin to -0.110 V (tt; -0.25 V ss -40 C) in later conversions and -0.70 V (-0.82 V) in the first, forward-biasing the sample switch junction (s13: > -0.3 V); codes stay within 1 LSB; discard the first code |
| `ana_cdac8` | should | SAMPLE; D0..D7, TOP, VREFP, VREFN | SAMPLE high >= 5 ns before each conversion; pins D0..D7 bottom edge, TOP met4, VREFP / VREFN met3; keep TOP short |
| `ana_comp_strongarm` | should | INP, INN, CLK | in-situ threshold +3.1 mV (+2.0..+3.8) next to a floating 5.1 pF CDAC top plate, mismatch sigma 4.2..4.6 mV; CM 0.85..1.2 V |
| `ana_bgr` | should | VREF | ~100 kOhm output: buffer before any load; +-23 mV untrimmed; overshoots at start-up |
| `ana_ldo` | must | VOUT, VSENSE; IBIAS, VREF | CL 0.47..2.2 nF, VSENSE to VOUT at the load; IBIAS 3..9 uA, VREF from `ana_bgr` |
| `ana_por` | should | RST_N | release 1.38..1.54 V, delay 9.5..13 us; ~1 kOhm drive, buffer large reset nets |
| `ana_relax_osc` | should | CLK | -22 / +30 % frequency with the R / C spread: trim or measure before using it as a time base |
| `ana_tgate`, `ana_comp_strongarm` | should | A, B / INP, INN | the `diode_2` model bug below |

**The `diode_2` model bug.** The PDK's `sky130_fd_pr` model behind `sky130_fd_sc_hd__diode_2` (the antenna diode the
digital flow inserts) has area 4.347e11 and perimeter 2.64e6 where 0.4347 and 2.64 are meant (um at scale 1u). In a
post-layout netlist one such diode conducts ~0.86 mA at 0.27 V forward; in sky130_soc it pulled the SAR comparator's
VCM to 0.47 V. The real junction leaks ~43 pA at 0.5 V reverse, 125 C. No `ana_*` layout contains one, but a top that
lets the router put antenna diodes on analog nets, or that extracts `dig_clk_div` (4 diodes) or `dig_ram_sp` (201),
must patch the model or leave the diodes out of the simulation.

---

## 5. Files

Every cell, testbench and layout-only cell is a folder named like the cell, with its files `<cell>/<cell>.<ext>`.

| Pattern | Content |
|---|---|
| `ana_*/ana_*.sch`, `ana_*/ana_*.sym` | Schematic and symbol of each cell |
| `ana_*_beh/ana_*_beh.sch` | Behavioural stand-ins (schematic, and a copy of the real cell's symbol in `.sym`), generated by `scripts/gen_standins.py` |
| `ana_*/ana_*.oas` | Layout of each cell (top cell named like the file) |
| `sky130_fd_pr__*/sky130_fd_pr__*.oas`, `pnp_bjt_*/pnp_bjt_*.oas` | Generated PCell variant cells that the layouts instantiate |
| `*/*.netlist.yaml` | Netlist description of each cell and testbench |
| `*/*.intent.yaml` | Notes, ports and machine-checkable specs (`ana_*`), and verification testbench specs (`tb_*`) |
| `tb_*/tb_*.sch` | Testbenches that the specs run |
| `README.md`, `LICENSE`, `undine-package.toml` | At the library's top: this file, the Apache License 2.0, the manifest |
