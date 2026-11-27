# dig_apb_spi_master: LibreLane hardening

Changeset cs-4133b4 ("Harden dig_apb_spi_master"), final run job 20261123-163421-0006 (server :8701).

## Flow (flows/dig_apb_spi_master.yaml)
- top sky130_dig_ip/dig_apb_spi_master (RTL: dig_apb_spi_master.sv, dig_spi_master.sv, dig_comms_fifo.sv)
- clock clk, 20 ns (50 MHz, no relaxation)
- floorplan core_util 40 -> die 238.05 x 248.77 um; PL_TARGET_DENSITY_PCT 50
- FP_PDN_MULTILAYER false, RT_MAX_LAYER met4 (macro can sit under a met5 grid)
- RUN_POST_GRT_DESIGN_REPAIR true, DESIGN_REPAIR_MAX_SLEW_PCT 50, GRT_DESIGN_REPAIR_MAX_SLEW_PCT 50,
  RSZ_CORNERS [nom/max/min_ss_100C_1v60], MAX_FANOUT_CONSTRAINT 8, CTS_SINK_CLUSTERING_SIZE 8
- Port sides from the intent (unchanged): APB + clk/rst_n/miso on W, prdata/pready/pslverr/irq/sclk/mosi/cs_n on E.
  Supplies: LibreLane default VPWR/VGND (the RTL has no power ports).

## Why the repair settings
First run (core_util 45, defaults) was DRC/LVS/timing clean but had 650 max-slew violations at the ss corners
(mux select nets behind fanout buffers, 1.24 ns vs 0.75 ns limit) and 13 max-fanout (CTS leaf buffers, 11-12 sinks).
The resizer repaired only at tt; repairing at the ss corners with a 50 % slew margin plus post-GRT repair removed them.
Trials (run in parallel): margin 50 % alone -> 9 slew; ss RSZ corners alone -> 18 slew; both + util 40 -> 0.

## Results (final run)
- 2765 std cells (9906 incl. fill/tap), cell area 51198 um^2, die 59220 um^2, utilization 52 %
- setup WNS +4.87 ns (max_ss_100C_1v60), hold WNS +0.015 ns (ff corners); 0 setup / 0 hold violations at all 9 corners
- Magic DRC 0, KLayout DRC 0, routing DRC 0, LVS 0, antenna 0
- max slew 0, max cap 0, max fanout 1: clkbuf_0_clk (CTS root, clkbuf_16) drives 16 clock buffers vs the
  fanout limit 8; this is the H-tree root, its slew/cap are within limits -> accepted.
- power 2.7 mW (tt)
- Undine run_checks after import_layout: KLayout DRC 0, Magic DRC 0 (no schematic, so no LVS in Undine).
