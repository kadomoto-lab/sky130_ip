# dig-soc: SoC infrastructure cells in sky130_dig_ip

Agent: dig-soc. Everything is in `libs/sky130_dig_ip/` (one module per file, `<cell>.sv`, `tb_<cell>.sv`,
`<cell>.intent.yaml`). The intent files are generated from the RTL header comments by
`scripts/gen_dig_soc_intent.py` (rerun it after editing a header). Single clock `clk`, async active-low `rst_n`
(the CDC cells have one clock / reset per domain; `dig_ram_sp` has no reset).

Status for every cell: `lint_rtl` clean (Verilator -Wall, no warnings apart from TIMESCALEMOD, which is gone now
that all files carry `timescale`), `run_rtl_sim` PASS, yosys maps it to sky130_fd_sc_hd.
Area / cells: yosys `synth -flatten; dfflibmap; abc` with the tt_025C_1v80 liberty, default parameters,
before placement (no buffering / clock tree / fill).

| Cell | Purpose | Key ports | Register map / notes | Area um^2 | Cells | Test |
|---|---|---|---|---|---|---|
| dig_sync2 | 2-FF synchronizer, WIDTH bits | d, q | levels / gray buses only | 50 (W=1) | 2 | PASS |
| dig_reset_sync | async assert, sync release | rst_n, rst_n_out | STAGES=2 (use >= 2; STAGES=1 legal, 1 flop, no metastability protection) | 50 | 2 | PASS |
| dig_pulse_sync | toggle pulse CDC | src_clk/src_rst_n/src_pulse/src_busy, dst_clk/dst_rst_n/dst_pulse | wait while src_busy; reset both domains together (src-only reset with toggle=1 gives a spurious dst_pulse) | 176 | 9 | PASS |
| dig_clk_div | integer divider | en, div[DW-1:0], clk_out, tick | div<2 -> 2; 50 % for even div; tick = enable pulse | 2002 (DW=16) | 185 | PASS |
| dig_debounce | debouncer with 2-FF sync | tick, din, dout, rise, fall | COUNT stable samples | 323 (COUNT=16) | 24 | PASS |
| dig_edge_detect | rise/fall/any pulses | din, rise, fall, any | SYNC param adds dig_sync2; RESET_VAL = assumed input level in reset (1 for idle-high inputs, else spurious rise after reset) | 121 (W=1) | 7 | PASS |
| dig_lfsr | PRBS7/15/31 generator + self-sync checker | sel, gen_en/init/inv/out, chk_en/in/inv/clr, chk_err, chk_lock, chk_err_cnt[15:0] | 1 bit error = exactly 3 counted mismatches (checker predicts without the all-zero escape; all-zero window bits not counted good, 63 zeros = dead link -> errors, lock drops) | 4019 | 319 | PASS |
| dig_crc | byte-serial CRC (8/16-CCITT/32 presets) | init, din_valid, din[7:0], crc | params WIDTH/POLY/INIT/REFIN/REFOUT/XOROUT; default CRC-32 | 1974 (CRC-32) | 189 | PASS (check values) |
| dig_sync_fifo | sync FIFO, FWFT, any depth | clr, wr_en, wdata, rd_en, rdata, full, empty, count, overflow, underflow | | 5600 (8x16) | 330 | PASS |
| dig_async_fifo | dual-clock FIFO, gray pointers | wclk/wrst_n/winc/wdata/wfull/wlevel, rclk/rrst_n/rinc/rdata/rempty/rlevel | depth 2^AW, AW>=2, FWFT | 6497 (8x16) | 322 | PASS |
| dig_ram_sp | behavioural SP RAM, byte enables, sync read | clk, cs, we, be, addr, wdata, rdata | no reset; replace with sky130_sram_macros / DFFRAM | 309249 (256x32, flops!) | 16061 | PASS |
| dig_regbank | NREG x 8b cfg/trim + NSTAT x 8b status on reg bus | addr[6:0], wdata, we, re, rdata, cfg, cfg_wr, stat, stat_rd | CFG 0x00..NREG-1 R/W, STAT 0x40.. RO; RD_REG=0 rdata combinational, RD_REG=1 registered on re (required behind dig_spi_slave) | 7794 (16+4, RD_REG=0) / 8169 (RD_REG=1) | 498 / 536 | PASS |
| dig_apb_regbank | APB3 wrapper of dig_regbank | APB + cfg/cfg_wr/stat/stat_rd | CFG i @ 4i, STAT j @ 0x100+4j, bits [7:0]; 0x200..0xFFF read 0 (no alias) | 7791 | 502 | PASS |
| dig_gpio | GPIO core (sync, edge irq) | gpio_in/out/oe, dout, doe, rise_ie, fall_ie, irq_clr, din, irq_pend, irq | | 4073 (W=32) | 300 | PASS |
| dig_apb_gpio | 32-bit GPIO, APB3 | APB, irq, gpio_in/out/oe | 00 OUT, 04 OE, 08 IN, 0C RISE_IE, 10 FALL_IE, 14 IRQ (W1C), 18 SET, 1C CLR, 20 TGL | 10043 | 887 | PASS |
| dig_timer | 32b timer + prescaler + compare + NPWM PWM | en, clr, prescale, cmp, auto_reload, count, match, pwm_en, pwm_period, pwm_duty, pwm_out | duty/period shadowed per PWM period | 7796 (4 PWM) | 755 | PASS |
| dig_apb_timer | timer, APB3 | APB, irq, pwm_out[NPWM-1:0] | 00 CTRL(EN,AR,IRQ_EN,CLR), 04 PRESCALE, 08 CMP, 0C COUNT, 10 STATUS(W1C), 14 PWM_EN, 18 PWM_PERIOD, 20+4i DUTY | 13912 | 1197 | PASS |
| dig_wdt | watchdog core | en, rst_en, load, warn, kick, count, warn_pulse, timeout, wdt_rst | expires load+1 cycles after kick, RST_CYCLES=16 pulse | 2308 | 211 | PASS |
| dig_apb_wdt | watchdog, APB3, key kick + lock | APB, irq, wdt_rst | 00 CTRL, 04 LOAD, 08 WARN, 0C KICK (0x5A5AA5A5), 10 COUNT, 14 STATUS(W1C), 18 LOCK (0x1ACCE551 unlocks) | 5563 | 497 | PASS |
| dig_apb_bridge | mem bus -> APB3, 8 x 4 KiB decoder | req, we, addr, wdata, be, rdata, ready, err; psel[7:0], penable, pwrite, paddr[11:0], pwdata, pstrb, prdata[255:0], pready[7:0], pslverr[7:0] | slave i @ BASE + i*0x1000 (BASE 0x4000_0000) | 3593 | 377 | PASS |
| dig_cpu_rv32i | multi-cycle RV32I + minimal M-mode | mem_req, mem_we, mem_addr, mem_wdata, mem_be, mem_rdata, mem_ready, irq | CSRs mstatus/misa/mie/mtvec/mscratch/mepc/mcause/mtval/mip/mhartid | 72957 | 6942 | PASS (asm + C self-test, 2101-check ISA tb) |
| dig_sar_ctrl | SAR ADC controller | start, cmp, sample, dac[N-1:0], dout, done, busy | N=8, SAMPLE_CYCLES=2; cmp=1 keeps bit | 1254 | 114 | PASS (ideal ADC model, N=8 and 10) |

