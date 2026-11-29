# dig_ram_sp: LibreLane hardening (default WORDS = 256, DW = 32)

Changeset cs-f391ec ("Harden dig_ram_sp"), session harden-dig_ram_sp, flow `flows/dig_ram_sp.yaml`, final run
job 20261129-132437-0001 (same configuration as the exploration run 20261129-130115-0009 `dig_ram_sp_r3b`, which gave
an identical layout; only the signoff SDC was made explicit, see below).

## Intent
- RTL unchanged, default parameters (256 x 32, byte enables, 1-cycle synchronous read, no reset): 8192 + 32 flops.
- Ports: clk, cs, we, be[3:0], addr[7:0], wdata[31:0] on W; rdata[31:0] on E. Supplies VPWR (supply) / VGND (ground).

## Flow settings (final)
- Clock `clk`, **20 ns (50 MHz)**, no relaxation needed (worst setup slack +4.27 ns at max_ss_100C_1v60).
- Floorplan `core_util` 45 -> die 878.19 x 888.91 um (0.78 mm^2), `PL_TARGET_DENSITY_PCT` 55.
  Final std-cell utilisation 74 % of the core (555 593 um^2 of cells incl. 23 474 repair buffers, 1562 clock buffers).
- Macro PDN: `FP_PDN_MULTILAYER: false`, `RT_MAX_LAYER: met4` (sits under a met5 grid).
- Repair as in dig_soc_top: `RUN_POST_GRT_DESIGN_REPAIR` / `RUN_POST_GRT_RESIZER_TIMING: true`, slew / cap margins 30 %
  (pre- and post-GRT; not higher, see dig_soc_top's OpenROAD memory blow-up), `GRT/DRT_ANTENNA_REPAIR_ITERS` 10,
  `DRT_THREADS` / `ROUTING_CORES` 16.
- `RSZ_CORNERS` [nom_tt_025C_1v80, max_ss_100C_1v60, min_ff_n40C_1v95]: the corners that bound slew / setup and hold,
  a third of the 9-corner resizer memory and runtime.
- **`DESIGN_REPAIR_MAX_WIRE_LENGTH` / `GRT_DESIGN_REPAIR_MAX_WIRE_LENGTH` 150 um**: the main slew lever. The RAM's
  decode / write-enable nets and the wdata / addr fanout trees span the 0.8 mm array; the resizer's placement / GRT
  parasitics underestimate the routed RC of long nets, so slews that looked fine before routing were 0.8-1.2 ns after
  RCX at ss. Max slew violations at signoff: no limit 1121, 400 um 391, 300 um 160, 200 um 9, 150 um 0.
- `EXTRA_EXCLUDED_CELLS`: clkdlybuf4s*, dlygate*, dlymetal*, buf_1, clkbuf_1 (as dig_soc_top) plus **buf_2, clkbuf_2**
  (the RAM fanout trees that dig_soc_top left with ss slews up to 1.9 ns were buf_2 chains) and **nor2_1, nor2_2,
  nand2_1**: the post-GRT design repair downsized a write-decode nor2_2 to nor2_1 after hanging a max-cap buffer on its
  net, and a nor2_2 drove a long decode net at 0.81 ns (ss). The decoder now maps to nor2_4 / other gates (cheap: ~700
  gates). Hold repair therefore uses buffers, not delay cells (as in dig_soc_top); there was little hold to fix.
- Clock tree: `CTS_SINK_CLUSTERING_SIZE` 8, **`CTS_CLK_MAX_WIRE_LENGTH` 150** (repair_clock_nets buffers the long wire
  from the clk pin to the root buffer: without it the clk port net had 0.92 ns slew at ss) and **`CTS_MAX_CAP` 0.15 pF**
  (without it four level-2 clock buffers drove 16 buffers at 0.26-0.28 pF, over the 0.2 pF limit).
- **Fanout vs. antenna diodes**: the antenna repair runs after the post-GRT design repair and adds diode_2 cells to the
  nets it fixes (201 diodes here; up to 2 on a net, 4 on one); a diode pin counts as a fanout load, so buffer outputs the
  resizer had left at the limit ended 1-2 over it (9-17 fanout violations in every run, all diode loads; GRT jumper-only
  repair did not help: 47 of 93 violations need diodes anyway). Fix: two SDC files in `flows/` (on disk in the project,
  like dig_async_fifo.sdc):
  - `PNR_SDC_FILE` `flows/dig_ram_sp_pnr.sdc` = LibreLane 3.0.17 base.sdc with `set_max_fanout` MAX_FANOUT_CONSTRAINT - 2
    (8): the resizer buffers with headroom for the diodes.
  - `SIGNOFF_SDC_FILE` `flows/dig_ram_sp_signoff.sdc` = base.sdc unchanged (max fanout = MAX_FANOUT_CONSTRAINT = 10,
    LibreLane's default; max transition 0.75 ns / max cap 0.2 pF from the PDK as usual). It has to be given: LibreLane's
    SIGNOFF_SDC_FILE defaults to PNR_SDC_FILE (run r3b reported its 5 fanout-9 nets against the PnR limit 8).

## Iterations (signoff counts; all had setup / routing DRC / Magic / KLayout / LVS / antenna clean)
| run (temporary flow) | change | slew | cap | fanout | hold |
|---|---|---|---|---|---|
| 120845-000e (r1a) | dig_soc_top settings + buf_2 excluded, CTS cluster 8 | 1121 | 24 | 41 | ok |
| 120854-000f (r1b) | + max wire 400 um | 391 | 4 | 23 | ok |
| 120855-0009 (r1d) | + 3 RSZ corners, max fanout 8, max wire 300 um | 160 | 4 | 17 | ok |
| 123523-000f (r2a) | + max wire 200, CTS_CLK_MAX_WIRE_LENGTH 150, CTS_MAX_CAP 0.15 | 9 | 0 | 9 | ok |
| 123524-0006 (r2b) | r2a + GRT jumper-only antenna repair | 9 | 0 | 11 | ok |
| 123526-0006 (r2c) | r2a + max wire 150, core_util 50, density 60 | GRT congestion, failed | | | |
| 130113-0005 (r3a) | r2a + PnR SDC fanout 8 / limit 10, nor2_1/2 + nand2_1 excluded | 4 | 0 | 7* | 4 viol. |
| **130115-0009 (r3b)** | r3a + max wire 150 um | **0** | **0** | 5* | **ok** |
| 130117-000d (r3c) | r3a + nand2_2 excluded | 0 | 0 | 19* | 16 viol. |
| **132437-0001 (dig_ram_sp)** | r3b + explicit base.sdc signoff | **0** | **0** | **0** | **ok** |
| 132438-0007 (r4b) | final at core_util 47 | 0 | 0 | 0 | 33 viol. (-0.29 ns) |
| 134535-0008 (r4c) | r4b + hold margins 0.3 / 0.4 ns | RSZ-0060 max buffer count, failed | | | |

\* counted against the PnR limit 8 because the signoff SDC was not yet separate.
Hold at min_ff is the thing that varies from run to run (RCX clock skew vs. the GRT estimate, the rdata flops' paths
from the read mux); 47 % core utilisation was not robust, so the die stays at 45 %. Runtime ~35 min per run.

## Results (signoff, job 20261129-132437-0001)
- 120 168 instances (57 390 std cells w/o fill / tap / decap; 8224 dfxtp_2, 8193 mux2_1, 2048 mux4_2; 23 474 timing-repair
  buffers, mostly clkbuf_4 / buf_4 fanout and wire buffers; 1562 clock buffers; 201 antenna diodes).
  Std-cell area 555 593 um^2, core 750 007 um^2, die 780 632 um^2.
- Setup: clean at all 9 corners, worst +4.27 ns (max_ss_100C_1v60); tt +10.06..+10.26, ff +12.1..+12.3.
- Hold: clean at all 9 corners, worst +0.065 ns (max_ff_n40C_1v95); ss +0.25..+0.48, tt +0.33..+0.34.
- Routing DRC 0, Magic DRC 0, KLayout DRC 0, LVS 0 errors (netgen, all difference counts 0), XOR 0, antenna 0.
- Max slew 0, max cap 0, max fanout 0 at all 9 corners (no exceptions).
- Power 42 mW (tt, default activity).
- Undine run_checks after import_layout(job=20261129-132437-0001) into sky130_dig_ip (cs-f391ec): KLayout DRC 0
  (job 20261129-134708-000b), Magic DRC 0 (job 20261129-134709-0000). No Undine LVS (RTL cell, no schematic);
  LibreLane netgen LVS clean.
- Changeset cs-f391ec holds: the intent supplies, flows/dig_ram_sp.yaml, the imported layout (the exploration
  flows dig_ram_sp_r1a..r4c were deleted again). The two SDC files are on disk in the project flows/ dir.
  Not applied (left for the coordinator).

## Recommendation
As for dig_soc_top: for a real chip use an SRAM macro (sky130_sram_1kbyte_1rw1r_32x256_8 or DFFRAM 256x32, see the
cell's intent notes); the flop RAM costs 0.78 mm^2 and 42 mW for 1 KiB.
