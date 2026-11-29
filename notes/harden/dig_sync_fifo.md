# dig_sync_fifo: LibreLane hardening

Changeset cs-9ba4f5 ("Harden dig_sync_fifo"), flow `flows/dig_sync_fifo.yaml`, final run job 20261129-121416-001b
(server :8704, LibreLane in podman). Default parameters WIDTH 8, DEPTH 16 (128 storage flops + pointers / count).

## Intent
- Ports (already in the intent): clk, rst_n, clr, wr_en, wdata[7:0], rd_en on W; rdata[7:0], full, empty,
  count[4:0], overflow, underflow on E.
- Supplies added: VPWR (supply), VGND (ground).

## Flow
- clock clk, 20 ns (50 MHz, no relaxation needed).
- floorplan core_util 55 % -> die 117.8 x 128.5 um (15140 um2); PL_TARGET_DENSITY_PCT 65.
- Macro PDN: RT_MAX_LAYER met4, FP_PDN_MULTILAYER false (fits under a met5 grid), PDN pitch 25 / offset 5 / width 1.6.
- RUN_POST_GRT_DESIGN_REPAIR / RUN_POST_GRT_RESIZER_TIMING true; DESIGN_REPAIR_MAX_SLEW_PCT 50,
  GRT_DESIGN_REPAIR_MAX_SLEW_PCT 40, (GRT_)DESIGN_REPAIR_MAX_CAP_PCT 30,
  RSZ_CORNERS [nom_tt_025C_1v80, nom_ss_100C_1v60, max_ss_100C_1v60, nom_ff_n40C_1v95] (as dig_apb_i2c_master).
- EXTRA_EXCLUDED_CELLS: clkdlybuf4s*, buf_1, clkbuf_1 (as dig_spi_slave). DRT_THREADS / ROUTING_CORES 8.
- Why the stronger slew repair: the read mux (rdata = mem[rptr], rptr bits select 16 x 8 entries) and the write
  enables / wdata fan out widely; at a compact die the ss_100C_1v60 RCX slews exceeded 0.75 ns with the default
  30/20 % margins.

## Iterations (all 20 ns, all other checks clean)
| run | core_util / density | slew margins | die (um) | max slew viol |
|---|---|---|---|---|
| 120755-0056 | 45 / 60 | 30/20 | 129.1 x 139.8 | 0 |
| 120802-003b | 40 / 55 | 50/40 + RSZ_CORNERS | larger | 0 |
| 120949-0018 | 55 / 65 | 30/20 | 117.8 x 128.5 | 10 |
| 120951-0009 | 60 / 70 | 30/20 | 113.3 x 124.0 | 65 |
| 121214-0001 | 52 / 62 | 50/40 + RSZ_CORNERS | 120.8 x 131.6 | 0 |
| 121218-0011 (temp flow dig_sync_fifo_u55s) | 55 / 65 | 50/40 + RSZ_CORNERS | 117.8 x 128.5 | 0 |
| **121416-001b** (final flow name, same config) | 55 / 65 | 50/40 + RSZ_CORNERS | 117.8 x 128.5 | **0** |

Temporary variant flow files were removed; only flows/dig_sync_fifo.yaml remains.

## Results (signoff, job 20261129-121416-001b)
- 859 std cells (excl. fill / tap / decap; 143 flops, 216 repair buffers, 21 clock buffers, 3 antenna diodes),
  std-cell area 8750.9 um2, core 11320.9 um2, utilisation 77.3 %. Yosys synthesis alone: 6268.5 um2 (50 % flops).
- Setup WNS +5.77 ns (max_ss_100C_1v60; tt +10.8, ff +12.5), hold WNS +0.110 ns (min_ff_n40C_1v95);
  0 setup / 0 hold violations at all 9 corners.
- Routing DRC 0, Magic DRC 0, KLayout DRC 0, LVS 0 errors, antenna 0, max slew 0, max cap 0.
- Max fanout: 1 (clock root clkbuf_0_clk, clkbuf_16 driving 16 next-level clock buffers, limit 10) at all corners:
  CTS tree root, slew 0.197 ns at max_ss; accepted as in the other notes.
- Power 1.09 mW (tt, default activity).
- Undine run_checks after import_layout: KLayout DRC 0, Magic DRC 0 (no schematic, so no LVS in Undine;
  LibreLane netgen LVS clean).