## Memory bus (dig_cpu_rv32i master, dig_apb_bridge slave)

Valid / ready, one outstanding transfer:

- Master drives `req = 1` with `we, addr[31:0], wdata[31:0], be[3:0]` and holds them stable until `ready = 1`.
- The slave asserts `ready` for one cycle; the transfer completes at the rising edge where `req & ready`. Read data
  must be valid on `rdata` in that cycle. `ready` may be combinational in the same cycle as `req` (zero wait) or
  come any number of cycles later.
- The CPU drops `req` in the cycle after every completed transfer (no back-to-back requests). Other masters must at
  least drop or change the request after the completing edge.
- CPU addresses are word aligned (`addr[1:0] = 0`); `be` gives the byte lanes. Reads (fetch, lw) use `be = 1111`,
  lb/lh use the addressed lanes (slaves may return the whole word). Stores replicate data on all lanes
  (sb `{4{b}}`, sh `{2{h}}`) with `be` = written lanes.
- CPU timing: FETCH (1 + W) -> EXEC (1) [-> MEM (1 + W) -> 1 idle bus cycle]. ALU/branch/jump 2 + W cycles,
  load/store 4 + 2W (the idle cycle after MEM keeps the no-back-to-back rule).
- Through dig_apb_bridge an APB access costs 3 cycles (request seen, SETUP, ACCESS with pready = 1) + APB waits.
  Unmapped addresses inside or outside the bridge window return `ready` after one cycle with `err = 1`, rdata 0.
  `err` is only high together with `ready` (pslverr is sampled in the last ACCESS cycle, `pready & pslverr`).
  `pstrb` is an APB4-style extra; APB3 peripherals ignore it, so use 32-bit accesses for them.
- `dig_ram_sp` has a synchronous read (data one cycle after the address); to put it on this bus, the SoC glue
  must give it one wait state (e.g. `ready <= req & cs & ~ready` registered, `rdata = ram.rdata`).
