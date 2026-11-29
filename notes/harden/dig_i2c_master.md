# dig_i2c_master: LibreLane hardening

Changeset cs-39d911 ("Harden dig_i2c_master", session harden-dig_i2c_master, Undine server :8704),
flow `flows/dig_i2c_master.yaml`, imported job 20261129-120811-000f (run under the temporary flow name
`dig_i2c_master_a`, same config as the final flow; the temporary flows a-d were deleted from the changeset).

## Intent
- Ports: clk, rst_n, prescale[15:0], cmd_valid / cmd_start / cmd_stop / cmd_write / cmd_read / cmd_nack,
  tx_data[7:0], scl_i, sda_i on W (34 pins); rx_data[7:0], rx_nack, busy, done, arb_lost, scl_o_en, sda_o_en on E.
- Supplies: VPWR (supply), VGND (ground) (added in this changeset).

## Flow
- clock clk, 20 ns (50 MHz, no relaxation); die 0 0 100 100 um (core 5.52 10.88 94.3 87.04, 6761 um2),
  PL_TARGET_DENSITY_PCT 55.
- RT_MAX_LAYER met4, FP_PDN_MULTILAYER false (fits under a met5 grid), FP_PDN_VPITCH 25 / VOFFSET 5 / VWIDTH 1.6.
- RSZ_CORNERS [nom_tt_025C_1v80, nom_ss_100C_1v60, max_ss_100C_1v60, nom_ff_n40C_1v95],
  RUN_POST_GRT_DESIGN_REPAIR / RUN_POST_GRT_RESIZER_TIMING true, DESIGN_REPAIR_MAX_SLEW_PCT 30,
  GRT_DESIGN_REPAIR_MAX_SLEW_PCT 20.
- EXTRA_EXCLUDED_CELLS: sky130_fd_sc_hd__clkdlybuf4s*, buf_1, clkbuf_1 (as dig_spi_slave: avoids the weak
  port / fanout buffers that gave ss_100C_1v60 slew violations there).
- DRT_THREADS / ROUTING_CORES 8.
- Settings taken directly from dig_spi_slave / dig_apb_i2c_master; the first run was clean, no iteration on
  slew / fanout / hold was needed.

## Iterations (run in parallel)
| run | flow | die | change | result |
|---|---|---|---|---|
| **120811-000f** | a | 100 x 100 | slew margin 30/20 | **clean**, setup WNS +6.60 ns |
| 120812-001d | b | 100 x 100 | slew margin 50/40 | clean, setup WNS +0.78 ns (less margin, dropped) |
| 120813-0013 | c | 90 x 90 | slew margin 30/20 | failed: DPL-0036 detailed placement failed (too dense) |
| 120815-0007 | d | 80 x 80 | slew margin 50/40, density 60 | failed: GPL-0301 utilisation 117 % |

LibreLane synthesis gives 3817 um2 (the CONVENTIONS yosys check gives 3098 um2); with the default core margins
(5.5 um W/E, 10.9 / 12.96 um S/N) 90 x 90 cannot be legalised after repair, so 100 x 100 is the compact die.

## Results (signoff, job 20261129-120811-000f)
- 530 std cells (excl. 474 fill; incl. 90 taps, 66 flops, 118 timing-repair buffers, 15 clock buffers,
  5 antenna diodes), std-cell area 5295 um2, utilisation 78 % of the core.
- Setup WNS +6.60 ns (max_ss_100C_1v60; tt +11.4, ff +13.1), hold WNS +0.117 ns (min_ff_n40C_1v95);
  0 setup / 0 hold violations at all 9 corners.
- Routing DRC 0, Magic DRC 0, KLayout DRC 0, LVS 0 errors, antenna 0 (5 diodes), max slew 0, max cap 0,
  max fanout 0. Nothing accepted as an exception.
- Power 0.51 mW (tt, generic activity).
- Undine run_checks after import_layout (cs-39d911): KLayout DRC 0, Magic DRC 0 (no schematic, so no Undine LVS;
  LibreLane netgen LVS clean).
- Changeset left open for the coordinator to apply.
