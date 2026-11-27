# dig_apb_timer: LibreLane hardening

Changeset cs-cce93f ("Harden dig_apb_timer"), final run job 20261123-163949-000e (Undine server :8701, LibreLane podman).

## Flow (flows/dig_apb_timer.yaml)
- top sky130_dig_ip/dig_apb_timer, clock clk 20 ns (50 MHz, no relaxation needed)
- die 200 x 200 um (absolute), PL_TARGET_DENSITY_PCT 55
- PDN for a small macro: FP_PDN_MULTILAYER false, RT_MAX_LAYER met4 (no met5: can sit under a met5 grid),
  FP_PDN_VPITCH 50, FP_PDN_VOFFSET 10, FP_PDN_VWIDTH 1.6
- RUN_POST_GRT_DESIGN_REPAIR true
- EXTRA_EXCLUDED_CELLS: sky130_fd_sc_hd__clkdlybuf4s*, dlygate*, dlymetal*, buf_1, clkbuf_1
  (the resizer otherwise used delay cells / x1 buffers as fanout buffers -> hundreds of max slew violations at ss)
- CTS_SINK_CLUSTERING_SIZE 8 (leaf clock buffers had fanout 11-12 > MAX_FANOUT_CONSTRAINT 10)
- DESIGN_REPAIR_MAX_SLEW_PCT 40, GRT_DESIGN_REPAIR_MAX_SLEW_PCT 40 (repair runs at the tt corner; the margin makes
  ss_100C_1v60 meet the generic SDC's 0.75 ns max transition)
- Intent: port sides unchanged (APB + clk/rst_n on W; prdata/pready/pslverr/irq/pwm_out on E);
  supplies VPWR (supply) / VGND (ground) added -> VDD_NETS / GND_NETS.
- SDC: LibreLane generic fallback (0.25 ns clock uncertainty, 0.75 ns max transition).

## Results (signoff, 9 corners nom/min/max x tt/ss/ff)
- 2183 std cells (19598 um^2 excl. fill/tap; 33345 um^2 incl.), 285 flops, util 58.8% (die 40000 um^2)
- setup WNS +4.23 ns (max_ss_100C_1v60), TNS 0; tt +8.35 ns; hold WNS +0.107 ns (min_ff_n40C_1v95), TNS 0
- Magic DRC 0, KLayout DRC 0, routing DRC 0, LVS 0 errors, antenna 0
- max slew 0, max cap 0, max fanout 0
- power 1.44 mW (tt, generic activity)
- After import_layout: run_checks KLayout DRC 0, Magic DRC 0 (no LVS in Undine: RTL cell, no schematic).

## Iterations
1. base (200x200, density 55): clean except 481 max slew (ss) + 4 max fanout (CTS leaves).
2. exclude clkdlybuf4s* + post-GRT repair: still 487 slew (clkbuf_1 fanout buffers).
3. + exclude buf_1/clkbuf_1: resizer moved to dlygate4sd3 fanout buffers, setup negative at ss.
4. + exclude dlygate*/dlymetal*: 6 slew (one nor2_2 net at ss, 0.82 ns); CTS clustering 8 -> fanout 0.
5. + slew margin 40%: all clean. (RSZ_CORNERS had no effect on repair_design in this LibreLane; wildcards in it fail.)
