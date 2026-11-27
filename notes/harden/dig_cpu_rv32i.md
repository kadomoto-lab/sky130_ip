# dig_cpu_rv32i: LibreLane hardening

Changeset cs-872308 ("Harden dig_cpu_rv32i"), flow `flows/dig_cpu_rv32i.yaml`, imported job 20261123-175205-0000
(run under the temporary flow name `dig_cpu_rv32i_f20`; a rerun of the final `dig_cpu_rv32i` flow, job 20261123-182140-0002,
gave the same netlist and metrics, the GDS differing only in its header timestamp).

## Flow settings

- Clock `clk`, period 20 ns (50 MHz). No relaxation needed at the default (tt) setup corners.
- Floorplan: `core_util` 35 % -> die 513.9 x 524.6 um (core 5.52,10.88 - 508.3,511.36), `PL_TARGET_DENSITY_PCT` 45.
  Final std-cell utilisation 51 % (fanout / repair buffers included).
- PDN for a macro: `FP_PDN_MULTILAYER: false`, `RT_MAX_LAYER: met4` (met4 straps, nothing on met5).
- Intent: ports W (clk, rst_n, mem_rdata, mem_ready, irq) / E (mem_req, mem_we, mem_addr, mem_wdata, mem_be);
  supplies VPWR (supply) / VGND (ground) added.
- Slew repair (the hard part):
  - `EXTRA_EXCLUDED_CELLS`: all `clkdlybuf4s*`, `dlygate4sd*`, `dlymetal6s*` delay cells. Without it repair_design
    used `clkdlybuf4s25_1` for ~970 fanout buffers (weak drive -> ~1.4 ns slews).
  - `RUN_POST_GRT_DESIGN_REPAIR` / `RUN_POST_GRT_RESIZER_TIMING: true`.
  - `DESIGN_REPAIR_MAX_WIRE_LENGTH` / `GRT_DESIGN_REPAIR_MAX_WIRE_LENGTH`: 200 um.
  - `DESIGN_REPAIR_MAX_SLEW_PCT` 55, `GRT_DESIGN_REPAIR_MAX_SLEW_PCT` 45, `DESIGN_REPAIR_MAX_CAP_PCT` 40,
    `GRT_DESIGN_REPAIR_MAX_CAP_PCT` 30. Reason: the post-route RCX slews were about 2x the placement / GRT
    estimate (post-GRT STA showed 0 slew violations, signoff 600-1200 at tt with default margins).

## Results (signoff)

- Cells 17283 std cells (53610 with fill / tap / decap), std-cell area 128367 um^2, 1292 flops.
- Setup WNS (tt, the corners LibreLane's setup check uses): nom +7.68 ns, min +8.13, max +7.22 -> 0 violations.
  ff: +10.8 ns. ss_100C_1v60: -2.4 .. -4.07 ns (1100-1250 endpoints): the ss corner closes at about 24 ns
  (~41 MHz). Not part of the default setup check (`TIMING_VIOLATION_CORNERS = *tt*`).
- Hold: clean at all 9 corners (worst +0.063 ns, max_ff).
- Magic DRC 0, KLayout DRC 0 (LibreLane and Undine run_checks), LVS clean, route DRC 0,
  antenna 0 violations (125 diodes).
- Max slew (SDC limit 0.75 ns): 0 at all tt and ff corners; 291 / 134 / 79 at max / nom / min ss_100C_1v60
  (worst ~1.2 ns, below the 1.5 ns liberty limit; ss is not a checked corner).
- Max cap: 1, the clock root `clkbuf_0_clk` (clkbuf_16) at 0.26-0.31 pF vs the 0.2 pF SDC limit (the cell's
  liberty limit is much higher; CTS root buffer).
- Max fanout: 10, all clock-tree buffers (CTS fanout 11-16 vs the 10 limit).
- Power 17 mW (tt, default activity).

## Explored variants (all 20 ns unless noted)

| Variant | Settings | tt WNS | tt slew vios | total slew | notes |
|---|---|---|---|---|---|
| first try | util 45, defaults | +6.36 | 773 | 3350 | delay-cell fanout buffers |
| u35 | util 35, defaults | +6.81 | 694 | 3114 | |
| p25 / p30 | 25 / 30 ns | +8.3 / +10.2 | ~1000 | ~4000 | period does not help slew |
| g20 | + post-GRT repair | +7.07 | 597 | 2932 | |
| t20 | RSZ_CORNERS tt+ff only | -2.54 | 968 | | resizer then did no setup repair; dropped |
| x20 / x20g | delay cells excluded (buf_1 instead) | +5.8 / +6.7 | 1201 / 676 | | |
| a20 | excl + wire 200 + margins 40/30, util 45 | +7.88 | 0 (max_tt 11) | 680 | die 455x465 |
| b20 | same, util 35 | +7.98 | 19 | 693 | |
| **f20 (final)** | b20 + margins 55/45, 40/30 | +7.68 | 0 | 291 (ss only) | die 514x525 |

Variants d20/e20 (margins 60 %, wire 150 um, fanout 8) were stuck in post-GPL repair_design for >40 min and
were cancelled.
