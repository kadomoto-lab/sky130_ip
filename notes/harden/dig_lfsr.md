# dig_lfsr: LibreLane hardening

Changeset cs-0c7feb ("Harden dig_lfsr", session harden-dig_lfsr, server :8704), flow `flows/dig_lfsr.yaml`,
imported job 20261129-121323-0006 (run under the temporary flow name `dig_lfsr_d100`, same config as the final flow).

## Intent
- Ports from the existing intent: clk, rst_n, sel[1:0], gen_en, gen_init, gen_inv, chk_en, chk_in, chk_inv, chk_clr on W;
  gen_out, chk_err, chk_lock, chk_err_cnt[15:0] on E.
- Supplies added: VPWR (supply), VGND (ground).

## Flow (final)
- clock clk, 20 ns (50 MHz, no relaxation); die 0 0 100 100 um (core 88.8 x 76.2 um = 6761 um2), PL_TARGET_DENSITY_PCT 60.
- Macro PDN: RT_MAX_LAYER met4, FP_PDN_MULTILAYER false, PDN pitch 25 / offset 5 / width 1.6 (V and H).
- Repair: RUN_POST_GRT_DESIGN_REPAIR / RUN_POST_GRT_RESIZER_TIMING true,
  RSZ_CORNERS [nom_tt_025C_1v80, nom_ss_100C_1v60, max_ss_100C_1v60, nom_ff_n40C_1v95],
  DESIGN_REPAIR_MAX_SLEW_PCT 50, GRT_DESIGN_REPAIR_MAX_SLEW_PCT 40.
- EXTRA_EXCLUDED_CELLS: sky130_fd_sc_hd__clkdlybuf4s*, dlygate*, dlymetal*, buf_1, clkbuf_1.
- DRT_THREADS / ROUTING_CORES 4. Runtime ~1 min per run (56-70 s for the runs that completed, status.json).

## Iterations
| job | die | change | result |
|---|---|---|---|
| 120755-003f / 120802-002c | 80 / 70 | first-attempt flows (spi_slave settings) | GPL-0301: utilisation 136 % / 197 % (synthesis is 4531 um2: 95 flops) |
| 120924-0008 | 105 | spi_slave settings | clean except 22 max slew at ss_100C (0.83 ns > 0.75): two fanout buffers fanout30 / fanout34 were dlygate4sd3_1 driving the sel-decoded mux B1 / A2 pins |
| 120926-0004 | 95 | density 65 | DPL-0036 detailed placement failed |
| 121122-000f | 105 | + exclude dlygate* / dlymetal* | clean (CTS-root fanout only) |
| 121123-0004 | 105 | + RSZ_CORNERS ss, slew 50/40 (dlygate allowed) | clean (CTS-root fanout only) |
| 121124-0000 | 100 | exclude dlygate only | 7 max slew at ss |
| **121323-0006** | **100** | **both fixes** | **clean** |
| 121520-0025 | 95 | both fixes, density 72 | DPL-0036 detailed placement failed -> 100 x 100 is the smallest |

## Results (signoff, job 20261129-121323-0006)
- 938 instances; 515 std cells excl. fill / decap / tap (95 flops, 217 logic cells, 172 timing-repair buffers, 29 clock
  buffers, 2 antenna diodes; 605 incl. the 90 taps), std-cell area 5844 um2 incl. taps (synthesis 4531 um2),
  utilisation 86 % of the core.
  The 172 repair buffers are 113 clkbuf_2 hold buffers (inserted by resizertimingpostcts, RSZ-0032; the metrics'
  hold_buffer counter shows 0), 29 fanout buffers + 1 max-cap buffer (repairdesignpostgpl) and 10 input / 19 output
  buf_2 port buffers.
- Setup WNS +7.55 ns (max_ss_100C_1v60; tt +9.96..+10.02, ff +10.66..+10.70); hold WNS +0.104 ns (min_ff_n40C_1v95);
  0 setup / 0 hold violations at all 9 corners.
- Routing DRC 0, Magic DRC 0, KLayout DRC 0, LVS 0 errors, antenna 0, max slew 0, max cap 0 (all corners).
- Max fanout 1: clkbuf_0_clk (CTS root, drives 16 clock buffers, limit 10) at all corners: clock tree root, no slew / cap
  violation on it; accepted as in the other notes.
- Power 0.68 mW (tt, default activity).
- Undine run_checks after import_layout: KLayout DRC 0, Magic DRC 0 (no schematic, so no Undine LVS; LibreLane netgen LVS clean).
- Changeset not applied by the agent (left open for the coordinator).
