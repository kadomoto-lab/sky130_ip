# dig_wdt: LibreLane hardening

Changeset cs-4f1b07 ("Harden dig_wdt", session harden-dig_wdt), flow `flows/dig_wdt.yaml`, final run job
20261129-121244-0019 (Undine server :8704, LibreLane in podman). Watchdog core used inside dig_apb_wdt.

## Intent
- Ports unchanged: clk, rst_n, en, rst_en, load[31:0], warn[31:0], kick on W (69 pins); count[31:0], warn_pulse,
  timeout, wdt_rst on E (35 pins).
- Supplies added: VPWR (supply), VGND (ground).

## Flow
- clock clk, 20 ns (50 MHz, no relaxation needed; setup slack +7.8 ns at max_ss_100C_1v60).
- floorplan core_util 55 -> die 83.69 x 94.41 um (7901 um2), PL_TARGET_DENSITY_PCT 65.
  Synthesis alone (yosys, tt lib): 211 cells, 2308 um2.
- RT_MAX_LAYER met4, FP_PDN_MULTILAYER false (fits under a met5 grid), PDN pitch 25 / offset 5 / width 1.6 (V and H).
- RUN_POST_GRT_DESIGN_REPAIR / RUN_POST_GRT_RESIZER_TIMING true, DESIGN_REPAIR_MAX_SLEW_PCT 50,
  GRT_DESIGN_REPAIR_MAX_SLEW_PCT 40.
- EXTRA_EXCLUDED_CELLS: sky130_fd_sc_hd__clkdlybuf4s*, buf_1, clkbuf_1 (as dig_spi_slave).
- DRT_THREADS / ROUTING_CORES 8. A full run takes ~1 min.

## Iterations (all 20 ns, all 9 corners)
| flow (temporary) | core_util / density | slew margin | die (um) | result |
|---|---|---|---|---|
| dig_wdt_b | 35 / 55 | 30/20 | 11521 um2 | clean |
| dig_wdt_c | 40 / 55 | 50/40, fanout 8 | 10291 um2 | clean |
| dig_wdt_a | 45 / 60 | 30/20 | 91.4 x 102.1 | clean |
| dig_wdt_g | 50 / 62 | 30/20 | 87.2 x 98.0 | clean |
| dig_wdt_d | 55 / 65 | 30/20 | 83.7 x 94.4 | 7 max slew at max_ss_100C_1v60 |
| **dig_wdt_f** | 55 / 65 | 50/40 | 83.7 x 94.4 | **clean (chosen)** |
| dig_wdt_e | 62 / 72 | 30/20 | - | floorplan failed: W side 69 pins / 66 slots |

The cell is pin-limited on W (load + warn = 64 bits there): util ~55 % is about the smallest die whose W edge still
holds the 69 pins; the larger slew margin (50/40, as dig_apb_i2c_master) removes the 7 ss slew violations of d.
Variant flows were deleted from the changeset; only flows/dig_wdt.yaml (= variant f) remains.

## Results (signoff, job 20261129-121244-0019)
- 488 std cells (735 instances incl. fill/tap; 39 flops, 131 repair buffers, 11 clock buffers, 5 antenna diodes),
  std-cell area 4398 um2, core 5107 um2, utilisation 86 %.
- Setup WNS +7.83 ns (max_ss_100C_1v60; tt +13.0 ns), hold WNS +0.125 ns (min_ff_n40C_1v95);
  0 setup / 0 hold violations at all 9 corners.
- Routing DRC 0, Magic DRC 0, KLayout DRC 0, LVS 0 errors, antenna 0.
- Max slew 0, max cap 0, max fanout 0 at all 9 corners (no exceptions).
- Power 0.39 mW (tt, default activity).
- Undine run_checks after import_layout (cs-4f1b07): KLayout DRC 0, Magic DRC 0 (no schematic, so no Undine LVS;
  LibreLane netgen LVS clean).
