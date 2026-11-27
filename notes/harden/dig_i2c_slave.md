# dig_i2c_slave: LibreLane hardening (2026-11-23)

Changeset cs-b2d3df ("Harden dig_i2c_slave"), flow `flows/dig_i2c_slave.yaml`, final run job 20261123-162753-000f.

## Flow
- top sky130_dig_ip/dig_i2c_slave, clock clk 20 ns (50 MHz, no relaxation needed)
- die 100 x 100 um absolute (yosys area ~3200 um^2 -> ~48 % of the 6761 um^2 core before repair buffers)
- FP_PDN_MULTILAYER false, RT_MAX_LAYER met4 (met4 straps, can sit under a met5 grid),
  FP_PDN_VPITCH 25, FP_PDN_VOFFSET 5, FP_PDN_VWIDTH 1.6, PL_TARGET_DENSITY_PCT 55
- EXTRA_EXCLUDED_CELLS sky130_fd_sc_hd__clkdlybuf4s25_1/_2, DESIGN_REPAIR_MAX_SLEW_PCT 30,
  GRT_DESIGN_REPAIR_MAX_SLEW_PCT 20: the first run (job 20261123-162532-0003) had 11 max-slew violations at
  ss_100C_1v60 (0.81 ns > 0.75 ns) on a net driven by a clkdlybuf4s25_1 fanout buffer; repair runs at tt only.
- Intent: port sides unchanged (bus/control inputs W, outputs E); supplies VPWR (supply) / VGND (ground) added.
- Timing uses LibreLane's generic SDC (4 ns I/O delays); scl_i/sda_i are asynchronous and go through 2-FF
  synchronizers inside, so their input timing is not meaningful.

## Results (signoff, all 9 corners)
- 938 instances (528 std cells excl. fill), std-cell area 5575 um^2, instance utilisation 82 % (incl. ~1324 um^2
  timing-repair/port buffers, 77 dlygate4sd3 hold buffers)
- setup WNS +10.93 ns (ss), hold WNS +0.105 ns (ff), 0 setup / 0 hold violations, TNS 0
- routing DRC 0, Magic DRC 0, KLayout DRC 0, LVS clean, antenna 0
- max slew 0, max cap 0; max fanout 1: clkbuf_0_clk (CTS root, clkbuf_16) drives 16 clock buffers/dummy loads
  > MAX_FANOUT_CONSTRAINT 10. It is the clock tree's root, its slew/cap are within limits: accepted.
- power 0.72 mW (tt)
- Undine run_checks after import_layout: KLayout DRC 0, Magic DRC 0 (no LVS in Undine: RTL cell, no schematic).
