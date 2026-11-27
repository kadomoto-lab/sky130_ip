# dig_spi_slave: LibreLane hardening

Changeset cs-a9fad6, flow `flows/dig_spi_slave.yaml`, final run `20261123-163058-000b` (2nd Undine server, LibreLane in podman).

## Intent
- Ports: clk, rst_n on N; SPI pins (sclk, mosi, cs_n, miso, miso_oe) on W; register bus (reg_addr, reg_wdata, reg_we, reg_re, reg_rdata) on E.
- Supplies: VPWR (supply), VGND (ground).

## Flow
- clock clk, 20 ns (50 MHz, no relaxation); floorplan core_util 45 % -> die 102.9 x 113.7 um.
- RT_MAX_LAYER met4, FP_PDN_MULTILAYER false (fits under a met5 grid), PDN pitch 25 / offset 5 / width 1.6 (V and H), PL_TARGET_DENSITY_PCT 60.
- RUN_POST_GRT_DESIGN_REPAIR / RUN_POST_GRT_RESIZER_TIMING true, DESIGN_REPAIR_MAX_SLEW_PCT 30, GRT_DESIGN_REPAIR_MAX_SLEW_PCT 20.
- EXTRA_EXCLUDED_CELLS: sky130_fd_sc_hd__clkdlybuf4s*, buf_1, clkbuf_1.
  Why: the resizer used clkdlybuf4s25_1 (then clkbuf_1 / buf_1) as port and fanout buffers; sized at tt they are fine,
  but at ss_100C_1v60 their nets reached 0.80-0.98 ns slew (> 0.75 ns limit; 77-110 violations). Excluding them fixed it.

## Results (signoff)
- 542 std cells (excl. fill/tap/decap), stdcell area 5471.5 um2, core 8216.6 um2, final util 66.6 % (includes 67 hold dlygates).
- Setup WNS +9.99 ns (max_ss_100C_1v60), hold WNS +0.106 ns (min_ff_n40C_1v95); 0 setup / 0 hold violations at all 9 corners.
- Magic DRC 0, KLayout DRC 0, routing DRC 0, LVS clean, antenna 0, max slew 0, max cap 0.
- Max fanout: 1 (clock root clkbuf_0_clk, clkbuf_16 driving 16 clkbuf_8, limit 10): CTS tree root, slew 0.175 ns at ss; accepted.
- Power 0.53 mW (tt, generic activity).
- Undine run_checks after import_layout: KLayout DRC 0, Magic DRC 0 (no schematic, so no LVS in Undine; LibreLane LVS clean).
