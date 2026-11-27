# dig_soc_top: LibreLane hardening (variant dig_soc_top_1k)

Changeset cs-36d3b0 ("Harden dig_soc_top"), flow `flows/dig_soc_top_1k.yaml`, imported job 20261123-184453-000a
(run under the temporary flow name `dig_soc_top_1k_r35`, same config as the final flow).

## What was hardened

- The default `dig_soc_top` (RAM_WORDS = 1024, 4 KiB RAM in flip-flops, ~1.38 mm^2 of cells) was left unchanged.
- New thin wrapper RTL cell `dig_soc_top_1k` = `dig_soc_top #(.RAM_WORDS(256))` (1 KiB RAM at 0x0..0x3FF), same
  ports. Lint: only the known SYNCASYNCNET in dig_reset_sync. Firmware must fit 1 KiB.
- Intent of dig_soc_top_1k: same sides as dig_soc_top (inputs + clk/rst_n W, outputs E, cfg / cfg_wr / stat N),
  supplies VPWR (supply) / VGND (ground).

## Flow settings (final)

- Clock `clk`, period **35 ns** (28.6 MHz) so that setup closes at all 9 corners incl. ss_100C_1v60.
  The tt corners meet 50 MHz with this layout: nom_tt setup slack +19.87 ns at 35 ns -> arrival ~15.1 ns, i.e.
  ~+4.9 ns at 20 ns (max_tt ~+4.2 ns). Why not 20 ns: a 20 ns run (job 20261123-162643-000d) closed tt (+6.4..+7.7 ns)
  but ss_100C_1v60 had WNS -6.2 ns / 2478 endpoints; the long path is CPU instr reg -> regfile read -> ALU ->
  address -> RAM decode / write enables (fanout 256+), ss is ~2x slower than tt. 30 ns: ss -0.58 ns (20 endpoints).
- Floorplan `core_util` 45 -> die 1071.86 x 1082.58 um (1.16 mm^2), `PL_TARGET_DENSITY_PCT` 55.
  Final std-cell utilisation 62 % (incl. ~20k hold buffers and fanout buffers).
- Macro PDN: `FP_PDN_MULTILAYER: false`, `RT_MAX_LAYER: met4`.
- Repair: `RUN_POST_GRT_DESIGN_REPAIR` / `RUN_POST_GRT_RESIZER_TIMING: true`, `(GRT_)DESIGN_REPAIR_MAX_SLEW_PCT` 30,
  `(GRT_)DESIGN_REPAIR_MAX_CAP_PCT` 30, `EXTRA_EXCLUDED_CELLS`: clkdlybuf4s*, dlygate*, dlymetal*, buf_1, clkbuf_1
  (otherwise repair_design builds the high-fanout RAM trees from delay cells / x1 buffers: 1.3-1.5 ns slews at tt
  and up to -10 ns ss setup from slews alone). `GRT/DRT_ANTENNA_REPAIR_ITERS` 10, `DRT_THREADS`/`ROUTING_CORES` 24.
- Tried and dropped: slew margin 60 % (+ max wire length 300 um): OpenROAD repair_design grew to >80 GB RSS
  within 20 min without finishing (kafka swap 180 GB) -> cancelled.
- Runtime ~80 min per run (post-CTS resizer + hold repair ~10 min, DRT ~15 min, Magic/KLayout DRC ~25 min).

## Results (signoff, job 20261123-184453-000a)

- 211285 instances (83021 std cells w/o fill/tap; 11223 sequential; 26270 timing-repair buffers, mostly hold).
- Setup: clean at all 9 corners, worst +4.42 ns (max_ss_100C_1v60); tt +19.2..+20.6, ff +24.2.
- Hold: clean at all 9 corners, worst +0.051 ns (min_ff).
- Routing DRC 0, Magic DRC 0, KLayout DRC 0, LVS 0 errors, antenna 0.
- Max slew (SDC limit 0.75 ns): 428 at nom_tt (worst 1.12 ns), 6214 at max_ss (worst 1.94 ns, 110 pins > 1.5 ns).
  Mostly buf_2 fanout trees of the RAM address / write-data / decode nets; the post-GRT estimate showed 0 violations,
  the RCX slews are ~2x the estimate. Below the liberty limit (1.5 ns) at tt; at ss 110 pins exceed it.
  Not fixed (tighter margins blew up OpenROAD memory); the timing analysis includes these slews and still closes.
- Max cap (0.2 pF SDC): 30 (tt) / 49 (max_ss), worst 0.31 pF. Max fanout (10): 529, mostly CTS leaf buffers (11-19).
- Power 26 mW (tt, default activity).
- Undine run_checks after import (cs-36d3b0): KLayout DRC 0, Magic DRC 0 on dig_soc_top_1k. No Undine LVS (RTL cell,
  no schematic); LibreLane LVS (netgen) clean.

## Recommendation

Replace dig_ram_sp by an SRAM macro (sky130_sram / DFFRAM) for a real chip; the flop RAM is most of the area,
the hold buffers and the slew problems.
