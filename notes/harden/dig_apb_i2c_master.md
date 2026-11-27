# dig_apb_i2c_master: LibreLane hardening

Changeset cs-7ba7e7 (Undine server 2, port 8701). Final run job 20261123-162848-0004.

## Flow (flows/dig_apb_i2c_master.yaml)
- top sky130_dig_ip/dig_apb_i2c_master (RTL dig_apb_i2c_master.sv + dig_i2c_master.sv), clock clk, period 20 ns (50 MHz, not relaxed)
- die 0 0 120 120 um (core 10630 um^2); PL_TARGET_DENSITY_PCT 55
- PDN for a small macro: RT_MAX_LAYER met4, FP_PDN_MULTILAYER false, FP_PDN_VPITCH 25, FP_PDN_VOFFSET 5, FP_PDN_VWIDTH 1.6
- slew repair: RSZ_CORNERS [nom_tt_025C_1v80, nom_ss_100C_1v60, max_ss_100C_1v60, nom_ff_n40C_1v95],
  DESIGN_REPAIR_MAX_SLEW_PCT 50, RUN_POST_GRT_DESIGN_REPAIR true, GRT_DESIGN_REPAIR_MAX_SLEW_PCT 40
- pins from the existing intent: APB inputs, clk, rst_n, scl_i, sda_i on W; prdata, pready, pslverr, irq, scl_o_en, sda_o_en on E
- supplies: LibreLane default VPWR / VGND (the RTL has no power ports; the intent lists no supplies)

## Iterations
1. defaults (density 55): clean except 75 max slew at ss_100C_1v60 (high-fanout mux selects / reset net, 1.09 ns vs 0.75)
2. RSZ_CORNERS incl. ss + post-GRT repair, slew margin 30/20: 33 max slew left (reset fanout tree, 0.88 ns)
3. slew margin 50/40: 0 max slew -> final

## Results (final run)
- 1798 instances (784 std cells excl. fill; 94 flops, 170 repair buffers, 69 hold buffers, 32 clock buffers),
  std-cell area 7360 um^2, utilisation 69 % after repair (synthesis alone ~4440 um^2, ~42 %)
- setup WNS +5.23 ns (max_ss_100C_1v60), hold WNS +0.106 ns (min_ff_n40C_1v95); TNS 0, no violations at any of the 9 corners
- routing DRC 0, Magic DRC 0, KLayout DRC 0, LVS clean, antenna 0 (no diodes needed), max slew 0, max cap 0
- max fanout 1: clkbuf_0_clk (CTS root buffer) drives 16 next-level clock buffers > MAX_FANOUT_CONSTRAINT 10;
  clock tree built by CTS, no slew/cap violation on it -> accepted
- power 0.51 mW (tt, default activity)
- After import_layout into sky130_dig_ip: run_checks Magic DRC 0, KLayout DRC 0 (no schematic, so no LVS in Undine)
