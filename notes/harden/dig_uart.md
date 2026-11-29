# dig_uart: LibreLane hardening (LibreLane in podman, sky130A / sky130_fd_sc_hd)

Changeset cs-a5d930 ("Harden dig_uart", session harden-dig_uart), flow `flows/dig_uart.yaml`,
final run job 20261129-121244-0004 (Undine server :8704). Imported with import_layout into sky130_dig_ip.

## Intent
- Ports (existing intent): clk, rst_n, baud_div, tx_en, rx_en, tx_wdata, tx_push, rx_pop, frame_err_clr,
  overrun_clr, rxd on W; tx_full, tx_empty, tx_idle, rx_rdata, rx_empty, rx_full, frame_err, overrun, txd on E.
- Supplies: VPWR (supply), VGND (ground) added.
- RTL: dig_uart.sv + dig_comms_fifo.sv (DEPTH 8). Yosys synthesis check: ~9480 um2 (66 % sequential).

## Flow (final)
- clock clk, 20 ns (50 MHz, not relaxed)
- floorplan core_util 60 % -> die 147.1 x 157.8 um (core 18455 um2), PL_TARGET_DENSITY_PCT 70
- small macro: FP_PDN_MULTILAYER false, RT_MAX_LAYER met4 (can sit under a met5 grid)
- CTS_SINK_CLUSTERING_SIZE 10 (as in dig_apb_uart: keeps clock leaf fanout <= MAX_FANOUT 10)
- EXTRA_EXCLUDED_CELLS: sky130_fd_sc_hd__clkdlybuf4s*, buf_1, clkbuf_1 (weak port / fanout buffers that fail
  the 0.75 ns slew limit at ss_100C_1v60, see dig_spi_slave / dig_apb_uart)
- RUN_POST_GRT_DESIGN_REPAIR true, DESIGN_REPAIR_MAX_SLEW_PCT / GRT_DESIGN_REPAIR_MAX_SLEW_PCT 40
- DRT_THREADS / ROUTING_CORES 8
- Settings taken from dig_apb_uart (which contains this core); only the utilisation / density were raised.

## Iterations (all 20 ns, same repair settings unless noted; each run ~1-3 min)
| job | variant | core_util / density | die (um) | result |
|---|---|---|---|---|
| 120745-002c | a | 45 / 55 | 168.2 x 178.9 | clean |
| 120755-001c | b | 50 / 60 | 160.1 x 170.8 | clean |
| 120802-0013 | c | 45 / 55, RSZ_CORNERS tt+ss+ff, slew 50/40 | 168.2 x 178.9 | clean |
| 120948-0004 | d | 55 / 65 | 153.2 x 163.9 | 9 max slew (ss corners only) |
| 120954-0006 | e | 60 / 70 | 147.1 x 157.8 | clean |
| **121244-0004** | final `dig_uart` (= e) | 60 / 70 | 147.1 x 157.8 | clean (same result as e) |
The temporary variant flows dig_uart_a..e were deleted from the changeset; only flows/dig_uart.yaml stays.
The d result shows util 55-60 is close to the slew limit at ss; e / final are clean at all corners.

## Results (signoff, job 20261129-121244-0004)
- 1478 std cells (2554 instances incl. tap / fill), std-cell area 15201 um2, utilisation 82 %
  (223 flops, 241 hold buffers, 34 clock buffers)
- setup WNS +6.41 ns (max_ss_100C_1v60), +11.3 ns tt, +13.0 ns ff; hold WNS +0.102 ns (min_ff_n40C_1v95),
  +0.31 ns tt, +0.86 ns ss; 0 setup / 0 hold violations at all 9 corners
- routing DRC 0, Magic DRC 0, KLayout DRC 0, LVS 0 errors, antenna 0 (1 diode)
- max slew 0, max cap 0, max fanout 0 (all corners)
- power 1.85 mW (tt, LibreLane default activity)
- Undine run_checks after import_layout: KLayout DRC 0, Magic DRC 0 (no Undine LVS: RTL cell without schematic;
  LibreLane netgen LVS clean)
- Changeset not applied by the agent (left open for the coordinator).
