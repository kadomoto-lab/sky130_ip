# dig_sar_ctrl: hardened with LibreLane (2026-11-23)

Changeset cs-c94cad (Undine server :8701). Flow: `flows/dig_sar_ctrl.yaml`. Parameters: defaults (N=8, SAMPLE_CYCLES=2).

## Flow settings
- top sky130_dig_ip/dig_sar_ctrl, clock `clk` 10 ns (100 MHz), no relaxation needed
- die 90 x 90 um (absolute), PL_TARGET_DENSITY_PCT 50 -> instance utilization 41 %
- PDN for a macro under a met5 grid: RT_MAX_LAYER met4, FP_PDN_MULTILAYER false,
  FP_PDN_V/HPITCH 25, V/HOFFSET 5, VWIDTH 1.6
- DESIGN_REPAIR_MAX_SLEW_PCT 30, GRT_DESIGN_REPAIR_MAX_SLEW_PCT 30 (extra repair margin)
- intent: inputs clk/rst_n/start/cmp on W, outputs sample/dac/dout/done/busy on E;
  supplies VPWR (supply) / VGND (ground) -> VDD_NETS / GND_NETS

## Iterations
1. run 20261123-162427-0000: die 70x70, density 55 -> utilization 78 %, 11 max-slew violations
   (0.760 vs 0.750 ns limit, one fanout buffer net, max_ss_100C_1v60 only). Otherwise clean.
2. run 20261123-162608-000d: die 90x90, density 50, slew repair margin 30 % -> all clean.

## Results (final run 20261123-162608-000d)
- cells 1141 (incl. fill/tap/decap), cell area 5349 um^2, die 8100 um^2, utilization 41 %
- setup WNS +3.86 ns, hold WNS +0.116 ns (worst over all signoff corners); 0 setup / 0 hold violations
- routing DRC 0, Magic DRC 0, KLayout DRC 0, LVS (netgen) 0 errors, antenna 0 (no diodes needed)
- max slew / cap / fanout violations: 0 / 0 / 0
- power ~0.95 mW (LibreLane default activity, tt)
- imported into sky130_dig_ip (dig_sar_ctrl + used hd std cells); Undine run_checks: KLayout DRC 0, Magic DRC 0
  (no Undine LVS: the cell has RTL, no schematic; LibreLane's netgen LVS is clean)
