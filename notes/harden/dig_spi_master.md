# dig_spi_master: LibreLane hardening

Changeset cs-c1d861 ("Harden dig_spi_master", session harden-dig_spi_master), flow `flows/dig_spi_master.yaml`,
final run job 20261129-121041-000d (server :8704, LibreLane in podman).

## Intent
- Ports: clk, rst_n, configuration (cpol, cpha, lsb_first, len[1:0], div[15:0]), start, tx_data[31:0], cs_en[3:0],
  miso on W (61 pins); rx_data[31:0], busy, done, cs_n[3:0], sclk, mosi on E (40 pins);
  101 signal pins in all (103 labels incl. VPWR / VGND).
- Supplies: VPWR (supply), VGND (ground) (added in this changeset).

## Flow
- top sky130_dig_ip/dig_spi_master (RTL dig_spi_master.sv), clock clk, 20 ns (50 MHz, no relaxation).
- Yosys synthesis check: 6724 um2 (53 % flops). (LibreLane's own synthesis step in the final run reports 7958.9 um2,
  of which 143 dfrtp_2 = 3757.4 um2, 47 %.)
- floorplan core_util 45 -> die 144.03 x 154.75 um; PL_TARGET_DENSITY_PCT 60.
- RT_MAX_LAYER met4, FP_PDN_MULTILAYER false (fits under a met5 grid), PDN pitch 25 / offset 5 / width 1.6 (V and H).
- Repair: RSZ_CORNERS [nom_tt_025C_1v80, nom_ss_100C_1v60, max_ss_100C_1v60, nom_ff_n40C_1v95],
  DESIGN_REPAIR_MAX_SLEW_PCT 50, RUN_POST_GRT_DESIGN_REPAIR / RUN_POST_GRT_RESIZER_TIMING true,
  GRT_DESIGN_REPAIR_MAX_SLEW_PCT 40, EXTRA_EXCLUDED_CELLS clkdlybuf4s*, buf_1, clkbuf_1.
- DRT_THREADS / ROUTING_CORES 8. Runtime ~71 s per run (status.json: 70.7-78.6 s for the va / vb / vc / final runs).

## Iterations (run in parallel as temporary flows dig_spi_master_va / _vb / _vc, deleted afterwards)
| run | change | max slew | result |
|---|---|---|---|
| va 120707-000c | dig_spi_slave settings (tt-only repair, slew margin 30/20 %, util 45) | 20 at max_ss (0.785 ns on the shift-register mux A1 pins behind fanout133, and the rst_n fanout tree 0.760 ns, limit 0.75) | setup +5.40, rest clean |
| **vb 120735-000f** | + RSZ_CORNERS tt/ss/ff, slew margin 50/40 % | **0** | clean, setup +3.75 |
| vc 120755-007b | util 40, ss-only RSZ_CORNERS, margin 50/50, MAX_FANOUT 8 / CTS cluster 8 | 0 | clean but larger die (152 x 163 um), hold only +0.020 ns |

vb was taken (smaller die, better hold margin) and re-run under the final flow name (identical results).

## Results (signoff, job 20261129-121041-000d)
- 1215 std cells excl. fill / decap, incl. 250 tap cells (2924 instances in all), std-cell area 11757.5 um2 incl. taps
  (143 flops, 432 logic cells, 366 repair buffers, 18 clock buffers, 6 antenna diodes, 250 taps), core 17356.6 um2, die 22288.6 um2,
  utilisation 67.7 %.
- Setup WNS +3.75 ns (max_ss_100C_1v60; tt +10.7, ff +11.0), hold WNS +0.106 ns (min_ff_n40C_1v95);
  0 setup / 0 hold violations at all 9 corners.
- Routing DRC 0, Magic DRC 0, KLayout DRC 0, LVS 0 errors, antenna 0, max slew 0, max cap 0.
- Max fanout 1: clkbuf_0_clk (CTS root, clkbuf_16) drives 16 clock buffers vs limit 10, at all corners;
  H-tree root, no slew / cap violation -> accepted (as in the other notes).
- Power 0.91 mW (tt, default activity).
- Undine run_checks after import_layout(job=20261129-121041-000d): KLayout DRC 0, Magic DRC 0 (no schematic, so no
  LVS in Undine; LibreLane netgen LVS clean).
- Changeset left open for the coordinator to apply.
