# dig_sync2: LibreLane hardening

Changeset cs-e8e293 ("Harden dig_sync2", session harden-dig_sync2, server :8704), flow `flows/dig_sync2.yaml`,
final run job 20261129-121920-000c (imported into sky130_dig_ip).

## Intent
- Ports: clk, rst_n, d on W; q on E (default WIDTH = 1).
- Supplies: VPWR (supply), VGND (ground) (added in this changeset).

## Flow
- clock clk, 20 ns (50 MHz, no relaxation). Generic LibreLane SDC: `d` is asynchronous, the default input delay on it
  is harmless (only the first flop samples it; the CDC itself is not a timed path).
- die 0 0 35 35 um (core 260 um2), PL_TARGET_DENSITY_PCT 60.
- RT_MAX_LAYER met4, FP_PDN_MULTILAYER false (fits under a met5 grid), PDN pitch 15 / offset 5 / width 1.6 (V and H;
  pitch reduced from the usual 25 so that the small core gets two straps each way).
- Same repair settings as dig_spi_slave: RUN_POST_GRT_DESIGN_REPAIR / RUN_POST_GRT_RESIZER_TIMING true,
  DESIGN_REPAIR_MAX_SLEW_PCT 30, GRT_DESIGN_REPAIR_MAX_SLEW_PCT 20,
  EXTRA_EXCLUDED_CELLS clkdlybuf4s*, buf_1, clkbuf_1. DRT_THREADS / ROUTING_CORES 4.

## Iterations
| run | die | result |
|---|---|---|
| 121634-0003 | 40 x 40 | clean, but std-cell utilisation only 37 % |
| 121805-0000 | 30 x 30 | failed: [DPL-0036] detailed placement failed (core too small for cells + taps) |
| 121828-0002 (temp flow dig_sync2_d35) | 35 x 35 | clean -> adopted |
| **121920-000c** | 35 x 35 | final flow name, same config, clean |

The first attempt (before the :8704 server had LibreLane) only wrote the intent supplies and the flow; it also wrote
temporary flow variants dig_sync2_d30 / dig_sync2_d35 / dig_sync2_d50 (d50 was never run), which were removed again.

## Results (final run)
- 12 std cells excl. fill / decap, incl. 3 tap cells: 2 dfrtp_2, 3 clkbuf_16 (CTS clock tree: clkbuf_0_clk +
  2 leaf buffers), 1 clkbuf_2 (output port buffer), 3 dlygate4sd3_1 (2 input port buffers + 1 hold buffer from
  resizertimingpostcts), 3 tapvpwrvgnd_1; 41 instances in all (29 fill / decap). Std-cell area 166.4 um2 incl. taps,
  core 260.3 um2, utilisation 64 %.
- Setup WNS +14.08 ns (max_ss_100C_1v60), hold WNS +0.319 ns (min_ff_n40C_1v95); 0 setup / 0 hold violations
  at all 9 corners.
- Routing DRC 0, Magic DRC 0, KLayout DRC 0, LVS 0 errors, antenna 0 (no diodes), max slew 0, max cap 0, max fanout 0.
- Power 0.04 mW (tt, generic activity).
- Undine run_checks after import_layout: KLayout DRC 0, Magic DRC 0 (no schematic, so no LVS in Undine; LibreLane
  netgen LVS clean).
