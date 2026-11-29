# dig_reset_sync: LibreLane hardening

Changeset cs-53c11d ("Harden dig_reset_sync", session harden-dig_reset_sync, server :8704), flow
`flows/dig_reset_sync.yaml`, final run job 20261129-121520-0008.

## Intent
- Ports: clk, rst_n on W; rst_n_out on E (default STAGES = 2).
- Supplies: VPWR (supply), VGND (ground).
- Lint: the known Verilator SYNCASYNCNET warning (a net used both as an asynchronous reset and in synchronous
  logic); inherent to the async-assert / sync-release structure, understood and accepted.

## Flow
- clock clk, 20 ns (50 MHz, no relaxation needed); die 0 0 40 40 um (fixed die_area, not core_util).
- RT_MAX_LAYER met4, FP_PDN_MULTILAYER false (fits under a met5 grid), PDN pitch 25 / offset 5 / width 1.6 (V and H),
  PL_TARGET_DENSITY_PCT 50.
- Same repair settings as dig_spi_slave (RUN_POST_GRT_DESIGN_REPAIR / RUN_POST_GRT_RESIZER_TIMING true,
  DESIGN_REPAIR_MAX_SLEW_PCT 30, GRT_DESIGN_REPAIR_MAX_SLEW_PCT 20, EXTRA_EXCLUDED_CELLS clkdlybuf4s* / buf_1 /
  clkbuf_1); with 2 flops they change nothing but keep the library flows uniform. DRT_THREADS / ROUTING_CORES 4.

## Iterations (run in parallel as temporary flows dig_reset_sync_d30 / _d50, removed afterwards)
| run | die | result |
|---|---|---|
| 121510-0013 | 30 x 30 (PDN pitch 15) | failed in CTS: DPL-0036, clkbuf_0_clk (clkbuf_16) / clkbuf_1_0__f_clk could not be legalized |
| **121520-0008** | 40 x 40 | **all clean** -> final |
| 121532-0005 | 50 x 50 | all clean (only more fill), dropped for area |

## Results (signoff, job 20261129-121520-0008)
- 17 std cells excl. fill/decap (2 dfrtp_2, 3 clock buffers from CTS, 3 timing-repair buffers, 1 conb tie, 8 taps),
  std-cell area 166.4 um2, die 1600 um2 (40 x 40 um); 102 instances incl. fill.
- Setup WNS +14.05 ns (max_ss_100C_1v60), hold WNS +0.301 ns (min_ff_n40C_1v95); 0 setup / 0 hold violations at all
  9 corners.
- Routing DRC 0, Magic DRC 0, KLayout DRC 0, LVS 0 errors, antenna 0 (no diodes), max slew 0, max cap 0, max fanout 0.
- Power 0.038 mW (tt, default activity).
- Undine run_checks after import_layout: KLayout DRC 0, Magic DRC 0 (no schematic, so no LVS in Undine; LibreLane
  netgen LVS clean).
- 40 x 40 um was chosen as the smallest die that was tried and closed. The only smaller try, 30 x 30 um (run 121510-0013,
  which also changed the PDN pitch to 15), failed in CTS with DPL-0036 (clkbuf_0_clk (clkbuf_16) / clkbuf_1_0__f_clk
  could not be legalized); 35 x 35 um was not tried. So the data does not show that the CTS root buffer alone sets the
  40 x 40 die (the 30 x 30 run changed die and pitch together); it only shows 40 x 40 works and 30 x 30 / pitch 15 does not.
