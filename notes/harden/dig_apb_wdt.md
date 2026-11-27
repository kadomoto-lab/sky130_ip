# dig_apb_wdt hardening (LibreLane, sky130_fd_sc_hd)

Changeset cs-6672d5 ("Harden dig_apb_wdt"), flow `flows/dig_apb_wdt.yaml`, final run 20261123-162852-0007.

## Flow
- clock clk, 20 ns (50 MHz), no relaxation
- floorplan core_util 40 -> die 138.33 x 149.05 um (20618 um2)
- FP_PDN_MULTILAYER false, RT_MAX_LAYER met4 (macro can sit under a met5 grid)
- PL_TARGET_DENSITY_PCT 50, MAX_FANOUT_CONSTRAINT 6, DESIGN_REPAIR_MAX_SLEW_PCT 30, RUN_POST_GRT_DESIGN_REPAIR true
- intent port sides unchanged: APB inputs + clk/rst_n on W, prdata/pready/pslverr/irq/wdt_rst on E

## Iterations
1. util 45, density 55, defaults: 142 max-slew violations at ss_100C (mux select nets behind fanout buffers, 1.04 ns vs 0.75 ns).
2. Three variants in parallel: util45 + fanout6/slew30%/post-GRT repair -> 7 slew; MAX_TRANSITION 0.5 -> 108 slew;
   util40/density50 + fanout6/slew30%/post-GRT repair -> 0 slew (chosen).

## Results (final run)
- 2752 cells (incl. fill/tap), cell area 15885 um2, power 0.99 mW
- setup WNS +3.72 ns, hold WNS +0.108 ns, 0 setup / 0 hold violations (all 9 corners)
- routing DRC 0, Magic DRC 0, KLayout DRC 0, LVS clean, antenna 0
- max slew 0, max cap 0, max fanout 1: clkbuf_0_clk/X (CTS root clkbuf_16 driving 16 clock buffers; clock tree, slew within limits - accepted)
- Undine run_checks after import_layout: KLayout DRC 0, Magic DRC 0
