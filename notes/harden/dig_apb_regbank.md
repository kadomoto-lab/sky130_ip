# dig_apb_regbank: LibreLane hardening

Changeset cs-dd224d ("Harden dig_apb_regbank"), flow `flows/dig_apb_regbank.yaml`, final run 20261123-165026-000c.

## Intent
- Port sides: W = clk, rst_n, psel, penable, pwrite, paddr[11:0], pwdata[31:0]; E = prdata[31:0], pready, pslverr;
  N = cfg[127:0], cfg_wr[15:0] (moved from E so the 144 register outputs do not crowd one edge);
  S = stat[31:0], stat_rd[3:0] (moved from W/E).
- Supplies: VPWR (supply), VGND (ground).

## Flow
- clock clk, 20 ns (50 MHz), no relaxation; die 150 x 150 um (core 17760 um^2).
- PDN for a macro under a met5 grid: FP_PDN_MULTILAYER false, RT_MAX_LAYER met4, FP_PDN_VPITCH 50,
  FP_PDN_VOFFSET 10, FP_PDN_VWIDTH 1.6; PL_TARGET_DENSITY_PCT 55.
- Repair settings (why):
  - EXTRA_EXCLUDED_CELLS [sky130_fd_sc_hd__clkdlybuf4s*]: the resizer used these weak delay buffers as fanout buffers
    (write-data / address nets to 16 registers) -> max slew violations.
  - RUN_POST_GRT_DESIGN_REPAIR true; DESIGN_REPAIR_MAX_SLEW_PCT 60, GRT_DESIGN_REPAIR_MAX_SLEW_PCT 60;
    RSZ_CORNERS [nom_tt, max_ss, nom_ff, min_ff, max_ff]: repair at tt only left 50-130 slew violations at ss;
    repairing only at ss broke hold at ff, so tt + ss + ff.
  - CTS_SINK_CLUSTERING_SIZE 8, CTS_SINK_CLUSTERING_MAX_DIAMETER 40: default clusters gave 12-13 sinks per leaf
    buffer (max fanout 10 violations).
  - (DESIGN_REPAIR_MAX_WIRE_LENGTH 60 and MAX_FANOUT_CONSTRAINT 6 were tried: routing congestion, dropped.)

## Results (run 20261123-165026-000c)
- 1447 std cells (2788 instances with fill/tap), std-cell area 13629 um^2, utilization 77% of core
  (synthesis alone ~7.8k um^2; the rest is I/O buffers on 263 pins and repair buffers).
- Setup WNS +3.09 ns (max_ss_100C_1v60; worst path paddr -> prdata, comb read with generic 20% I/O delays),
  hold WNS +0.29 ns (min_ff_n40C_1v95); 0 setup / 0 hold violations at all 9 corners.
- Routing DRC 0, Magic DRC 0, KLayout DRC 0, LVS 0 errors, antenna 0 violating nets (4 diodes).
- Max slew / cap / fanout violations: 0 / 0 / 0. Power ~1.07 mW (tt).
- Undine run_checks after import_layout: KLayout DRC 0, Magic DRC 0 (no schematic, so no Undine LVS; LibreLane LVS clean).
