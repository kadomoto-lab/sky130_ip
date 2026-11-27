# soc: example SoC top-level (dig_soc_top)

Agent: soc-int. A ready-to-use starting point that wires the sky130_dig_ip cells into a small RV32I
microcontroller, with demo firmware and a self-checking full-system testbench.

| File | What |
|---|---|
| `libs/sky130_dig_ip/dig_soc_top.sv` / `.intent.yaml` | SoC top: CPU, 4 KiB RAM, APB bridge, 7 peripherals, IRQ controller, resets |
| `libs/sky130_dig_ip/dig_soc_irqctl.sv` / `.intent.yaml`, `tb_dig_soc_irqctl.sv` | tiny APB IRQ status / mask / software-IRQ cell (PASS, lint clean) |
| `libs/sky130_dig_ip/tb_dig_soc_top.sv` | full-system testbench, **generated** by `scripts/soc_fw/gen_tb.py` (do not edit by hand) |
| `scripts/soc_fw/soc.h` | memory map + register / bit definitions, CSR helpers |
| `scripts/soc_fw/crt0.S`, `link.ld` | reset entry (sp, mtvec, .bss clear), trap entry saving caller-saved regs -> `trap_handler(mcause, mepc)` |
| `scripts/soc_fw/main.c` | demo / self-test firmware |
| `scripts/soc_fw/gen_tb.py`, `Makefile`, `tb_template.sv` | build (`make` or `python3 gen_tb.py`): gcc -> fw.elf/.bin/.dis/.hex -> tb with the image inlined |

Toolchain: `~/opt/riscv64/bin/riscv64-unknown-elf-gcc -march=rv32i_zicsr -mabi=ilp32 -Os -nostdlib -ffreestanding`
(`_zicsr` is needed for csrr/csrw with current gcc). Firmware: 2440 B text, 20 B bss.

## Architecture

```
rst_n --dig_reset_sync--> por_n --> dig_apb_wdt (power-on domain)
          por_n, wdt_rst --> sys_rst_n (2-flop release) --> everything else, port sys_rst_n
dig_cpu_rv32i --mem bus--+-- addr < 0x1000 --> RAM glue (1 wait state) --> dig_ram_sp 1024x32
                         +-- else -----------> dig_apb_bridge (BASE 0x4000_0000, 8 slots)
                                                 0 UART 1 GPIO 2 SPI 3 I2C 4 TIMER 5 WDT 6 CFG 7 IRQCTL
irqs {0, ext_irq(sync), wdt, timer, i2c, spi, gpio, uart} --> dig_soc_irqctl --> CPU irq
```

### Memory map

| Address | Block | IRQ | Registers (byte offsets) |
|---|---|---|---|
| 0x0000_0000-0x0000_0FFF | RAM 4 KiB (`RAM_WORDS` = 1024) | - | code, rodata, bss, stack at top; 2 bus cycles per access |
| 0x4000_0000 | UART `dig_apb_uart` | 0 | 00 DATA, 04 STATUS, 08 CTRL, 0C BAUDDIV, 10 IRQ_EN |
| 0x4000_1000 | GPIO `dig_apb_gpio` (32 b) | 1 | 00 OUT, 04 OE, 08 IN, 0C RISE_IE, 10 FALL_IE, 14 IRQ (W1C), 18 SET, 1C CLR, 20 TGL |
| 0x4000_2000 | SPI master `dig_apb_spi_master` | 2 | 00 CTRL, 04 DIV, 08 TXDATA, 0C RXDATA, 10 STATUS, 14 CS, 18 IRQ_EN |
| 0x4000_3000 | I2C master `dig_apb_i2c_master` | 3 | 00 PRESCALE, 04 CTRL, 08 CMD, 0C TXDATA, 10 RXDATA, 14 STATUS |
| 0x4000_4000 | Timer / 4 PWM `dig_apb_timer` | 4 | 00 CTRL, 04 PRESCALE, 08 CMP, 0C COUNT, 10 STATUS, 14 PWM_EN, 18 PWM_PERIOD, 20+4i DUTY |
| 0x4000_5000 | Watchdog `dig_apb_wdt` | 5 (warn) | 00 CTRL, 04 LOAD, 08 WARN, 0C KICK, 10 COUNT, 14 STATUS, 18 LOCK |
| 0x4000_6000 | Config `dig_apb_regbank` (16 CFG + 4 STAT) | - | CFG i @ 4i -> `cfg[8i+7:8i]` (+ `cfg_wr[i]` strobe); STAT j @ 0x100+4j <- `stat[8j+7:8j]` (2-FF sync) |
| 0x4000_7000 | IRQ ctl `dig_soc_irqctl` | - | 00 STATUS (raw), 04 ENABLE (reset 0xFF), 08 PENDING, 0C SWI |
| other | unmapped | | bridge answers after 1 cycle, rdata 0 (CPU has no bus error input: silently ignored) |

