# dig_comms_fifo: LibreLane hardening

Changeset cs-a7bf70 ("Harden dig_comms_fifo", session harden-dig_comms_fifo, Undine server :8704), flow
`flows/dig_comms_fifo.yaml`, imported job 20261129-121022-0005 (run under the temporary flow name
`dig_comms_fifo_d90`, same config as the final flow).

## Intent
- Default parameters WIDTH 8, DEPTH 8 (64 storage flops without reset + 10 pointer / count flops).
- Ports: clk, rst_n, clr, push, wdata[7:0], pop on W; rdata[7:0], full, empty, count[3:0] on E.
- Supplies: VPWR (supply), VGND (ground) (added in this changeset; the sides were already in the intent).

## Flow
- clock clk, 20 ns (50 MHz, no relaxation; ss setup slack is +8.7 ns).
- die 0 0 90 90 um (core 5349 um2), PL_TARGET_DENSITY_PCT 70. LibreLane synthesis gives 3401 um2 of cells
  (240 cells; the plain Yosys check of CONVENTIONS.md gives 2933 um2), so the cell is area- not pin-limited
  (27 pins on two sides fit easily).
- Macro PDN: RT_MAX_LAYER met4, FP_PDN_MULTILAYER false, PDN pitch 25 / offset 5 / width 1.6 (V and H).
- Repair as dig_spi_slave: RUN_POST_GRT_DESIGN_REPAIR / RUN_POST_GRT_RESIZER_TIMING true,
  DESIGN_REPAIR_MAX_SLEW_PCT 30, GRT_DESIGN_REPAIR_MAX_SLEW_PCT 20,
  EXTRA_EXCLUDED_CELLS sky130_fd_sc_hd__clkdlybuf4s*, buf_1, clkbuf_1. DRT_THREADS / ROUTING_CORES 8.

## Iterations (all 20 ns, run in parallel)
| run | die | density | result |
|---|---|---|---|
| 120846-0005 | 70 x 70 | 60 | GPL-0301 utilization 150 % (core only ~3000 um2) |
| 120851-0001 | 80 x 80 | 60 | GPL-0301 utilization 104 % (core 3915 um2, 87 % util) |
| 120854-001d | core_util 45 (103 x 103) | 60 | clean (only CTS root fanout) |
| 121018-0004 | 95 x 95 | 60 | clean (only CTS root fanout) |
| **121022-0005** | **90 x 90** | **70** | **clean (only CTS root fanout) -> final** |
| 121135-0001 | 85 x 85 | 78 | DPL-0036 detailed placement failed |

No slew / cap / hold problem showed up in any variant that placed, so the dig_spi_slave repair settings were kept as is.

## Results (signoff, job 20261129-121022-0005)
- 446 std cells (662 instances incl. fill/tap), std-cell area 4737 um2 (74 flops 1624 um2, 104 repair buffers
  918 um2, 24 clock buffers 298 um2), die 8100 um2, final utilisation 88.6 %; 11 antenna diodes.
- Setup WNS +8.72 ns (max_ss_100C_1v60; tt +12.0, ff +13.3), hold WNS +0.116 ns (min_ff_n40C_1v95);
  0 setup / 0 hold violations at all 9 corners.
- Routing DRC 0, Magic DRC 0, KLayout DRC 0, LVS 0 errors, antenna 0, max slew 0, max cap 0.
- Max fanout: 1 (clock root clkbuf_0_clk, clkbuf_16 driving 16 clkbuf_8, limit 10) at every corner: CTS tree root,
  slew 0.19 ns at ss; accepted as in the other notes.
- Power 0.79 mW (tt, generic activity).
- Undine run_checks after import_layout: KLayout DRC 0, Magic DRC 0 (no schematic, so no LVS in Undine; LibreLane
  netgen LVS clean).
- Temporary flows dig_comms_fifo_{d70,d80,u45,d85,d95,d90} were deleted from the changeset again.
