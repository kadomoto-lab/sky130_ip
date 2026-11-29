# dig_soc_irqctl: LibreLane hardening

Changeset cs-456c46 ("Harden dig_soc_irqctl", session harden-dig_soc_irqctl, Undine server :8704),
flow `flows/dig_soc_irqctl.yaml`, final run / imported job `20261129-121053-0006`.

## Intent
- Ports: clk, rst_n, psel, penable, pwrite, paddr[11:0], irq_in[7:0] on W; **pwdata[31:0] on N**;
  prdata[31:0], pready, pslverr, irq on E.
- Supplies: VPWR (supply), VGND (ground).
- Why pwdata on N: the cell is pin-limited (92 signal pins, 94 labels incl. VPWR / VGND; only 9 flops /
  ~146 std cells). With all 57 inputs on W the W side needs ~78 um (60 um die: 44 slots, 75 um die: 55 slots for
  57 pins, runs 120745-000d / 120755-0023 failed in the floorplan). Moving the 32 pwdata pins to N lets a 55 um die hold the pins (E: 35 pins).

## Flow
- clock clk, 20 ns (50 MHz, no relaxation needed; setup slack +7.46 ns at ss).
- die 0 0 55 55 um (core 1426 um2); PL_TARGET_DENSITY_PCT 55.
- RT_MAX_LAYER met4, FP_PDN_MULTILAYER false (fits under a met5 grid), PDN pitch 25 / offset 5 / width 1.6 (V and H).
- RUN_POST_GRT_DESIGN_REPAIR / RUN_POST_GRT_RESIZER_TIMING true, DESIGN_REPAIR_MAX_SLEW_PCT 30,
  GRT_DESIGN_REPAIR_MAX_SLEW_PCT 20, RSZ_CORNERS [nom_tt, nom_ss, max_ss, nom_ff, min_ff].
- EXTRA_EXCLUDED_CELLS: sky130_fd_sc_hd__clkdlybuf4s*, buf_1, clkbuf_1 (as dig_spi_slave: avoids ss slew violations
  from weak port / fanout buffers).
- DRT_THREADS / ROUTING_CORES 8.

## Iterations
| run | die | pins | result |
|---|---|---|---|
| 120745-000d | 60 x 60 | all inputs W | floorplan fail: W 57 pins / 44 slots |
| 120755-0023 | 75 x 75 | all inputs W | floorplan fail: W 57 pins / 55 slots |
| 120810-0004 | 90 x 90 | all inputs W | clean (std-cell util 24 %) |
| 120955-0009 | 55 x 55 | pwdata N | clean |
| 121000-0006 | 60 x 60 | pwdata N | clean |
| **121053-0006** | 55 x 55 | pwdata N | final flow name, same config as 120955-0009: clean |

(the variants ran under temporary flow names dig_soc_irqctl_d60/d75/d90/n55/n60, removed from the changeset.)

## Results (signoff, job 20261129-121053-0006)
- 146 std cells (excl. fill/decap, incl. 21 tap cells; 9 flops, 64 logic / tie cells (incl. 26 conb_1), 42 timing-repair
  buffers, 4 clock buffers, 6 antenna diodes). The 42 repair buffers include the port buffers from repairdesignpostgpl
  (30 input / 9 output dlygate4sd3_1 inserted; in the final netlist 29 input buffers are dlygate4sd3_1, 1 input and the
  9 output buffers were resized to clkbuf_2) and 1 hold buffer (hold*, dlygate4sd3_1) inserted by resizertimingpostcts
  (RSZ-0032; resizertimingpostgrt found no hold violations), so the 30 dlygate4sd3_1 in the netlist are 29 input
  buffers + 1 hold buffer. The metrics' hold_buffer counter (0) does not count that buffer.
  Std-cell area 1209.9 um2 (incl. taps), core 1426.4 um2, std-cell utilisation 85 % of the core, die 3025 um2.
- Setup WNS +7.46 ns (max_ss_100C_1v60), hold WNS +0.122 ns (min_ff_n40C_1v95); 0 setup / 0 hold violations at all 9 corners.
- routing DRC 0, Magic DRC 0, KLayout DRC 0, LVS 0 errors, antenna 0.
- max slew 0, max cap 0, max fanout 0 at all corners. Power 0.074 mW (tt, generic activity).
- Undine run_checks after import_layout: KLayout DRC 0, Magic DRC 0 (no schematic, so no Undine LVS; LibreLane netgen
  LVS clean).
- Changeset left open for the coordinator (not applied).
