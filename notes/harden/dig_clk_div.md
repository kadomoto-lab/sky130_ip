# dig_clk_div: LibreLane hardening

Changeset cs-0ac3cf ("Harden dig_clk_div", session harden-dig_clk_div), flow `flows/dig_clk_div.yaml`,
final run job 20261129-121201-000e (Undine server :8704, LibreLane in podman). A first attempt stopped because
LibreLane was not configured on :8704; it had already written the intent supplies and three trial flows.

## Intent
- Ports: clk, rst_n, en, div[15:0] on W; clk_out, tick on E (already in the intent).
- Supplies: VPWR (supply), VGND (ground) (added by the first attempt in this changeset).

## Clocking / constraints
- Only one clock: `clk`, 20 ns (50 MHz, no relaxation). LibreLane default SDC (base.sdc, IO delay 20 % = 4 ns).
- `clk_out` is a generated (divided) clock, but **inside this cell it is data**: it is the Q of a single
  dfrtp flop clocked by `clk` and drives nothing in the cell, so no create_generated_clock is needed here;
  the default SDC constrains it like any output (output delay 4 ns w.r.t. clk), which bounds its clk->Q +
  wire delay. `tick` is the same (one-cycle pulse in the clk domain). No custom SDC file.
- Why not a generated clock in this SDC: the division ratio `div` is a run-time input (2..65535, odd ratios
  have non-50 % duty), so a fixed `-divide_by` would be arbitrary. A parent that clocks logic with clk_out should
  declare `create_generated_clock -source <clk pin> -divide_by 2 [get_pins <inst>/clk_out]` (2 = fastest
  ratio, worst case) on the macro output pin; the RTL comment recommends using `tick` as a clock enable instead.

## Flow
- die 80 x 80 um (core 3915 um2), PL_TARGET_DENSITY_PCT 65. Synthesis 2437 um2 (34 flops = 16 cnt + 16 div_q
  + clk_out + tick, plus the comparators / incrementer).
- RT_MAX_LAYER met4, FP_PDN_MULTILAYER false (fits under a met5 grid), PDN pitch 25 / offset 5 / width 1.6 (V and H).
- RUN_POST_GRT_DESIGN_REPAIR / RUN_POST_GRT_RESIZER_TIMING true, DESIGN_REPAIR_MAX_SLEW_PCT 30,
  GRT_DESIGN_REPAIR_MAX_SLEW_PCT 20, EXTRA_EXCLUDED_CELLS clkdlybuf4s*, buf_1, clkbuf_1 (as dig_spi_slave).
- DRT_THREADS / ROUTING_CORES 8.

## Iterations (temporary flow names dig_clk_div_a..g, removed again)
| run | die | result |
|---|---|---|
| a 120745-0018 | 50 x 50 | GPL-0301 utilization 288 % |
| b 120755-0069 | 60 x 60 | GPL-0301 utilization 161 % |
| c 120809-0029 | core_util 45 -> 84.6 x 95.4 | clean (8070 um2 die) |
| d 120945-000e | 70 x 70, density 70 | GPL-0301 utilization 109 % (core only 58.9 x 46.2 um after the default margins) |
| e 120948-001c | 76 x 76, density 70 | DPL-0036 after post-CTS hold repair (3 cells not placeable) |
| f 121038-0004 | 80 x 80, density 65 | clean |
| g 121043-0003 | 85 x 85, density 65 | clean |
| **final 121201-000e** | 80 x 80, density 65 (flow dig_clk_div, = f) | **clean**, identical metrics to f |

## Results (final run)
- 311 std cells (excl. fill 288 / tap 57): 34 flops, 40 repair buffers, 8 clock buffers, 4 antenna diodes;
  std-cell area 3041.7 um2, utilisation 77.7 %.
- Setup WNS +7.71 ns (max_ss_100C_1v60), hold WNS +0.112 ns (min_ff_n40C_1v95); 0 setup / 0 hold violations at
  all 9 corners (tt +13.6, ff +14.5 setup; ss hold +0.89).
- Routing DRC 0, Magic DRC 0, KLayout DRC 0, LVS 0 errors, antenna 0, max slew 0, max cap 0, max fanout 0.
- Power 0.30 mW (tt, default activity).
- Undine run_checks after import_layout into sky130_dig_ip: KLayout DRC 0, Magic DRC 0 (no schematic, so no
  LVS in Undine; LibreLane netgen LVS clean).