APB registers: 32-bit accesses only. IRQ 6 = `ext_irq` pin (2-FF synchronized), 7 reserved. CPU `irq` =
`|(STATUS & ENABLE) | SWI` (level); the handler reads IRQCTL PENDING and clears the source in the peripheral.

### Ports

`clk`, `rst_n` (async pad reset), `uart_txd/rxd`, `gpio_in/out/oe[31:0]`, `spi_sclk/mosi/miso`, `spi_cs_n[3:0]`,
`i2c_scl_i/scl_oe/sda_i/sda_oe` (open drain: `_oe` = 1 pulls low, external pull-ups), `pwm[3:0]`, `cfg[127:0]` +
`cfg_wr[15:0]` (analog trims), `stat[31:0]` (analog status), `ext_irq`, `sys_rst_n` (system reset out).

### Resets and watchdog

`dig_reset_sync` turns the pad reset into `por_n`. The watchdog is on `por_n`, so its `STATUS.TIMEOUT` survives the
watchdog reset. `sys_rst_n` (CPU, bridge, other peripherals, RAM glue) is low while `por_n` is low or `wdt_rst`
pulses, released 2 clk later (flop output). The RAM has no reset: after a watchdog reset the CPU restarts at 0x0 on
the RAM image, so firmware must not rely on initialized writable `.data` (crt0 clears `.bss` every boot) and must
stop or kick the watchdog, which stays enabled.

### Program loading

`dig_ram_sp` has no initialization. In simulation the testbench writes the image into `dut.u_ram.mem` (hierarchical
assignments generated from `fw.bin`) before releasing `rst_n`. A real chip needs a boot path:
- a boot ROM at the reset address (mask ROM / ROM macro, or a small case-statement ROM cell for a few hundred
  words) that copies firmware from an SPI flash on `spi_cs_n[0]` into RAM and jumps to it (move RAM to e.g.
  0x1000_0000 or the ROM to a high address and set `RESET_ADDR`), or
- an external loader that writes the RAM while the CPU is held in reset (e.g. a dig_spi_slave-style port on the
  memory bus; not built).
A parameterized `dig_soc_bootrom` was not built (a hardcoded program as a parameter is unwieldy for yosys /
Verilator and is not a real boot solution); `fw.hex` is written for whoever adds a ROM generator.

## Firmware demo (scripts/soc_fw/main.c)

Boot 1: UART 3.125 MBd at 100 MHz (BAUDDIV 1, for simulation speed) prints `hello`, waits for one RX character and
echoes `rx=<c>`; GPIO[15:0] outputs 0xA5 then toggles to 0x5A and checks the loopback + 0xBEEF on [31:16]; writes
the 16 CFG registers (pattern `(i*0x11)^0xA5`) and reads them back, reads the 4 STAT registers; SPI (mode 0, 32-bit,
SCLK clk/8) writes regs 2..4 of an external SPI register device and reads them back; I2C (SCL clk/40) writes regs 5,
6 of a device at 0x50, reads them back with a repeated START, and gets a NACK at 0x52; PWM period 10 with duties
3/8/0/always; timer interrupt every 400 clk (3 interrupts); external interrupt (GPIO8 -> tb -> `ext_irq`); software
interrupt; watchdog kicked throughout, lock / unlock checked; prints `ok` (or `E<code> <got> <exp>` lines and
`FAIL`), then stops kicking: the watchdog resets the system after 2000 clk.
Boot 2: `WDT STATUS.TIMEOUT` = 1 -> stop watchdog, clear flag, print `wdt reset`, GPIO[15:0] = 0x0D0E.

## Verification (tb_dig_soc_top, Undine run_rtl_sim)

