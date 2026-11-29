# dig_async_fifo: LibreLane hardening

Changeset cs-933b08 ("Harden dig_async_fifo", session harden-dig_async_fifo, Undine server :8704), flow
`flows/dig_async_fifo.yaml` + custom SDC `flows/dig_async_fifo.sdc`, final run job 20261129-121106-0005 (imported).

## Intent
- Ports: write side (wclk, wrst_n, winc, wdata[7:0]) and read side (rclk, rrst_n, rinc) inputs on W;
  wfull, wlevel[4:0], rdata[7:0], rempty, rlevel[4:0] on E.
- Supplies: VPWR (supply), VGND (ground).
- Default parameters WIDTH 8, AW 4 (16 x 8 bit memory in flip-flops, 5-bit gray pointers, 2-FF dig_sync2 synchronizers).

## Constraints (flows/dig_async_fifo.sdc)
- Two clocks, both 20 ns (50 MHz, no relaxation): `create_clock wclk` and `create_clock rclk`; flow variables
  `CLOCK_PORT: [wclk, rclk]` (the flow's `clock.port: wclk` is only the primary clock Undine needs) and
  `PNR_SDC_FILE` / `SIGNOFF_SDC_FILE` pointing at the SDC (absolute path in the project dir; home is mounted in the podman container).
- `set_clock_groups -asynchronous -group wclk -group rclk`: the only crossings are the gray pointers into the 2-FF
  synchronizers (u_r2w in wclk, u_w2r in rclk) and the memory read mem[rbin] -> rdata, whose word was written >= 2 rclk
  cycles before rempty fell. No paths between the domains are timed.
- I/O delays per domain (IO_DELAY_CONSTRAINT % of the period): wrst_n / winc / wdata / wfull / wlevel against wclk,
  rrst_n / rinc / rempty / rlevel / rdata against rclk. The rest (driving cell, load, uncertainty, derate, max fanout /
  slew / cap, propagated clocks) as LibreLane base.sdc.
- The SDC lies in the project dir on disk (`~/undine-projects/sky130_ip/flows/dig_async_fifo.sdc`), not in the changeset
  (write_flow only writes the YAML); keep it with the flow.

## Flow
- floorplan die 0 0 130 130 um (core 12590 um2), PL_TARGET_DENSITY_PCT 60.
- Macro PDN: RT_MAX_LAYER met4, FP_PDN_MULTILAYER false, PDN pitch 25 / offset 5 / width 1.6 (V and H).
- RUN_POST_GRT_DESIGN_REPAIR / RUN_POST_GRT_RESIZER_TIMING true, DESIGN_REPAIR_MAX_SLEW_PCT 30,
  GRT_DESIGN_REPAIR_MAX_SLEW_PCT 20, EXTRA_EXCLUDED_CELLS clkdlybuf4s*, buf_1, clkbuf_1 (as dig_spi_slave).
- DRT_THREADS / ROUTING_CORES 8.

## Iterations
| job | die | result |
|---|---|---|
| 120840-0002 (d110) | 110 x 110 | DPL-0036 detailed placement failed in post-GPL repair (density > 1: synth area 7373 um2 in a ~10000 um2 core) |
| 120844-0000 (d120) | 120 x 120 | same DPL-0036 failure |
| 120847-000d (d130) | 130 x 130 | clean (only the CTS-root fanout) |
| 120942-0005 (d145, density 55) | 145 x 145 | clean, same timing; larger -> dropped |
| **121106-0005** (final flow name, = d130) | 130 x 130 | clean, identical metrics -> imported |

The temporary flows dig_async_fifo_d110 / d120 / d130 / d145 were deleted from the changeset again.

## Results (signoff, job 20261129-121106-0005)
- Synthesis: 485 cells, 7373 um2 (166 flops: 128 memory dfxtp, 38 pointer / synchronizer dfrtp; 137 mux2 write enables,
  32 mux4 read mux).
- After PnR: 784 std cells excl. fill / tap (214 timing-repair buffers, mostly hold / input buffers; 68 clock buffers;
  17 antenna diodes); std-cell area 10900 um2 incl. taps, utilisation 86.6 % of the core.
- Setup WNS +7.28 ns (max_ss_100C_1v60), hold WNS +0.118 ns (min_ff_n40C_1v95); 0 setup / 0 hold violations at all
  9 corners. Both clocks propagated (CTS roots clkbuf_0_wclk, clkbuf_0_rclk); check_setup reports no unconstrained endpoints.
- Routing DRC 0, Magic DRC 0, KLayout DRC 0, LVS 0 errors, antenna 0, max slew 0, max cap 0.
- Max fanout 1: clkbuf_0_wclk (CTS root, clkbuf_16) drives 16 leaf clock buffers > limit 10, all corners; clock tree built
  by CTS with no slew / cap violation -> accepted (as in dig_spi_slave / dig_apb_i2c_master).
- Power 3.1 mW (tt, default activity on both clocks).
- Undine run_checks after import_layout (cs-933b08): KLayout DRC 0, Magic DRC 0 on dig_async_fifo. No Undine LVS (RTL cell,
  no schematic); LibreLane netgen LVS clean.
- Changeset not applied (left open for the coordinator).