- Trap / interrupt: mtvec direct mode; `irq` is a level-sensitive external interrupt (mcause 0x8000000B), taken
  between instructions when mstatus.MIE and mie.MEIE are set. It is checked in EXEC before the fetched instruction
  runs, using the CSR state left by the previous instruction (so `csrci mstatus,8` masks it for the next instruction,
  and `csrsi`/`mret` with an irq pending trap right away); the instruction is discarded and mepc = its address. Unknown CSRs read 0 / ignore writes (no trap).

## CPU verification

`scripts/rv32i_test/`: `test.S` (tests 2-24: all reg-reg / immediate ALU ops incl. shift-amount masking, x0,
LUI/AUIPC, all branches taken/not taken, JAL/JALR incl. bit-0 clearing, lb/lh/lw/lbu/lhu/sb/sh/sw at all offsets,
FENCE/FENCE.I, CSR ops, ECALL/EBREAK/illegal/misaligned traps with mcause/mtval/mepc, interrupt masking, interrupt
in a loop and right after a store, before the next load) plus `ctest.c` (gcc -O2 RV32I code: CRC-32, shift-add multiply, bubble sort, signed
byte/half loads, 64-bit add). `python3 gen_tb.py` assembles/links with `~/opt/riscv64` gcc and writes
`libs/sky130_dig_ip/tb_dig_cpu_rv32i.sv` from `tb_template.sv` (program as inline `initial` assignments; tb memory
with random 0-2 wait states and zero-wait responses, bus stability / alignment checks). Result: PASS,
12959 cycles.

`scripts/rv32i_test/isa/gen_isa_tb.py` writes `tb_dig_cpu_rv32i_isa.sv` (2101 checks: ALU edge operands, aliasing,
all branches / jumps / loads / stores at every offset, all traps, mret, interrupt vs. CSR-write / mret / slow-load
timing, bus protocol incl. no back-to-back requests; 128 KiB tb memory, 0-3 random wait states). Result: PASS,
66691 cycles. It found (fixed): an irq pending at `csrci mstatus,8` was still taken with MPIE = 1, so the handler's
mret re-enabled interrupts; enabling MIE / mret took effect one instruction late; and the bus re-requested in the
cycle right after a load/store.

## Unfinished / caveats

- No hardware multiply/divide (RV32I only), no counters (mcycle/minstret/rdcycle read 0), no mtvec vectored mode,
  no debug. Unknown CSRs do not trap.
- `dig_ram_sp` synthesizes to flops (309k um^2 for 1 KiB): only a model; use sky130_sram_macros / DFFRAM.
- CPU register file is in flops (~37k um^2 of the 74k); fine for a small SoC.
- Areas are yosys-only (no LibreLane runs, no timing). The CPU's critical path (regfile read -> 32-bit adder ->
  branch compare / memory address) has not been timed.
- dig_regbank behind dig_spi_slave / dig_i2c_slave: connect reg_addr/reg_wdata/reg_we/reg_re/reg_rdata to
  addr/wdata/we/re/rdata and set **RD_REG = 1** (rdata registered on re, held until the next re). Both slaves sample
  reg_rdata two edges after raising reg_re; dig_spi_slave moves reg_addr in between (it reads both command-byte
  candidates back to back), so with the combinational RD_REG = 0 a read from an even address A returned reg[A+1] as
  its first byte. Verified jointly: tb_dig_spi_regbank and tb_dig_i2c_regbank PASS with RD_REG = 1 (I2C also works
  with 0, it holds reg_addr). dig_apb_regbank uses RD_REG = 0 (zero-wait APB needs combinational rdata).
  stat_rd is exact behind APB and dig_i2c_slave (one pulse per register read), but not usable for clear-on-read
  behind dig_spi_slave: its read-ahead issues N+3 reads for an N-byte read ({A[6:1],0}, {A[6:1],1}, A+1 .. A+N+1).
- APB wrappers ignore paddr[1:0]; unmapped offsets read 0, no pslverr (dig_apb_regbank decodes paddr[11:9] = 0, so
  0x200..0xFFF read 0 and ignore writes instead of aliasing the 512-byte map).
- dig_timer: with AUTO_RELOAD the compare is COUNT >= CMP (lowering CMP below COUNT reloads on the next tick);
  without it the match is COUNT == CMP and the timer keeps running (no one-shot mode: clear EN in the ISR).
  100 % PWM duty needs DUTY > PERIOD, so PERIOD <= 0xFFFE (at 0xFFFF the maximum is 65535/65536).
- dig_wdt: use 0 < WARN < LOAD. WARN = 0 or WARN > LOAD never sets STATUS.WARN; WARN = LOAD sets it one cycle
  after every kick.
