# dig_apb_uart: hardening (LibreLane 3.0.17, sky130A / sky130_fd_sc_hd)

Changeset cs-f23dfa, flow `flows/dig_apb_uart.yaml`, final run `20261123-163432-0007`.

## Flow settings
- top sky130_dig_ip/dig_apb_uart, clock `clk` 20 ns (50 MHz, not relaxed)
- floorplan core_util 45 % (die 177.7 x 188.5 um), PL_TARGET_DENSITY_PCT 55
- small macro: FP_PDN_MULTILAYER false, RT_MAX_LAYER met4 (can sit under a met5 grid)
- CTS_SINK_CLUSTERING_SIZE 10 (clock leaf fanout was 11-12 > MAX_FANOUT 10)
- EXTRA_EXCLUDED_CELLS: sky130_fd_sc_hd__clkdlybuf4s*, buf_1, clkbuf_1
- RUN_POST_GRT_DESIGN_REPAIR true, DESIGN_REPAIR_MAX_SLEW_PCT / GRT_DESIGN_REPAIR_MAX_SLEW_PCT 40
- intent: port sides as before (APB + clk/rst_n/rxd on W, prdata/pready/pslverr/irq/txd on E);
  supplies VPWR (supply) / VGND (ground) added

## Why the extra variables
The first run (util 45, defaults) had 196 max-slew violations (also at tt) and 3 clock leaf fanout violations.
repair_design / buffer_ports picked the weakest buffers (clkdlybuf4s25_1, later buf_1, then dlygate4sd3_1)
as fanout / input-port buffers for the FIFO read-pointer mux selects and pwdata (fanout 10), and only repaired
slew at the tt corner with a 20 % margin, so ss_100C_1v60 still failed (up to 1.3 ns vs 0.75 ns).
Excluding the weak buffers, repairing again after global routing and a 40 % slew margin removes all of them.

## Results (run 20261123-163432-0007)
- 1683 std cells (4972 instances incl. fill/tap/decap), cell area 27629 um2, utilization 60 % (stdcell)
- setup WNS: +5.37 ns (max_ss_100C_1v60), +8.75 ns tt, +9.85 ns ff; hold WNS: +0.107 ns (min_ff_n40C_1v95),
  +0.32 ns tt, +0.88 ns ss; 0 setup / hold violations at all 9 corners (218 hold buffers)
- routing DRC 0, Magic DRC 0, KLayout DRC 0, LVS 0 errors, antenna 0 (1 diode)
- max slew 0, max cap 0, max fanout 0
- power 1.17 mW (typical, LibreLane default activity)
- Undine run_checks after import_layout: KLayout DRC 0, Magic DRC 0 (no LVS: RTL cell without schematic;
  LibreLane's netgen LVS is clean)
