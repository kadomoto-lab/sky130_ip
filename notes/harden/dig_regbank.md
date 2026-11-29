# dig_regbank: LibreLane hardening

Changeset cs-723266 ("Harden dig_regbank", session harden-dig_regbank), flow `flows/dig_regbank.yaml`, imported job
20261129-121357-0004 (run under the temporary flow name `dig_regbank_l`, same config as the final flow).
Default parameters: NREG 16, NSTAT 4, AW 7, STAT_SYNC 1 (dig_sync2 on stat), RD_REG 0 (combinational rdata).

## Intent
- Port sides: W = clk, rst_n, addr[6:0], wdata[7:0], we, re; E = rdata[7:0], cfg_wr[15:0];
  N = cfg[127:0] (the 128 register outputs get an edge of their own, as in dig_apb_regbank);
  S = stat[31:0], stat_rd[3:0].
- Supplies: VPWR (supply), VGND (ground).

## Flow
- clock clk, 20 ns (50 MHz), no relaxation; die 145 x 145 um (core 16385 um^2).
- PDN for a macro under a met5 grid: FP_PDN_MULTILAYER false, RT_MAX_LAYER met4, FP_PDN_VPITCH 50,
  FP_PDN_VOFFSET 10, FP_PDN_VWIDTH 1.6; PL_TARGET_DENSITY_PCT 55.
- Repair settings (from dig_apb_regbank): EXTRA_EXCLUDED_CELLS [sky130_fd_sc_hd__clkdlybuf4s*];
  RUN_POST_GRT_DESIGN_REPAIR true; DESIGN_REPAIR_MAX_SLEW_PCT 60, GRT_DESIGN_REPAIR_MAX_SLEW_PCT 60;
  RSZ_CORNERS [nom_tt, max_ss, min_ff, nom_ff, max_ff]; CTS_SINK_CLUSTERING_SIZE 8, CTS_SINK_CLUSTERING_MAX_DIAMETER 40.
- MAX_FANOUT_CONSTRAINT 8 (new): with the default 10 the resizer left one or two data fanout buffers
  (fanout358/362/363, not the clock tree) at fanout 11 after post-GRT repair, at all 9 corners. With 8 it buffers to 8,
  and the CTS root also passes (0 fanout violations).
- DRT_THREADS / ROUTING_CORES 8.

## Iterations
| die (um) | change | result |
|---|---|---|
| 105 | apb_regbank settings | GPL: utilization 129 % (synthesis alone 8656 um^2, 64 % flops: 212 flops) |
| 120 | same; and + excluded buf_1 / clkbuf_1 | DPL failed (utilization 81 % at floorplan) |
| 140 | same | clean except 2 max fanout (data fanout buffers at 11) |
| 150 | same | clean except 1 max fanout (data fanout buffer at 11) |
| 140 | MAX_FANOUT_CONSTRAINT 8 | fanout 0, but 5 max slew at max_ss (0.785 ns > 0.75, fanout buffer tree) |
| 140 | fanout 8 + slew margin 70/70; fanout 8 + excluded buf_1 / clkbuf_1 | DPL failed / GRT congestion |
| 130 | fanout 8 | DPL failed |
| 150 | fanout 8 + slew 70/70 | GRT congestion |
| 150 | fanout 8 | all clean (2828 instances, die 22500 um^2) |
| **145** | fanout 8 | **all clean -> final** |

## Results (job 20261129-121357-0004)
- 1339 std cells (2438 instances with fill), std-cell area 13059 um^2, utilization 79.7 % of core
  (212 flops 5570 um^2; 530 timing-repair buffers 3307 um^2, 160 of them hold buffers; 53 clock buffers / inverters).
  Most of the growth over synthesis is I/O and fanout buffers on the 207 pins and the 16-way write-data / address fanout.
- Setup WNS +3.57 ns (max_ss_100C_1v60; tt +7.7, ff +9.3), hold WNS +0.292 ns (min_ff_n40C_1v95);
  0 setup / 0 hold violations at all 9 corners.
- Routing DRC 0, Magic DRC 0, KLayout DRC 0, LVS 0 errors, antenna 0 (1 diode).
- Max slew / cap / fanout violations: 0 / 0 / 0. Power ~1.46 mW (tt, default activity).
- Undine run_checks after import_layout: KLayout DRC 0, Magic DRC 0 (no schematic, so no Undine LVS; LibreLane netgen LVS clean).
