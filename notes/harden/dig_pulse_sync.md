# dig_pulse_sync: LibreLane hardening

Changeset cs-af45de ("Harden dig_pulse_sync", session harden-dig_pulse_sync), flow `flows/dig_pulse_sync.yaml`,
final run job 20261129-121258-0001 (Undine server :8704, LibreLane in podman). Imported into sky130_dig_ip.

## Intent
- Ports: src_clk, src_rst_n, src_pulse, dst_clk, dst_rst_n on W; src_busy, dst_pulse on E.
- Supplies: VPWR (supply), VGND (ground).

## Constraints (two asynchronous clocks)
- Custom SDC `flows/dig_pulse_sync.sdc` (on disk in the project, outside the changeset; used as PNR_SDC_FILE and
  SIGNOFF_SDC_FILE by absolute path), based on LibreLane base.sdc: clocks src_clk and dst_clk, both 20 ns (50 MHz,
  no relaxation), `set_clock_groups -asynchronous` between them, so the CDC paths src_tgl -> dst_sr[0] and
  dst_sr[2] -> ack_sr[0] (2-flop synchronizer inputs) are not timed. IO delays per domain: src_rst_n / src_pulse /
  src_busy on src_clk, dst_rst_n / dst_pulse on dst_clk. Same env variables (IO_DELAY_CONSTRAINT, MAX_*, uncertainty,
  derate) as base.sdc.
- CLOCK_PORT [src_clk, dst_clk] (variable overrides the flow clock port) so CTS builds a tree per clock.

## Flow
- die 40 x 40 um (core 28.5 x 16.3 um, 465 um2); PL_TARGET_DENSITY_PCT 50.
- RT_MAX_LAYER met4, FP_PDN_MULTILAYER false (fits under a met5 grid), PDN pitch 20 / offset 5 / width 1.6 (V and H).
- RUN_POST_GRT_DESIGN_REPAIR / RUN_POST_GRT_RESIZER_TIMING true, DESIGN_REPAIR_MAX_SLEW_PCT 30,
  GRT_DESIGN_REPAIR_MAX_SLEW_PCT 20, EXTRA_EXCLUDED_CELLS clkdlybuf4s*, buf_1, clkbuf_1 (as dig_spi_slave).
- CTS_ROOT_BUFFER clkbuf_4, CTS_CLK_BUFFERS [clkbuf_4, clkbuf_2].
  Why: the defaults (root clkbuf_16, clkbuf_8) for two clocks with 2 + 4 sinks put 8 clock buffers of 165 um2 into
  the 465 um2 core and detailed placement after CTS failed (DPL-0036) on 40 x 40; with small buffers the clock
  buffers take 60 um2 and 40 x 40 closes.
- DRT_THREADS / ROUTING_CORES 4.

## Iterations
| run | die | change | result |
|---|---|---|---|
| 120809-001e | 30 x 30 | defaults (as above, default CTS buffers) | GPL-0301 utilization 160 % |
| 120802-0007 | 40 x 40 | same | DPL-0036 after CTS (clkbuf_16 / clkbuf_8 tree) |
| 120813-0000 | 50 x 50 | same | clean |
| 121012-000e | 45 x 45 | same | clean |
| 120956-0001 | 40 x 40 | CTS root clkbuf_4, buffers clkbuf_4 / clkbuf_2 | clean (temporary flow dig_pulse_sync_d40s) |
| **121258-0001** | 40 x 40 | same config as final flow `dig_pulse_sync` | **clean, imported** |

## Results (signoff, job 20261129-121258-0001)
- 35 std cells excl. fill / decap, incl. 8 tap cells: 6 dfrtp_2, 3 xor2_2, 8 clock buffers (clkbuf_4: 6 tree + 2 clkload),
  9 timing-repair buffers (3 dlygate4sd3_1 input buffers, 2 clkbuf_2 output buffers, 4 dlygate4sd3_1 hold buffers from
  resizertimingpostcts), 1 antenna diode, 8 taps (6 + 3 + 8 + 9 + 1 + 8 = 35). Std-cell area 359 um2 incl. the taps
  (10 um2); 70 instances / 465 um2 incl. the 35 fill / decap cells (106 um2); util 77 % of the core.
  Synthesis alone: 206 um2.
- Setup WNS +13.63 ns (max_ss_100C_1v60), hold WNS +0.310 ns (min_ff_n40C_1v95); 0 setup / 0 hold violations at all
  9 corners (setup tt +14.6, ff +15.0; hold ss +1.44, tt +0.59).
- Routing DRC 0, Magic DRC 0, KLayout DRC 0, LVS 0 errors, antenna 0, max slew 0, max cap 0, max fanout 0.
- Power 0.088 mW (tt, generic activity).
- Undine run_checks after import_layout: KLayout DRC 0, Magic DRC 0 (no schematic, so no LVS in Undine; LibreLane
  netgen LVS clean).
- Changeset not applied by the agent (the coordinator applies it); flows/dig_pulse_sync.sdc must stay on disk at
  the absolute path the flow names.
