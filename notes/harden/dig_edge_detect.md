# dig_edge_detect: LibreLane hardening

Changeset cs-c18c64 ("Harden dig_edge_detect"), flow `flows/dig_edge_detect.yaml`, final run job 20261129-121807-0002
(Undine server :8704, LibreLane in podman via ~/bin/librelane-pod).

## Intent
- Default parameters hardened: WIDTH = 1, SYNC = 0 (no dig_sync2 synchronizer), RESET_VAL = 0
  (dig_sync2.sv is in VERILOG_FILES but not elaborated).
- Ports (existing intent): clk, rst_n, din on W; rise, fall, any on E.
- Supplies added: VPWR (supply), VGND (ground).

## Flow
- clock clk, 20 ns (50 MHz, no relaxation; setup slack is ~14 ns at ss).
- die 0 0 40 40 um (core bbox 5.52 10.88 34.04 27.2), PL_TARGET_DENSITY_PCT 50.
- Macro PDN: RT_MAX_LAYER met4, FP_PDN_MULTILAYER false (fits under a met5 grid), PDN pitch 25 / offset 5 /
  width 1.6 (V and H).
- DESIGN_REPAIR_MAX_SLEW_PCT 30, GRT_DESIGN_REPAIR_MAX_SLEW_PCT 30, EXTRA_EXCLUDED_CELLS clkdlybuf4s*, buf_1,
  clkbuf_1 (taken over from the templates as a precaution; not needed to fix anything in this tiny cell).
- DRT_THREADS / ROUTING_CORES 4.

## Iterations
| run | die | result |
|---|---|---|
| 121445-0004 (dig_edge_detect_d30) | 30 x 30 | failed: GPL-0301 utilization 106 % (core too small after margins / PDN) |
| 121634-0015 (dig_edge_detect_d35) | 35 x 35 | failed: DPL-0036 detailed placement failed |
| 121456-0000 (dig_edge_detect_d40) | 40 x 40 | clean |
| **121807-0002** (dig_edge_detect) | 40 x 40 | same config under the final flow name: clean, identical metrics -> imported |

The temporary flows dig_edge_detect_d30 / d35 / d40 were deleted again in the changeset.

## Results (final run)
- 25 std cells excl. fill (83 instances incl. 58 fill/decap; 4 dfrtp_2 flops, 3 logic, 3 clock buffers,
  7 repair buffers incl. 2 hold dlygates, 8 taps), std-cell area 279.0 um2, core 465.4 um2, util 60 %, die 1600 um2.
- Setup WNS +14.05 ns (max_ss_100C_1v60), hold WNS +0.425 ns (min_ff_n40C_1v95); 0 setup / 0 hold violations
  at all 9 corners.
- Routing DRC 0, Magic DRC 0, KLayout DRC 0, LVS 0 errors, antenna 0, max slew 0, max cap 0, max fanout 0
  (all corners). Power 48.6 uW (tt, default activity).
- Undine run_checks after import_layout: KLayout DRC 0, Magic DRC 0 (no schematic, so no Undine LVS;
  LibreLane netgen LVS clean).
- Changeset left open for the coordinator to review / apply.
