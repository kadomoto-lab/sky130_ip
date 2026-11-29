# dig_timer: LibreLane hardening

Changeset cs-2f0239 ("Harden dig_timer", session harden-dig_timer, Undine server :8704, LibreLane podman),
flow `flows/dig_timer.yaml`, imported job 20261129-121218-000a (run under the temporary flow name
`dig_timer_d145`, same config as the final flow).

## Intent
- Ports: clk, rst_n, en, clr, prescale[15:0], cmp[31:0], auto_reload, pwm_en[3:0], pwm_period[15:0] on W;
  **pwm_duty[63:0] moved from W to N** (see iterations); count[31:0], match, pwm_out[3:0] on E.
- Supplies: VPWR (supply), VGND (ground) (added in the first attempt of this changeset).

## Flow
- clock clk, 20 ns (50 MHz, no relaxation needed)
- die 145 x 145 um (absolute; core 16385 um^2), PL_TARGET_DENSITY_PCT 60
- PDN for a small macro: RT_MAX_LAYER met4, FP_PDN_MULTILAYER false (can sit under a met5 grid),
  FP_PDN_VPITCH/HPITCH 25, VOFFSET/HOFFSET 5, VWIDTH 1.6
- RUN_POST_GRT_DESIGN_REPAIR / RUN_POST_GRT_RESIZER_TIMING true, DESIGN_REPAIR_MAX_SLEW_PCT 40,
  GRT_DESIGN_REPAIR_MAX_SLEW_PCT 40
- EXTRA_EXCLUDED_CELLS: sky130_fd_sc_hd__clkdlybuf4s*, dlygate*, dlymetal*, buf_1, clkbuf_1 (as in dig_apb_timer)
- CTS_SINK_CLUSTERING_SIZE 8; DRT_THREADS / ROUTING_CORES 8
- SDC: LibreLane generic fallback (0.25 ns clock uncertainty, 0.75 ns max transition).

## Iterations
| run | die | change | result |
|---|---|---|---|
| 120820-001d / 120825-0002 / 120827-0017 | core_util 45 / 125 / 140 | all 137 inputs on W | IO placement failed: W side 121 / 92 / 103 slots for 137 pins |
| 120953-0000 / 120955-0013 | 115 / 125 | pwm_duty (64) on N | GPL utilization 113 % / DPL failed (too small) |
| 120949-0002 | core_util 45 -> 153.7 x 164.4 | pwm_duty on N | clean (max fanout 1 = CTS root); 25267 um^2 die |
| 121159-0004 / 121203-0008 | 135 / 140 | pwm_duty on N | GRT congestion (pin-dense W/N edges, met4 max) |
| **121218-000a** | **145** | pwm_duty on N | **clean**, 21025 um^2 die -> final |

The cell is pin-limited (174 signal pins): 145 um is the smallest square die that routed; logic alone is ~7.8k um^2.

## Results (signoff, 9 corners nom/min/max x tt/ss/ff, job 20261129-121218-000a)
- 1426 std cells excl. fill (2696 incl.), std-cell area 12421 um^2 (149 flops 3915 um^2, 357 repair buffers
  1789 um^2, 60 clock buffers, 21 antenna diodes), utilisation 75.8 % of the 16385 um^2 core, die 21025 um^2
- setup WNS +9.16 ns (max_ss_100C_1v60), tt +12.40 ns, ff +13.72 ns; TNS 0
- hold WNS +0.107 ns (min_ff_n40C_1v95); TNS 0; 0 setup / 0 hold violations at all corners
- routing DRC 0, Magic DRC 0, KLayout DRC 0, LVS 0 errors, antenna 0, max slew 0, max cap 0
- max fanout 1: clkbuf_0_clk (clkbuf_16, CTS root) drives 16 next-level clock buffers > MAX_FANOUT_CONSTRAINT 10,
  slew 0.20 ns at ss, no slew / cap violation -> accepted (same as dig_spi_slave / dig_apb_i2c_master)
- power 1.17 mW (tt, generic activity)
- After import_layout into sky130_dig_ip: run_checks KLayout DRC 0, Magic DRC 0 (no Undine LVS: RTL cell, no
  schematic; LibreLane netgen LVS clean).
- Changeset left open (not applied) for the coordinator.
