# dig_debounce: LibreLane hardening

Changeset cs-fc2e38 ("Harden dig_debounce", session harden-dig_debounce, Undine server :8704), flow
`flows/dig_debounce.yaml`, imported job 20261129-121416-000f (run under the temporary flow name
`dig_debounce_v45`, same config as the final flow; the variant flow was deleted afterwards).

## Intent
- Ports: clk, rst_n, tick, din on W; dout, rise, fall on E (sides were already in the intent).
- Supplies: VPWR (supply), VGND (ground) added to the intent.

## Flow
- clock clk, 20 ns (50 MHz, no relaxation).
- die 0 0 45 50 um (absolute; core 913 um2). PL_TARGET_DENSITY_PCT 60.
- Macro PDN: RT_MAX_LAYER met4, FP_PDN_MULTILAYER false, PDN pitch 25 / offset 5 / width 1.6 (V and H).
- RUN_POST_GRT_DESIGN_REPAIR / RUN_POST_GRT_RESIZER_TIMING true, DESIGN_REPAIR_MAX_SLEW_PCT 30,
  GRT_DESIGN_REPAIR_MAX_SLEW_PCT 20, EXTRA_EXCLUDED_CELLS clkdlybuf4s*, buf_1, clkbuf_1 (dig_spi_slave settings,
  kept as a precaution; no slew problem appeared).
- DRT_THREADS / ROUTING_CORES 4 (tiny cell).

## Iterations
| run | die | result |
|---|---|---|
| 121214-001a | 40 x 40 | failed in global placement: GPL-0301 utilization 111.6 % (core only 465 um2: 5.5 um x / 10.9-12.8 um y core margins; cells + taps 458 um2) |
| 121406-0001 | 50 x 55 | clean (setup +11.59, hold +0.113 ns), 1261 um2 core |
| **121416-000f** | **45 x 50** | **clean, chosen (smaller)** |

## Results (signoff, job 20261129-121416-000f)
- Synthesis: 27 cells, 423 um2 (10 dfrtp_2 = 2 sync + 5-bit counter + dout/rise/fall).
- Final: 53 std cells excl. fill (149 incl. fill/decap), std-cell area 603 um2 (incl. 3 clock buffers, 11 repair
  buffers, 12 taps), core 913 um2, util 66 %.
- Setup WNS +11.55 ns (max_ss_100C_1v60), hold WNS +0.115 ns (min_ff_n40C_1v95); 0 setup / 0 hold violations at all 9 corners.
- Routing DRC 0, Magic DRC 0, KLayout DRC 0, LVS 0 errors, antenna 0 (no diodes), max slew 0, max cap 0,
  max fanout 0 (all 9 corners).
- Power 0.066 mW (tt, default activity).
- Undine run_checks after import_layout: KLayout DRC 0, Magic DRC 0 (no schematic, so no Undine LVS; LibreLane netgen LVS clean).
