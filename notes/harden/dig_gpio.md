# dig_gpio: LibreLane hardening (SKY130A sky130_fd_sc_hd)

Changeset cs-4d3c8f ("Harden dig_gpio", session harden-dig_gpio, Undine server :8704), flow `flows/dig_gpio.yaml`,
final run job 20261129-121744-000b (same config as the temporary variant `dig_gpio_d115nb`, job 20261129-121520-0036,
identical result).

## Intent
- 323 signal pins (W = 32: 10 buses gpio_in/out/oe, dout, doe, rise_ie, fall_ie, irq_clr, din, irq_pend x 32 = 320,
  plus clk, rst_n, irq; 325 labels incl. VPWR / VGND; 194 inputs, 129 outputs),
  128 flops. The cell is pin- and wiring-limited, not logic-limited (synthesis 4778 um2).
- Pin sides chosen for routing locality (the per-bit logic only touches N and S; the pass-throughs go straight W -> E):
  - N: gpio_in, rise_ie, fall_ie (96)
  - S: irq_clr, din, irq_pend (96)
  - W: clk, rst_n, dout, doe (66)
  - E: gpio_out, gpio_oe, irq (65)
  The first attempt's sides (pads N; dout, doe, rise_ie S; clk, rst_n, fall_ie, irq_clr W; din, irq_pend, irq E) made
  every bit's logic touch all four sides, giving a crossing mesh: GRT overflow 107 at 120 um, DPL failures at 100 / 110 um.
- Supplies: VPWR (supply), VGND (ground).

## Flow
- clock clk, 20 ns (50 MHz, no relaxation needed)
- die 115 x 115 um (core 9614 um2)
- FP_PDN_MULTILAYER false, RT_MAX_LAYER met4 (met4 straps only, can sit under a met5 grid),
  FP_PDN_VPITCH/HPITCH 25, VOFFSET/HOFFSET 5, VWIDTH 1.6, PL_TARGET_DENSITY_PCT 55
- **DESIGN_REPAIR_BUFFER_INPUT_PORTS / DESIGN_REPAIR_BUFFER_OUTPUT_PORTS false** (no input / output port buffers).
  Why: with 323 ports the port buffers alone were 258 dlygate4sd3_1 cells (129 input + 129 output buffers inserted by
  repairdesignpostgpl in the port-buffer runs, ~2580 um2) sitting at the pin edges; they made detailed
  placement fail at 100 / 110 um and global routing overflow at 120 / 130 um
  (met2 ~98 % / 84 % used). Without them GRT closes with no overflow from 115 um. Inputs drive the logic directly and
  outputs come straight from cells (dout -> gpio_out, doe -> gpio_oe each through the one yosys buf_2 / repair buffer);
  signoff STA uses LibreLane's default port driving cell / load, and slew / cap are clean at all corners. In
  dig_apb_gpio the core is flattened into the wrapper anyway; as a macro, its ports are not isolated by buffers.
- RSZ_CORNERS [nom_tt_025C_1v80, nom_ss_100C_1v60, max_ss_100C_1v60, nom_ff_n40C_1v95],
  RUN_POST_GRT_DESIGN_REPAIR / RUN_POST_GRT_RESIZER_TIMING true, DESIGN_REPAIR_MAX_SLEW_PCT 50,
  GRT_DESIGN_REPAIR_MAX_SLEW_PCT 40, (GRT_)DESIGN_REPAIR_MAX_CAP_PCT 30 (from dig_apb_i2c_master / dig_apb_gpio)
- MAX_FANOUT_CONSTRAINT 8, CTS_SINK_CLUSTERING_SIZE 8 (dig_apb_gpio: leaf fanout over the limit otherwise)
- EXTRA_EXCLUDED_CELLS clkdlybuf4s*, buf_1, clkbuf_1 (dig_spi_slave: ss slews of x1 / delay-cell fanout buffers)
- DRT_THREADS / ROUTING_CORES 8

## Iterations
| run | die | pins | port buffers | result |
|---|---|---|---|---|
| 120814-0000 / 120820-0008 / 120822-0002 | 100 / 110 / 120 | first attempt's 4-side mix | yes | DPL-0036 (repair_design) / DPL-0036 / GRT overflow 107 |
| 121057-0008 / 121100-001f / 121102-000a | 100 / 110 / 120 | locality sides (above) | yes | DPL-0036 / DPL-0036 (after CTS; placed area 8438 um2 in a 8608 um2 core) / GRT overflow 190 |
| 121238-0002 | 130 | locality | yes | GRT overflow 6 |
| 121243-0005 | 110 | locality | no | GRT overflow 110 (met2 94 %) |
| 121312-0006 | 120 | locality | no | clean (max fanout 1, CTS root) |
| 121520-0036 = **121744-000b** | **115** | locality | no | **clean** (max fanout 1, CTS root) |

## Results (final run 20261129-121744-000b)
- 1381 instances, 754 std cells excl. fill / decap, incl. 126 tap cells: 128 dfrtp_2, 171 logic cells (96 inv_2 + 75),
  64 buf_2 from synthesis, 163 timing-repair buffers, 49 clock buffers, 53 antenna diodes, 126 taps. The 163 repair
  buffers contain all 118 dlygate4sd3_1: 98 hold buffers (resizertimingpostcts, RSZ-0032; the metrics' hold_buffer
  counter shows 0) and 20 fanout buffers, plus 45 other repair_design buffers (max-cap / slew / wire).
  53 diodes = 40 from repairantennas + 13 from detailed routing (metrics antenna_diodes_count 13 counts only the latter).
  Std-cell area 7707 um2 incl. taps (9614 um2 incl. fill / decap = the core), die 13225 um2
- setup WNS +9.13 ns (max_ss_100C_1v60), hold WNS +0.114 ns (min_ff_n40C_1v95); 0 setup / hold violations at all
  9 corners (tt +11.4 ns / +0.36 ns, ff +11.5 ns / +0.115 ns)
- routing DRC 0, Magic DRC 0, KLayout DRC 0, LVS 0 errors, antenna 0 (53 diodes), max slew 0, max cap 0
- max fanout 1 at all corners: clkbuf_0_clk (CTS root, clkbuf_16) drives 16 next-level clock buffers > limit 8;
  CTS tree, no slew / cap violation on it -> accepted (as in dig_spi_slave / dig_apb_i2c_master)
- GRT usage met2 79 %, met1/3/4 ~58 %, no overflow; wirelength 34.3 mm; power 1.07 mW (tt, default activity)
- Undine run_checks after import_layout (cs-4d3c8f): KLayout DRC 0, Magic DRC 0 on dig_gpio (no Undine LVS: the cell
  has no schematic; LibreLane netgen LVS clean).
- Changeset not applied by the agent (left open for the coordinator).