PASS, 19.9k cycles (199 us at 100 MHz), a few seconds of Verilator. The testbench decodes `uart_txd` (8N1,
32 clk/bit) and checks the transcript `hello\nrx=Z\nok\nwdt reset\n` character by character (on a mismatch it keeps
printing the firmware's error lines, then fails), sends `Z` on `uart_rxd`; external devices: `dig_spi_slave` +
`dig_regbank` (with a registered read stage, see IP issues) on `spi_cs_n[0]`, `dig_i2c_slave` (0x50) + `dig_regbank`
on a wired-AND bus; checks `cfg[127:0]`, the external devices' registers, GPIO A5 -> 5A, timer irq >= 3 rising
edges, CPU irq >= 5, PWM high counts over 200 clk (60/160/0/200, exact), exactly one `sys_rst_n` pulse (watchdog)
and 0x0D0E after it, and no access to unmapped addresses.

`lint_rtl dig_soc_top`: one warning, `SYNCASYNCNET` in `dig_reset_sync.sr` (Verilator treats the vector as one
signal: `sr[1]` drives async resets, `sr[0]` is shifted synchronously). A false positive of the IP cell (any use of
dig_reset_sync whose output drives an async reset gets it); fix in dig_reset_sync by splitting `sr` into separate
regs, or waive. `lint_rtl tb_dig_soc_top` adds only tb-style warnings (BLKSEQ / PROCASSINIT in the tb, and
SYNCASYNCNET on `sys_q` because the tb monitor samples `sys_rst_n`). `dig_soc_irqctl`: lint clean, `tb_dig_soc_irqctl` PASS.

## Area (yosys, sky130_fd_sc_hd tt_025C_1v80, `synth -flatten; dfflibmap; abc`, pre-placement)

| Configuration | Area um^2 | Std cells |
|---|---|---|
| dig_soc_top, RAM as a black box (everything except the RAM) | 145,154 | 13,127 (+1 RAM) |
| dig_soc_top with dig_ram_sp 1024 x 32 in flops | 1,381,517 (RAM ~1.24 M, 90 %) | 91,113 (34,176 edfxtp flops) |

The RAM in flops dominates (32k flops + read mux); use an SRAM macro (sky130_sram_macros 2 x 2 KiB 32x512, or
DFFRAM) for a real chip. Without the RAM the budget is roughly: CPU ~74k (half of it the register file), SPI 18k,
timer 13k, UART 10.5k, GPIO 10k, regbank 7.8k, WDT 5.6k, I2C 4.2k, bridge 3.6k, irqctl / glue < 1k
(per-cell numbers from the dig-soc / dig-comms notes). Flops are 56 % of the non-RAM area. No timing analysis
(no LibreLane run yet).

## IP issues found

- **dig_spi_slave + dig_regbank do not work wired directly** (reads): the slave issues the two prefetch reads
  back-to-back (`reg_re` on consecutive cycles, `reg_addr` = {A[6:1],0} then {A[6:1],1}) and captures `reg_rdata`
  one edge after each `reg_re`, but dig_regbank's `rdata` is combinational from `addr`, which by then shows the
  second address: the first byte of a read from an even address A returns reg[A+1] (and buf1 also gets reg[A+1]).
  Seen in the SoC test (SPI read of 02 gave 5A 5A 3C instead of A5 5A 3C) and in `tb_dig_spi_regbank` (failing
  when checked). Workaround here (testbench only): a registered read stage (`rdata` latched on `reg_re`), which the
  slave's documented contract allows. Fix belongs in dig_spi_slave (space the two candidate reads, or capture in
  the `reg_re` cycle for a combinational bank) or in the dig_regbank / dig-soc notes that claim the direct wiring works.
- `dig_reset_sync`: SYNCASYNCNET lint warning at every use that drives async resets (see above).
- Not a bug, a pitfall worth documenting in dig_apb_wdt: after a watchdog reset the watchdog (power-on domain) is
  still enabled with RST_EN and expires again unless firmware stops / kicks it early in boot.
- The CPU has no bus-error input: accesses to unmapped addresses return 0 silently (the bridge's `err` is unused).

## Unfinished / caveats

- No boot ROM / flash boot (see Program loading). No debug port.
- `dig_ram_sp` model only; RAM read happens with `cs` held for 2 cycles (the write is repeated once with the same
  data, harmless for an SRAM macro too).
- UART BAUDDIV = 1 in the demo is for simulation speed; set it for the real clock (e.g. 26 at 50 MHz -> 115.2 kBd).
- Areas are yosys-only; no LibreLane run, no timing.
