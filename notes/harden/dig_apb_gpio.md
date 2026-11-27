# dig_apb_gpio hardening (LibreLane, SKY130A sky130_fd_sc_hd)

Changeset cs-e65cba ("Harden dig_apb_gpio"), flow `flows/dig_apb_gpio.yaml`, final run job 20261123-163800-000f.

## Intent
- Ports: APB (clk, rst_n, psel, penable, pwrite, paddr, pwdata, prdata, pready, pslverr) on W;
  GPIO pins (gpio_in, gpio_out, gpio_oe) and irq on E.
- Supplies: VPWR (supply), VGND (ground).

## Flow
- clock clk, 20 ns (50 MHz, no relaxation needed)
- die 200 x 200 um (std-cell utilization 57.6 % incl. repair buffers / taps; logic alone ~10000 um2 ~ 30 %)
- FP_PDN_MULTILAYER false, RT_MAX_LAYER met4 (met4 straps only, can sit under a met5 grid),
  FP_PDN_VPITCH 40 / VOFFSET 10 / VWIDTH 1.6, PL_TARGET_DENSITY_PCT 55
- MAX_FANOUT_CONSTRAINT 8, CTS_SINK_CLUSTERING_SIZE 8 (clock leaf buffers had fanout 12 > limit)
- DESIGN_REPAIR_MAX_SLEW_PCT 70, DESIGN_REPAIR_MAX_CAP_PCT 30, RUN_POST_GRT_DESIGN_REPAIR true,
  GRT_DESIGN_REPAIR_MAX_SLEW_PCT 70, GRT_DESIGN_REPAIR_MAX_CAP_PCT 30
  (why: post-GRT STA showed 0 slew violations, but signoff RCX after detailed routing showed 400+ max-slew
  violations (limit 0.75 ns) on buf_1 fanout buffers driving the register-select mux S pins; the large repair
  margins make the resizer size them for the routed RC.)

## Iterations
| run | die | change | max slew viol | fanout viol |
|---|---|---|---|---|
| 162527-0009 | 180 | defaults | 472 | 8 |
| 162911-0003 / 162919-0002 | 220 / 200 | fanout 8, post-GRT repair, slew 30/20 % | 420 / 511 | 23 / 22 |
| 163351-000b / 163357-0007 / 163403-0005 | 200 / 180 / 200 d70 | fanout 10, cluster 10, slew 50/50 % | 28 / 43 / 25 | 0 |
| **163800-000f** | 200 | fanout 8, cluster 8, slew 70/70 % | **0** | **0** |

## Results (final run)
- 2184 std cells (6372 incl. fill), std-cell area 19206 um2, core 33345 um2, die 40000 um2
- setup WNS +3.37 ns, hold WNS +0.119 ns over all 9 corners (nom/min/max x tt/ss/ff); 0 setup / hold violations
- Magic DRC 0, KLayout DRC 0, LVS 0 errors, routing DRC 0, antenna 0 (17 antenna diodes)
- max slew 0, max cap 0, max fanout 0; power 1.37 mW (typ)
- Undine run_checks after import_layout: KLayout DRC 0, Magic DRC 0 (no Undine LVS: the cell has no schematic;
  LibreLane netgen LVS clean).
- Changeset apply: not done by the agent (the apply call was blocked by the permission classifier); apply cs-e65cba manually.
