# dig_crc: LibreLane hardening

Changeset cs-634838 ("Harden dig_crc"), flow `flows/dig_crc.yaml`, imported job 20261129-121023-000e
(run under the temporary flow name `dig_crc_c`, same config as the final flow). Undine server :8704, LibreLane in podman.

## Intent
- Ports (already in the intent): clk, rst_n, init, din_valid, din[7:0] on W; crc[31:0] on E.
- Supplies added: VPWR (supply), VGND (ground).
- Default parameters hardened: CRC-32 (WIDTH 32, POLY 04C11DB7, INIT / XOROUT FFFFFFFF, REFIN / REFOUT 1).

## Flow
- clock clk, 20 ns (50 MHz, no relaxation needed).
- die 0 0 80 80 um (core 3915 um2). The Yosys check of CONVENTIONS.md gives 1974 um2 of logic (32 flops 841 um2);
  LibreLane's own synthesis is ~2600 um2 before repair buffers.
- RT_MAX_LAYER met4, FP_PDN_MULTILAYER false (fits under a met5 grid), PDN pitch 25 / offset 5 / width 1.6 (V and H),
  PL_TARGET_DENSITY_PCT 60.
- RUN_POST_GRT_DESIGN_REPAIR / RUN_POST_GRT_RESIZER_TIMING true,
  RSZ_CORNERS [nom_tt_025C_1v80, nom_ss_100C_1v60, max_ss_100C_1v60, nom_ff_n40C_1v95],
  DESIGN_REPAIR_MAX_SLEW_PCT 50, GRT_DESIGN_REPAIR_MAX_SLEW_PCT 40, (GRT_)DESIGN_REPAIR_MAX_CAP_PCT 30
  (as dig_apb_i2c_master: with the resizer at tt only, ss slews stayed above the 0.75 ns limit).
- EXTRA_EXCLUDED_CELLS: sky130_fd_sc_hd__clkdlybuf4s*, buf_1, clkbuf_1 (as dig_spi_slave).
- DRT_THREADS / ROUTING_CORES 8.

## Iterations
| run | flow | die | change | result |
|---|---|---|---|---|
| 120827-0001 | dig_crc_a | 70 | dig_spi_slave settings (slew 30/20, default resizer corners) | failed: GPL-0301 utilization 108 % (core 2723 um2) |
| 120830-0005 | dig_crc_b | 80 | same | clean except 44 max slew at nom/max_ss_100C_1v60 (0.79 ns vs 0.75 ns, fanout buffers of the CRC feedback nets) |
| **121023-000e** | dig_crc_c | 80 | + RSZ_CORNERS incl. ss, slew 50/40, cap 30/30 | **all clean** |
| 121036-000d | dig_crc_d | 76 | as c | failed: DPL-0036 detailed placement (too dense) |
| 121040-0004 | dig_crc_e | 85 | as c | clean (larger die, not used) |

The temporary flows dig_crc_a..e were removed from the changeset; only flows/dig_crc.yaml (= dig_crc_c) is kept.

## Results (signoff, job 20261129-121023-000e)
- 315 std cells excl. fill / tap (32 flops, 100 timing-repair buffers, 5 clock buffers, no hold buffers),
  std-cell area 3511 um2 excl. fill / tap (3582 um2 incl. taps), core 3915 um2, utilisation 91.5 %.
- Setup WNS +9.32 ns (max_ss_100C_1v60), hold WNS +0.116 ns (min_ff_n40C_1v95); 0 setup / 0 hold violations at all 9 corners.
- Routing DRC 0, Magic DRC 0, KLayout DRC 0, LVS 0 errors, antenna 0 (no diodes).
- Max slew 0, max cap 0, max fanout 0 at all 9 corners (nothing accepted).
- Power 0.91 mW (tt, generic activity).
- Undine run_checks after import_layout: KLayout DRC 0, Magic DRC 0 (no schematic, so no LVS in Undine;
  LibreLane netgen LVS clean).
- Changeset left open for the coordinator (not applied).
