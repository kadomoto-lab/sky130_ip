# dig_apb_bridge: LibreLane hardening

Changeset cs-a5e6a9. Flow `flows/dig_apb_bridge.yaml`, final run job 20261123-163644-0003 (LibreLane 3.0.17, SKY130A, sky130_fd_sc_hd).

## Flow settings
- clock clk, 20 ns (50 MHz), generic LibreLane SDC (no PNR/SIGNOFF SDC).
- die 250 x 150 um (absolute), PL_TARGET_DENSITY_PCT 45; instance utilization ~34 %.
- RT_MAX_LAYER met4, FP_PDN_MULTILAYER false (met4 straps only, VPITCH 25 / VOFFSET 5 / VWIDTH 1.6): can sit under a met5 grid.
- RUN_POST_GRT_DESIGN_REPAIR true, DESIGN_REPAIR_MAX_SLEW_PCT 40, GRT_DESIGN_REPAIR_MAX_SLEW_PCT 30,
  DESIGN_REPAIR_MAX_WIRE_LENGTH 120, RSZ_CORNERS [max_ss_100C_1v60].
- Intent: supplies VPWR (supply) / VGND (ground). Pins: W = memory bus (clk, rst_n, req, we, addr, wdata, be, rdata,
  ready, err; 106 pins), E = APB outputs + pready/pslverr (74 pins), N = prdata[255:0].

## Why this floorplan
The cell is pin-limited, not area-limited: 437 signal pins for ~3.6k um^2 of logic (yosys estimate).
- 150 x 110 with default pins: W side had 81 slots for 106 pins.
- Single-width pins (IO_PIN_*_THICKNESS_MULT 1, a slot per track) fit, but global routing congested at every
  size tried up to 220 x 180 (pins on every track block access). Default (2x) pins need N width >= ~245 um for
  256 prdata pins and W height >= ~145 um, hence 250 x 150.
- With the default repair, 65..210 max-slew violations at ss_100C (long select/fanout nets of the 256:32 read mux,
  limit 0.75 ns); repairing at the ss corner with more slew margin and a 120 um wire-length cap removes them.

## Signoff (final run)
- 7132 instances (incl. fill/tap/decap), die 37500 um^2, power 1.73 mW (generic activity).
- setup WS +6.43 ns, hold WS +0.043 ns (all 9 corners), 0 setup / 0 hold violations.
- Magic DRC 0, KLayout DRC 0, routing DRC 0, LVS 0 errors, antenna 0.
- max slew / cap / fanout violations: 0 / 0 / 0.
- After import_layout: run_checks KLayout DRC 0, Magic DRC 0 (no schematic, so no Undine LVS; LibreLane LVS clean).
