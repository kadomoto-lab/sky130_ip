# sky130_dig_ip

Digital building blocks for SKY130, written in synthesizable SystemVerilog. The package has a small RV32I
CPU, an APB3 bridge, SPI / I2C / UART, GPIO, a timer with PWM, a watchdog, FIFOs, CDC cells, CRC / PRBS, a SAR ADC
controller, register banks for analog trims, and an example microcontroller SoC (`dig_soc_top`).

| | |
|---|---|
| Package | `sky130_dig_ip` 0.3.0, Apache-2.0 |
| PDK | SKY130A, standard cells `sky130_fd_sc_hd`, PDK commit `8afc8346a57f` (`8afc8346a57fe1ab7934ba5a6056ea8b43078e71`) |
| Language | Verilog-2005-compatible SystemVerilog subset that both Yosys and Verilator accept. One module per cell folder, `<cell>/<cell>.sv`, named like the cell; no `include`, no `$readmem` in synthesizable cells |
| Sibling package | `sky130_ana_ip` (analog `ana_*` cells, same repository, `libs/sky130_ana_ip`) |

**Status**

- **RTL**: every cell has a self-checking testbench (`tb_dig_*/tb_dig_*.sv`; the `dig_soc_top_1k` wrapper is covered by
  `tb_dig_soc_top`), and they all run in Undine (`run_rtl_sim`, Verilator).
- **Synthesis**: Yosys maps every synthesizable cell to `sky130_fd_sc_hd` (tt_025C_1v80). The areas in section 2 come from that run.
- **Hardened macros**: 33 cells were hardened with LibreLane 3.0.17 (place and route, 9-corner STA, DRC, LVS) and ship
  an `.oas` layout. All 33 are DRC and LVS clean. Two have timing caveats: `dig_cpu_rv32i` misses its 20 ns target at
  the ss corners, and `dig_soc_top_1k` meets all corners only with its clock relaxed to 35 ns. The other 31 meet their
  target (20 ns, 50 MHz; 10 ns for `dig_sar_ctrl`) at all 9 corners. See [section 6](#6-hardened-macros) and
  [section 7](#7-limitations).
- **Not hardened**: only `dig_soc_top` with its default 4 KiB RAM. It is RTL only, has no layout and has not been
  timed. Its 1 KiB variant `dig_soc_top_1k` is hardened.
- **`dig_ram_sp` is a flop RAM**: it synthesizes to flip-flops. Its layout (256 x 32, 0.88 x 0.89 mm, 42 mW) is
  clean, but in a real chip use an SRAM macro (`sky130_sram_macros` / OpenRAM) or DFFRAM.

**Changes in 0.3.0**: integration constraints. The intents of `dig_ram_sp`, `dig_reset_sync`, `dig_clk_div` and
`dig_sar_ctrl` carry constraints of rule type `integration` (timing per corner, pin placement, a lint waiver, the
comparator strobe, the `diode_2` model bug) with numbers from the sky130_soc tape-out-ready examples; see
[section 9](#9-integrating-this-library). The RTL, macros and layouts are those of 0.2.0. pkg check asks only for
a patch bump; it is a minor version to be released together with `sky130_ana_ip` 0.3.0 (behavioural stand-ins of the analog blocks).

**Changes in 0.2.0**: one folder per cell. Each cell's files moved from the top of the library into its cell
folder (`dig_crc/dig_crc.sv`, `.sym`, `.sch`, `.oas`, ...), as Undine's project format 4 arranges a library, and a schematic
places a macro as `sky130_dig_ip/<cell>/<cell>.sym`. The cells themselves are those of 0.1.3. It needs an Undine with
cell folders (project format 4); an older Undine installs 0.1.x only. A minor version, since in 0.x that is the
breaking one.

**Changes in 0.1.3**: the first public release, from https://github.com/kadomoto-lab/sky130_ip and the default
package index. The cells are those of 0.1.2; only the manifest's `repository` changed.

**Changes in 0.1.2**: every hardened macro now has a symbol (`<cell>/<cell>.sym` since 0.2.0), so it can be placed in a schematic.
The 30 macros with at most 3000 standard cells also ship a gate-level schematic (`<cell>/<cell>.sch`, drawn from the
LibreLane netlist with the PDK's `sky130_stdcells` symbols), and Undine's own LVS matches all 30 against their layouts.
The three large macros (`dig_ram_sp`, `dig_cpu_rv32i`, `dig_soc_top_1k`) have a symbol only.

**Changes in 0.1.1**: 20 more cells hardened and exported (the cores, FIFOs, CDC cells, utilities, `dig_regbank`,
`dig_soc_irqctl` and `dig_ram_sp`), so 33 of the 34 cells now ship a layout.

---

## 1. Using the package from an Undine project

```sh
# from the Undine checkout (pixi environment)
# from the default package index (kadomoto-lab/undine-index):
pixi run python -m undine pkg add <project> sky130_dig_ip
# or straight from git:
pixi run python -m undine lib add <project> sky130_dig_ip https://github.com/kadomoto-lab/sky130_ip.git --rev sky130_dig_ip-v0.3.0 --subdir libs/sky130_dig_ip
```

The repository holds two packages (`sky130_ana_ip` and `sky130_dig_ip`), so Undine names the release tag
`<name>-v<version>`: this release is `sky130_dig_ip-v0.3.0`, not `v0.3.0`.

Since 0.2.0 the package uses Undine's cell folders (one folder per cell, `<cell>/<cell>.sv`, `<cell>/<cell>.oas`), so it needs an
Undine with project format 4; a project on an older Undine stays on 0.1.x
(`pkg add <project> sky130_dig_ip@~0.1`, or `--rev sky130_dig_ip-v0.1.3`). A hardened macro's symbol is placed
by its folder path, for example `C {sky130_dig_ip/dig_crc/dig_crc.sym}`.

The cells are RTL modules. To use one, instantiate it by module name in your own `.sv`. Undine's `lint_rtl` and
`run_rtl_sim` read the dependency's RTL automatically, so you don't copy any files. Wrapper cells instantiate their
cores (for example, `dig_apb_uart` uses `dig_uart`, which uses `dig_comms_fifo`), so everything a cell needs is in
the package. Cell names carry the `dig_` prefix so they never clash with `sky130_ana_ip` or the PDK.

**Exported and internal cells.** Undine exports only cells that have a `.sym`, `.sch` or `.oas` file.
`[exports]` in `undine-package.toml` lists the 33 hardened macros, which have an `.oas` layout and a `.sym` symbol
(section 6). Undine marks the cells without a layout (`dig_soc_top` and the `tb_dig_*` testbenches)
`internal`. That only hides the cell from the symbol picker and `list_symbols`. The RTL is still installed, and
you use it the same way: instantiate the module by name, and `lint_rtl`, `run_rtl_sim` and a LibreLane flow
read it. The `sky130_fd_sc_hd__*/sky130_fd_sc_hd__*.oas` files (layout-only cells, one folder each) are copies
of the standard-cell layouts that the macro layouts reference. They are installed so that the macro layouts are complete, and as layout-only cells they do not clash
with the PDK's `sky130_fd_sc_hd` library.

```systemverilog
dig_apb_uart u_uart (.clk, .rst_n, .psel(psel[0]), .penable, .pwrite, .paddr, .pwdata,
                     .prdata(prdata0), .pready(pready[0]), .pslverr(pslverr[0]), .irq(uart_irq),
                     .txd(uart_txd), .rxd(uart_rxd));
```

### Conventions

- **Clock and reset**: single clock `clk` (rising edge) and asynchronous active-low reset `rst_n`. CDC cells
  have one clock and one reset per domain. `dig_ram_sp` has no reset.
- **Core and wrapper**: each peripheral comes as a core `dig_<periph>` with plain ports, usable without a bus, and
  an APB3 wrapper `dig_apb_<periph>`.
- **APB3 slave ports**: `clk, rst_n, psel, penable, pwrite, paddr[11:0], pwdata[31:0], prdata[31:0], pready, pslverr`,
  plus `irq` (a level signal) where the block has one.
  - Every wrapper uses `pready = 1` (no wait states) and `pslverr = 0`, and `prdata` is combinational from `paddr`.
  - Only `paddr[11:2]` is decoded; `paddr[1:0]` is ignored.
  - Unmapped offsets read 0 and ignore writes.
  - Use 32-bit accesses: APB3 has no byte strobes.
- **Register bus** (a slave interface driven by `dig_spi_slave` and `dig_i2c_slave`, served by `dig_regbank`):
  `reg_addr[6:0], reg_wdata[7:0], reg_we, reg_re, reg_rdata[7:0]`.
  - `reg_we` pulses for 1 clk with `reg_addr` / `reg_wdata` valid.
  - `reg_re` pulses for 1 clk with `reg_addr` valid. The slave captures `reg_rdata` on the next clk edge, so a
    registered bank works.
  - The bank must not have read side effects, because `dig_spi_slave` prefetches.
  - Behind `dig_spi_slave`, set `dig_regbank` parameter `RD_REG = 1` (see section 5).
- **Memory bus** (CPU master, bridge slave): valid/ready, `req, we, addr[31:0], wdata[31:0], be[3:0], rdata, ready`
  (see section 4.4).

---

## 2. Cell catalogue

Area and cell counts come from Yosys (`synth -flatten; dfflibmap; abc; stat`) against `sky130_fd_sc_hd__tt_025C_1v80.lib`,
with default parameters unless noted. They are **pre-P&R estimates**: no buffering, clock tree or fill, and abc
was run without a dont_use list, so expect +/- a few %. APB wrappers include their core and FIFOs. Every cell in
these tables except `dig_soc_top` also ships a LibreLane layout of its default parameters; section 6 has the die
sizes and the signoff timing.

### CPU and bus

| Cell | Purpose | Key ports / parameters | Area um^2 | Cells | Testbenches |
|---|---|---|---|---|---|
| `dig_cpu_rv32i` | Multi-cycle RV32I core with minimal M-mode, one unified memory port | `mem_req, mem_we, mem_addr, mem_wdata, mem_be, mem_rdata, mem_ready, irq`; `RESET_ADDR` (0x0) | 72957 | 6942 | `tb_dig_cpu_rv32i`, `tb_dig_cpu_rv32i_isa`, `tb_dig_apb_cpu_periph` |
| `dig_apb_bridge` | Memory bus to APB3 master with a decoder for up to 8 x 4 KiB slaves | `req, we, addr, wdata, be, rdata, ready, err`; `psel[7:0], penable, pwrite, paddr[11:0], pwdata, pstrb, prdata[255:0], pready[7:0], pslverr[7:0]`; `NSLV` (8), `BASE` (0x4000_0000) | 3593 | 377 | `tb_dig_apb_bridge`, `tb_dig_apb_periph_sys`, `tb_dig_apb_cpu_periph` |

### Memories and FIFOs

| Cell | Purpose | Key ports / parameters | Area um^2 | Cells | Testbenches |
|---|---|---|---|---|---|
| `dig_ram_sp` | Behavioural single-port RAM with byte enables and synchronous read (**flop RAM**; use an SRAM macro in a real chip) | `cs, we, be, addr, wdata, rdata`; `WORDS` (256), `DW` (32) | 309249 (256x32, flops) | 16061 | `tb_dig_ram_sp` |
| `dig_sync_fifo` | Synchronous FIFO, first-word-fall-through (FWFT), any depth >= 2 | `clr, wr_en, wdata, rd_en, rdata, full, empty, count, overflow, underflow`; `WIDTH` (8), `DEPTH` (16) | 5600 (8x16) | 330 | `tb_dig_sync_fifo`, `tb_dig_sync_fifo_stress` |
| `dig_async_fifo` | Dual-clock FIFO with gray pointers, FWFT, depth 2^AW | `wclk, wrst_n, winc, wdata, wfull, wlevel`; `rclk, rrst_n, rinc, rdata, rempty, rlevel`; `WIDTH` (8), `AW` (4, >= 2) | 6497 (8x16) | 322 | `tb_dig_async_fifo`, `tb_dig_async_fifo_stress` |
| `dig_comms_fifo` | Small FWFT FIFO used by the SPI master and UART (DEPTH a power of 2) | `push, wdata, pop, rdata, full, empty, count, clr`; `WIDTH` (8), `DEPTH` (8) | 2932 (8x8) | 201 | `tb_dig_comms_fifo` |

### Communication

| Cell | Purpose | Key ports / parameters | Area um^2 | Cells | Testbenches |
|---|---|---|---|---|---|
| `dig_spi_master` | SPI master core: modes 0-3, MSB or LSB first, 8/16/32 bit, 4 manual CS | `cpol, cpha, lsb_first, len[1:0], div[15:0], start, tx_data, rx_data, busy, done, cs_en[3:0], cs_n[3:0], sclk, mosi, miso` | 6724 | 724 | `tb_dig_spi_master`, `tb_dig_spi_master_protocol`, `tb_dig_spi_interop` |
| `dig_apb_spi_master` | APB3 SPI master with 4-deep 32-bit TX/RX FIFOs | APB3, `irq, sclk, mosi, miso, cs_n[3:0]` | 18231 | 1331 | `tb_dig_apb_spi_master`, `tb_dig_apb_spi_master_ovf`, `tb_dig_apb_comms_protocol` |
| `dig_spi_slave` | SPI mode-0 slave that drives the register bus (oversampled, SCLK <= clk/4) | `sclk, mosi, cs_n, miso, miso_oe`, register bus | 3508 | 330 | `tb_dig_spi_slave`, `tb_dig_spi_interop`, `tb_dig_spi_regbank` |
| `dig_i2c_master` | I2C master core: byte commands, clock stretching, arbitration-lost detection, input glitch filter | `prescale[15:0], cmd_valid, cmd_start/stop/write/read/nack, tx_data, rx_data, rx_nack, busy, done, arb_lost, scl_i, scl_o_en, sda_i, sda_o_en`; `FILT` (4) | 3098 | 296 | `tb_dig_i2c`, `tb_dig_i2c_fm_spike` |
| `dig_apb_i2c_master` | APB3 I2C master | APB3, `irq, scl_i, scl_o_en, sda_i, sda_o_en`; `FILT` (4) | 4442 | 418 | `tb_dig_apb_i2c_master`, `tb_dig_i2c_apb_interop`, `tb_dig_apb_i2c_cmd_race`, `tb_dig_apb_comms_protocol` |
| `dig_i2c_slave` | I2C slave (7-bit `dev_addr` port) that drives the register bus; glitch filter, SDA hold delay | `dev_addr[6:0], scl_i, scl_o_en (=0), sda_i, sda_o_en, addressed`, register bus; `FILT` (4), `HOLD` (8) | 3184 | 270 | `tb_dig_i2c`, `tb_dig_i2c_apb_interop`, `tb_dig_i2c_regbank` |
| `dig_uart` | 8N1 UART core: 16x oversampling, 8-deep TX/RX FIFOs, framing / overrun flags | `baud_div[15:0], tx_en, rx_en, tx_wdata, tx_push, tx_full, tx_empty, tx_idle, rx_rdata, rx_pop, rx_empty, rx_full, frame_err, overrun, *_clr, txd, rxd`; `DEPTH` (8) | 9530 | 770 | `tb_dig_uart` |
| `dig_apb_uart` | APB3 UART | APB3, `irq, txd, rxd` | 10465 | 857 | `tb_dig_apb_uart`, `tb_dig_uart_apb_interop`, `tb_dig_apb_comms_protocol` |

### Timers, GPIO and watchdog

| Cell | Purpose | Key ports / parameters | Area um^2 | Cells | Testbenches |
|---|---|---|---|---|---|
| `dig_timer` | 32-bit timer with prescaler and compare, plus NPWM PWM channels | `en, clr, prescale, cmp, auto_reload, count, match, pwm_en, pwm_period, pwm_duty, pwm_out`; `NPWM` (4) | 7796 | 755 | `tb_dig_timer`, `tb_dig_timer_corners` |
| `dig_apb_timer` | APB3 timer / PWM | APB3, `irq, pwm_out[NPWM-1:0]`; `NPWM` (4) | 13912 | 1197 | `tb_dig_apb_timer` |
| `dig_gpio` | GPIO core: input sync and edge interrupts | `gpio_in/out/oe, dout, doe, rise_ie, fall_ie, irq_clr, din, irq_pend, irq`; `W` (32) | 4073 | 300 | `tb_dig_gpio`, `tb_dig_gpio_corners` |
| `dig_apb_gpio` | 32-bit APB3 GPIO with SET / CLR / TGL | APB3, `irq, gpio_in/out/oe[31:0]` | 10043 | 887 | `tb_dig_apb_gpio` |
| `dig_wdt` | Watchdog core: counts down, warning pulse, reset pulse | `en, rst_en, load, warn, kick, count, warn_pulse, timeout, wdt_rst`; `RST_CYCLES` (16) | 2308 | 211 | `tb_dig_wdt`, `tb_dig_wdt_corners` |
| `dig_apb_wdt` | APB3 watchdog with key kick and lock | APB3, `irq, wdt_rst`; `RST_CYCLES` (16) | 5563 | 497 | `tb_dig_apb_wdt` |

### CDC and utilities

| Cell | Purpose | Key ports / parameters | Area um^2 | Cells | Testbenches |
|---|---|---|---|---|---|
| `dig_sync2` | 2-FF synchronizer (single-bit levels or gray buses only) | `d, q`; `WIDTH` (1), `RESET_VAL` | 50 (W=1) | 2 | `tb_dig_sync2`, `tb_dig_cdc_misc_stress` |
| `dig_reset_sync` | Reset synchronizer: asynchronous assert, synchronous release | `rst_n, rst_n_out`; `STAGES` (2, use >= 2) | 50 | 2 | `tb_dig_reset_sync`, `tb_dig_cdc_misc_stress` |
| `dig_pulse_sync` | Toggle-based CDC for single-cycle pulses | `src_clk, src_rst_n, src_pulse, src_busy, dst_clk, dst_rst_n, dst_pulse` | 176 | 9 | `tb_dig_pulse_sync`, `tb_dig_pulse_sync_stress` |
| `dig_clk_div` | Integer clock divider plus a tick (clock enable) output | `en, div[DW-1:0], clk_out, tick`; `DW` (16) | 2002 | 185 | `tb_dig_clk_div`, `tb_dig_clk_div_stress` |
| `dig_debounce` | Debouncer with a 2-FF sync | `tick, din, dout, rise, fall`; `COUNT` (16), `RESET_VAL` | 323 | 24 | `tb_dig_debounce`, `tb_dig_cdc_misc_stress` |
| `dig_edge_detect` | Rise / fall / any-edge pulses | `din, rise, fall, any`; `WIDTH` (1), `SYNC` (0), `RESET_VAL` | 121 (W=1) | 7 | `tb_dig_edge_detect`, `tb_dig_cdc_misc_stress` |
| `dig_crc` | Byte-serial CRC engine (1 byte/clk) with presets for CRC-8, CRC-16-CCITT and CRC-32 | `init, din_valid, din[7:0], crc`; `WIDTH, POLY, INIT, REFIN, REFOUT, XOROUT` (default CRC-32) | 1974 (CRC-32) | 189 | `tb_dig_crc`, `tb_dig_crc_stress` |
| `dig_lfsr` | PRBS7/15/31 generator plus a self-synchronizing checker | `sel, gen_en, gen_init, gen_inv, gen_out, chk_en, chk_in, chk_inv, chk_clr, chk_err, chk_lock, chk_err_cnt[15:0]` | 4019 | 319 | `tb_dig_lfsr`, `tb_dig_lfsr_stress` |

### Mixed-signal helpers

| Cell | Purpose | Key ports / parameters | Area um^2 | Cells | Testbenches |
|---|---|---|---|---|---|
| `dig_sar_ctrl` | Successive-approximation (SAR) ADC controller | `start, cmp, sample, dac[N-1:0], dout, done, busy`; `N` (8), `SAMPLE_CYCLES` (2) | 1254 | 114 | `tb_dig_sar_ctrl`, `tb_dig_sar_ctrl_stress` |
| `dig_regbank` | NREG x 8-bit config / trim registers and NSTAT x 8-bit status inputs on the register bus | `addr[6:0], wdata, we, re, rdata, cfg, cfg_wr, stat, stat_rd`; `NREG` (16), `NSTAT` (4), `STAT_BASE` (0x40), `RST_VAL`, `STAT_SYNC` (1), `RD_REG` (0) | 7794 (RD_REG=0) / 8169 (RD_REG=1) | 498 / 536 | `tb_dig_regbank`, `tb_dig_spi_regbank`, `tb_dig_i2c_regbank` |
| `dig_apb_regbank` | APB3 wrapper of `dig_regbank` (RD_REG=0) | APB3, `cfg, cfg_wr, stat, stat_rd`; `NREG, NSTAT, RST_VAL, STAT_SYNC` | 7791 | 502 | `tb_dig_apb_regbank` |

### SoC example

| Cell | Purpose | Key ports / parameters | Area um^2 | Cells | Testbenches |
|---|---|---|---|---|---|
| `dig_soc_irqctl` | Small APB interrupt block: status, mask, software IRQ | APB3, `irq_in[NIRQ-1:0], irq`; `NIRQ` (8, 1..32) | < 1k | - | `tb_dig_soc_irqctl` |
| `dig_soc_top` | RV32I microcontroller: CPU, 4 KiB RAM, bridge, 7 peripherals, IRQ controller, resets | `clk, rst_n, uart_*, gpio_*[31:0], spi_*, spi_cs_n[3:0], i2c_scl/sda_i/_oe, pwm[3:0], cfg[127:0], cfg_wr[15:0], stat[31:0], ext_irq, sys_rst_n`; `RAM_WORDS` (1024) | 145154 without RAM / 1381517 with the flop RAM | 13127 (+RAM) / 91113 | `tb_dig_soc_top` |
| `dig_soc_top_1k` | Thin wrapper `dig_soc_top #(.RAM_WORDS(256))`: 1 KiB RAM at 0x0..0x3FF, same ports. This is the hardened SoC variant (section 6); firmware must fit in 1 KiB | same as `dig_soc_top` | not synthesized separately | - | - (wrapper; the SoC is covered by `tb_dig_soc_top`) |

The `dig_soc_top` area without the RAM breaks down roughly as: CPU ~74k (half of it the register file), SPI 18k,
timer 13k, UART 10.5k, GPIO 10k, regbank 7.8k, WDT 5.6k, I2C 4.2k, bridge 3.6k, and irqctl / glue < 1k. Flops are
56 % of the non-RAM area. With the 1024x32 flop RAM, the RAM is ~1.24M um^2 (90 %).

---

## 3. Register maps (APB peripherals)

All offsets are byte offsets of 32-bit registers.

### dig_apb_uart (+ `txd, rxd`)

| Off | Name | Bits |
|---|---|---|
| 0x00 | DATA | W [7:0] push TX FIFO (ignored when full); R [7:0] pop RX FIFO (0 and no pop when empty) |
| 0x04 | STATUS | R [0] RX_NOT_EMPTY [1] RX_FULL [2] TX_EMPTY [3] TX_FULL [4] TX_IDLE (FIFO empty and shifter idle); W1C [5] FRAME_ERR [6] RX_OVERRUN |
| 0x08 | CTRL | RW [0] TX_EN [1] RX_EN, reset 0x3 |
| 0x0C | BAUDDIV | RW [15:0], baud = f_clk / (16 (BAUDDIV+1)), reset 26 (115.7 kBd at 50 MHz, +0.5 %); writable any time (see section 5) |
| 0x10 | IRQ_EN | RW [0] RX_NOT_EMPTY [1] TX_EMPTY [2] ERROR (FRAME_ERR or RX_OVERRUN); irq = OR of enabled sources (level) |

### dig_apb_gpio (+ `gpio_in/out/oe[31:0]`)

| Off | Name | Bits |
|---|---|---|
| 0x00 | OUT | RW output data |
| 0x04 | OE | RW output enable (1 = drive pad) |
| 0x08 | IN | R synchronized pad input (2-cycle latency) |
| 0x0C | RISE_IE | RW rising-edge interrupt enable |
| 0x10 | FALL_IE | RW falling-edge interrupt enable |
| 0x14 | IRQ | R/W1C pending edge interrupts; irq = OR(IRQ) |
| 0x18 | OUT_SET | W OUT \|= wdata (reads 0) |
| 0x1C | OUT_CLR | W OUT &= ~wdata (reads 0) |
| 0x20 | OUT_TGL | W OUT ^= wdata (reads 0) |

### dig_apb_spi_master (+ `sclk, mosi, miso, cs_n[3:0]`)

| Off | Name | Bits |
|---|---|---|
| 0x00 | CTRL | RW [0] CPOL [1] CPHA [2] LSB_FIRST [5:4] LEN (0: 8, 1: 16, 2/3: 32 bit); W [8] TX_FLUSH [9] RX_FLUSH (self-clearing, read 0) |
| 0x04 | DIV | RW [15:0], SCLK = f_clk / (2 (DIV+1)), reset 4 |
| 0x08 | TXDATA | W push TX FIFO (right-aligned, ignored when full). A transfer starts whenever the TX FIFO holds a word and the core is idle |
| 0x0C | RXDATA | R pop RX FIFO (0 when empty) |
| 0x10 | STATUS | R [0] BUSY (transfer running or TX FIFO not empty) [1] TX_FULL [2] TX_EMPTY [3] RX_FULL [4] RX_NOT_EMPTY; W1C [5] DONE [6] RX_OVF; R [10:8] TX_COUNT [14:12] RX_COUNT |
| 0x14 | CS | RW [3:0] chip-select enables (1 sets cs_n[i] low); software frames the transfers |
| 0x18 | IRQ_EN | RW [0] DONE [1] RX_NOT_EMPTY [2] TX_EMPTY; irq level |

A received word is either stored in the RX FIFO or dropped with RX_OVF set. An RXDATA read in the same clk frees a slot, so the word is stored.

### dig_apb_i2c_master (+ `scl_i, scl_o_en, sda_i, sda_o_en`, open drain: `_o_en = 1` pulls low)

| Off | Name | Bits |
|---|---|---|
| 0x00 | PRESCALE | RW [15:0] quarter SCL period - 1, f_SCL ~ f_clk / (4 (PRESCALE+1)); reset 124 (~99 kHz at 50 MHz); 32 gives ~360 kHz Fast-mode at 50 MHz. Writable any time (a lower value ends the current quarter at once) |
| 0x04 | CTRL | RW [0] EN [1] IRQ_EN |
| 0x08 | CMD | W [0] STA [1] STO [2] WR [3] RD [4] NACK (ACK value sent after RD). Runs when EN = 1 and BUSY = 0 (else ignored) and clears DONE. Reads 0 |
| 0x0C | TXDATA | RW [7:0] byte for WR |
| 0x10 | RXDATA | R [7:0] byte from the last RD |
| 0x14 | STATUS | R [0] BUSY [1] RX_NACK (1 = NACK after the last WR); W1C [2] ARB_LOST [3] DONE; irq = IRQ_EN & (DONE \| ARB_LOST) |

A command runs in the order [START or repeated START], then [WRITE + read ACK | READ + send ACK/NACK], then [STOP];
if both WR and RD are set, WR wins. A CMD accepted in the clk where the previous command finishes leaves DONE clear,
and ARB_LOST stays set (sticky, W1C only). Between commands the master holds SCL low unless the last command ended
with STOP.

### dig_apb_timer (+ `pwm_out[NPWM-1:0]`)

| Off | Name | Bits |
|---|---|---|
| 0x00 | CTRL | RW [0] EN [1] AUTO_RELOAD [2] IRQ_EN; W [3] CLR (clears COUNT / prescaler / PWM counter, reads 0) |
| 0x04 | PRESCALE | RW [15:0] tick every PRESCALE+1 clk |
| 0x08 | CMP | RW [31:0] compare value (period - 1 with AUTO_RELOAD) |
| 0x0C | COUNT | R [31:0] |
| 0x10 | STATUS | R/W1C [0] MATCH; irq = MATCH & IRQ_EN |
| 0x14 | PWM_EN | RW [NPWM-1:0] channel enables |
| 0x18 | PWM_PERIOD | RW [15:0] PWM period - 1 (ticks) |
| 0x20 + 4i | PWM_DUTY[i] | RW [15:0] high time in ticks (0: always low; > PWM_PERIOD: always high) |

PWM period and duty are shadowed and updated at the end of each PWM period, so updates are glitch free.

### dig_apb_wdt (+ `wdt_rst`)

| Off | Name | Bits |
|---|---|---|
| 0x00 | CTRL | RW* [0] EN [1] WARN_IRQ_EN [2] RST_EN |
| 0x04 | LOAD | RW* [31:0] timeout; expires LOAD+1 clk after a kick |
| 0x08 | WARN | RW* [31:0] early-warning count (use 0 < WARN < LOAD) |
| 0x0C | KICK | W 0x5A5A_A5A5 reloads the counter; any other value is ignored and sets BADKICK (reads 0) |
| 0x10 | COUNT | R current count |
| 0x14 | STATUS | R/W1C [0] WARN [1] TIMEOUT [2] BADKICK |
| 0x18 | LOCK | W 0x1ACC_E551 unlocks, any other value locks; R [0] = 1 when locked |

\* Writes to CTRL / LOAD / WARN are ignored while the watchdog is locked. After reset it is disabled and unlocked:
configure it, enable it, then lock it. irq = WARN & WARN_IRQ_EN. On expiry with RST_EN = 1, `wdt_rst` goes high for
RST_CYCLES (16) clk. Reset this cell with the power-on reset only, so that STATUS.TIMEOUT survives the watchdog reset.

### dig_apb_regbank (+ `cfg, cfg_wr, stat, stat_rd`)

| Off | Name | Bits |
|---|---|---|
| 0x000 + 4i | CFG[i] (i < NREG) | RW [7:0], reset RST_VAL; `cfg_wr[i]` pulses on a write |
| 0x100 + 4j | STAT[j] (j < NSTAT) | R [7:0] (2-FF synchronized if STAT_SYNC = 1); `stat_rd[j]` pulses on a read |
| others (incl. 0x200..0xFFF) | - | read 0, writes ignored, no alias |

### dig_soc_irqctl

| Off | Name | Bits |
|---|---|---|
| 0x00 | STATUS | R [NIRQ-1:0] raw level inputs |
| 0x04 | ENABLE | RW mask, reset all ones |
| 0x08 | PENDING | R STATUS & ENABLE |
| 0x0C | SWI | RW [0] software interrupt |

irq = OR(STATUS & ENABLE) | SWI (level). To clear an interrupt, clear the source in the peripheral's W1C register, not here.

### dig_regbank (register-bus addresses)

CFG[i] is at 0x00..NREG-1 (RW) and STAT[j] at STAT_BASE (0x40)..+NSTAT-1 (RO). Other addresses read 0.

---

## 4. Protocols and timing

### 4.1 SPI slave (`dig_spi_slave`)

- **Bus format**: mode 0 (CPOL 0, CPHA 0), MSB first, one transaction per CS-low period.
  - Byte 0 is `{RW, A[6:0]}`, with RW = 1 for a read.
  - Write: each following MOSI byte goes to A, A+1, A+2, ...
  - Read: each following byte returns reg[A], reg[A+1], ... on MISO. MISO is 0 during the command byte, and MOSI is ignored.
  - The address wraps from 0x7F to 0x00. A partial byte when CS rises is discarded.
- **Clock limit**: the pins are 2-FF synchronized into `clk`, so SCLK <= f_clk/4 (high and low >= 2 clk each).
- **MISO timing**: MISO is updated 2-3 clk after each **rising** SCLK. It is valid at the master's next rising edge.
- **Read prefetch**: after command bit 7 the slave reads both candidates `{A[6:1],0}` and `{A[6:1],1}`, and bit 8 selects one. During
  each data byte it reads the register for the next byte. An N-byte read therefore issues **N+3** register reads
  (`{A[6:1],0}`, `{A[6:1],1}`, A+1 .. A+N+1); the extra ones are discarded.
- **Shared MISO**: `miso_oe = ~cs_n` lets you tri-state MISO on a shared bus.

### 4.2 I2C slave (`dig_i2c_slave`)

- **Write**: `S {dev,0} A PTR A D0 A D1 A ... P`. D0 goes to reg[PTR], then the pointer auto-increments. A write with only PTR just sets the pointer.
- **Read**: `S {dev,1} A D0 A ... Dn N P`, starting at the current pointer. It normally follows `S {dev,0} A PTR A Sr`.
- **Pointer**: 7 bits, wraps 7F to 00. PTR bit 7 is ignored. The pointer is kept between transactions.
- **Wrong address**: no ACK; the slave ignores the bus until the next START.
- **Register reads**: one per transmitted byte, issued at the ACK of the previous byte. There is no clock stretching (`scl_o_en` is always 0).
- **`addressed`**: 1 from the address ACK until STOP / START. In a read it drops when the master NACKs.
- **Input filtering**: 2-FF sync plus a glitch filter (a change must be stable for FILT clk).
- **SDA hold**: SDA changes (2..3 + FILT + 1 + HOLD) clk after SCL falls. Choose (3+FILT+HOLD)/f_clk >= 300 ns and < tVD;DAT. The
  defaults FILT=4, HOLD=8 give 300 ns at 50 MHz.
- **SCL timing requirements**: SCL high >= FILT+6 clk and SCL low >= FILT+HOLD+6 clk, which means f_clk >= ~50 x f_SCL.

### 4.3 I2C master core timing

- **Bit timing**: each bit is 4 quarters of (prescale+1) clk. START takes 6 quarters and STOP 5.
- **Duty**: SCL low is exactly 2 quarters. SCL high is 2 quarters plus the input latency (2..3 + FILT clk) plus any clock stretching.
- **Inputs**: 2-FF sync plus a glitch filter. FILT=4 is 80 ns at 50 MHz, which is >= the Fast-mode tSP of 50 ns.
- **Arbitration**: arbitration is lost when a released SDA reads 0 while SCL is high, during a data bit or START. The master
  then releases both lines and ends the command with `arb_lost`.

### 4.4 CPU memory bus (`dig_cpu_rv32i`, served by `dig_apb_bridge`)

- **Handshake**:
  - The master holds `req, we, addr, wdata, be` stable until `ready`.
  - `ready` is a one-cycle pulse. The transfer completes at the rising edge where `req & ready`, and `rdata` must be
    valid in that cycle.
  - `ready` may be combinational in the request cycle (zero wait states) or come any number of cycles later.
- **No back-to-back requests**: the CPU drops `req` in the cycle after every completed transfer.
- **Addresses and byte lanes**:
  - Addresses are word aligned.
  - Fetches and word loads use `be = 1111`; lb/lh use the addressed lanes.
  - Stores replicate the data on all lanes (`sb` {4{b}}, `sh` {2{h}}), with `be` = the written lanes.
- **CPU timing** (W = wait cycles):
  - Sequence: FETCH (1+W), EXEC (1), then for loads / stores MEM (1+W) and 1 idle cycle.
  - ALU / branch / jump instructions take 2+W cycles; loads / stores take 4+2W.
- **Bridge**:
  - Decoding: slave i is at BASE + i*0x1000, selected by addr[31:15] == BASE[31:15] and addr[14:12] == i.
  - Cost: an APB access takes >= 3 cycles (request seen, SETUP, ACCESS) plus APB wait states.
  - Unmapped addresses complete after 1 cycle with `rdata = 0, err = 1`. `err` is only high together with `ready`.
  - `pstrb` is an APB4-style extra that APB3 peripherals ignore.
- **`dig_ram_sp` on this bus**: it needs one wait state because of its synchronous read. For example, register
  `ready <= req & cs & ~ready` and use `rdata = ram.rdata`, as `dig_soc_top` does.
- **Traps**:
  - mtvec is direct mode only.
  - ECALL (mcause 11), EBREAK (3), illegal instruction (2, mtval = instr), misaligned load (4) / store (6) /
    jump-or-branch target (0) (mtval = addr) all trap with mepc = the faulting instruction.
  - MRET restores MIE from MPIE. WFI is a no-op.
  - Unknown CSRs read 0 and ignore writes (no trap).
- **Interrupts** (behaviour after the fix):
  - `irq` is a level-sensitive machine external interrupt (mcause 0x8000000B, mtval 0).
  - It is taken when mstatus.MIE = 1 and mie.MEIE = 1.
  - It is checked in EXEC, **before** the fetched instruction executes, using the CSR state the previous instruction left.
  - That instruction is discarded and **mepc = its address**, so MRET re-executes it.
  - Consequences: `csrci mstatus,8` masks the interrupt for the very next instruction, and a `csrsi mstatus,8` / `mret`
    with an interrupt pending traps right away.

### 4.5 Example SoC (`dig_soc_top`)

```
rst_n --dig_reset_sync--> por_n --> dig_apb_wdt (power-on domain)
          por_n, wdt_rst --> sys_rst_n (2-flop release) --> everything else, port sys_rst_n
dig_cpu_rv32i --mem bus--+-- addr < 0x1000 --> RAM glue (1 wait state) --> dig_ram_sp 1024x32
                         +-- else -----------> dig_apb_bridge (BASE 0x4000_0000, 8 slots)
```

| Address | Block | IRQ bit |
|---|---|---|
| 0x0000_0000-0x0000_0FFF | RAM 4 KiB (`dig_ram_sp`, RAM_WORDS = 1024): code, data, stack; 2 bus cycles per access | - |
| 0x4000_0000 | UART `dig_apb_uart` | 0 |
| 0x4000_1000 | GPIO `dig_apb_gpio` (32 b) | 1 |
| 0x4000_2000 | SPI master `dig_apb_spi_master` | 2 |
| 0x4000_3000 | I2C master `dig_apb_i2c_master` | 3 |
| 0x4000_4000 | Timer + 4 PWM `dig_apb_timer` | 4 |
| 0x4000_5000 | Watchdog `dig_apb_wdt` (power-on reset domain) | 5 (warning) |
| 0x4000_6000 | Config `dig_apb_regbank`: 16 CFG to `cfg[127:0]`, 4 STAT from `stat[31:0]` | - |
| 0x4000_7000 | IRQ controller `dig_soc_irqctl` | - |
| other | unmapped: reads 0, writes ignored (silently, since the CPU has no bus-error input) | - |

- **IRQ map** (IRQCTL bits):
  - 0 UART, 1 GPIO, 2 SPI, 3 I2C, 4 TIMER, 5 WDT warning, 6 `ext_irq` pin (2-FF synchronized), 7 reserved (0).
  - CPU irq = OR(STATUS & ENABLE) | SWI.
  - The handler reads IRQCTL PENDING and clears the source in the peripheral.
- **Resets**:
  - `rst_n` (asynchronous, from the pad) goes through `dig_reset_sync` to become `por_n`, which resets only the watchdog.
  - `sys_rst_n` is low while `por_n` is low or `wdt_rst` pulses, and is released 2 clk later. It resets everything else
    and is also an output port.
  - The RAM is not reset. After a watchdog reset the CPU restarts at 0x0 with the RAM contents kept. The watchdog is
    still enabled, so firmware must stop or kick it early in boot. STATUS.TIMEOUT shows that the watchdog caused the reset.
- **Pins**: I2C `*_oe = 1` pulls the pad low (external pull-ups needed). GPIO has a per-bit OE. Software controls
  the SPI chip selects.

**Firmware and testbench generator** (in the sky130_ip repository; `scripts/` is not part of the package files, only
the generated `tb_dig_soc_top/tb_dig_soc_top.sv` is):

- `scripts/soc_fw/`: `soc.h` (memory map, register bits, CSR helpers), `crt0.S` / `link.ld`, `main.c` (demo and
  self-test), and `gen_tb.py` / `Makefile` / `tb_template.sv`.
  - `crt0.S` sets sp and mtvec and clears .bss on every boot. Its trap entry saves the caller-saved registers and
    calls `trap_handler(mcause, mepc)`.
- Toolchain: `~/opt/riscv64/bin/riscv64-unknown-elf-gcc -march=rv32i_zicsr -mabi=ilp32 -Os -nostdlib -ffreestanding`.
  `_zicsr` is needed for csrr/csrw with current gcc. The firmware is 2440 B of text and 20 B of bss.

```sh
cd ~/undine-projects/sky130_ip/scripts/soc_fw
make                      # = python3 gen_tb.py: fw.elf/.bin/.dis/.hex + regenerates libs/sky130_dig_ip/tb_dig_soc_top/tb_dig_soc_top.sv
cd ~/oca-gui-ref/upstream/undine-eda && export PATH=$HOME/.pixi/bin:$PATH UNDINE_PROJECT=sky130_ip
pixi run python -m undine call run_rtl_sim lib=sky130_dig_ip cell=tb_dig_soc_top --session <you>
```

- **Generated testbench**: `tb_dig_soc_top/tb_dig_soc_top.sv` is generated, so don't edit it by hand. It writes the image into
  `dut.u_ram.mem` before `rst_n` rises, then checks:
  - the UART transcript `hello\nrx=Z\nok\nwdt reset\n`
  - external SPI (`dig_spi_slave` + `dig_regbank`) and I2C (`dig_i2c_slave` at 0x50 + `dig_regbank`) register devices
  - GPIO loopback, `cfg`/`stat`, timer / external / software interrupts, and exact PWM duty counts
  - one watchdog reset and the restart after it
  - no access to unmapped addresses
- **Result**: PASS in ~19.9k cycles.
- **CPU self-tests**: `scripts/rv32i_test/gen_tb.py` (test.S + ctest.c) regenerates `tb_dig_cpu_rv32i/tb_dig_cpu_rv32i.sv`, and
  `scripts/rv32i_test/isa/gen_isa_tb.py` regenerates `tb_dig_cpu_rv32i_isa/tb_dig_cpu_rv32i_isa.sv` (2101 checks). Both use the same
  toolchain.

---

## 5. Known limitations and caveats

**General**
- The areas in section 2 are pre-P&R Yosys estimates, and the abc mapping includes a few `lpflow_isobufsrc` cells
  that LibreLane would exclude. The placed, routed and timed results of the 33 macros are in section 6, and
  their limitations in section 7. Only `dig_soc_top` (4 KiB RAM) has not been placed, routed or timed.
- APB wrappers have no pslverr and ignore `paddr[1:0]`. Unmapped offsets read 0. Only 32-bit accesses are supported (APB3 has no strobes).

**CPU / SoC**
- RV32I only, so no MUL/DIV. There are no counters (mcycle / minstret / rdcycle read 0), no vectored mtvec, and no
  debug port. Unknown CSRs don't trap.
- The register file is in flops (~37k um^2, about half the CPU). The critical path (regfile, 32-bit adder, branch
  compare / address) meets 20 ns at tt and ff but not at ss_100C_1v60. See section 7.
- The CPU has no bus-error input. The bridge's `err` is unused in the SoC, so unmapped accesses return 0 silently.
- `dig_ram_sp` is a flop model (309k um^2 for 1 KiB; 1.24M um^2 for the SoC's 4 KiB). The hardened 1 KiB layout
  is 0.88 x 0.89 mm and takes 42 mW (section 6). Replace it with
  `sky130_sram_1kbyte_1rw1r_32x256_8` / `sky130_sram_2kbyte_1rw1r_32x512_8` (`csb0 = ~cs, web0 = ~we, wmask0 = be`)
  or DFFRAM (`EN0 = cs, WE0 = be & {NB{we}}`). It has no reset and no initialization. In the SoC, a RAM read holds
  `cs` for 2 cycles, so a write is repeated once with the same data (harmless).
- The SoC has no boot ROM or flash boot. The testbench preloads the RAM. A real chip needs a boot ROM at the reset
  address that copies firmware from SPI flash on `spi_cs_n[0]`, or an external loader port. `fw.hex` is provided for a
  ROM generator.
- After a watchdog reset the watchdog is still enabled with RST_EN, so it expires again unless firmware stops or
  kicks it. Writable `.data` is not re-initialized, so don't rely on it.
- The demo firmware uses UART BAUDDIV = 1 (3.125 MBd at 100 MHz) for simulation speed. Set a real value, for example
  26 at 50 MHz for 115.2 kBd.
- `lint_rtl dig_soc_top` gives one `SYNCASYNCNET` warning in `dig_reset_sync.sr`. Verilator treats the vector as one
  signal: `sr[1]` drives async resets while `sr[0]` shifts synchronously. It is a false positive that appears in any
  use of `dig_reset_sync` that drives async resets. Waive it, or split `sr` into separate regs.

**Communication**
- **I2C Fast-mode**: the SCL duty is symmetric (low = 2 quarters), so 400 kHz cannot meet tLOW >= 1.3 us. You need
  (PRESCALE+1)/f_clk >= 0.65 us. At 50 MHz the fastest compliant setting is PRESCALE = 32, which measures
  **~360 kHz** (359.7 kHz, tLOW 1320 ns, tHIGH 1460 ns).
- The I2C master has no bus-busy detection of other masters before START (it only detects arbitration loss during
  transfers) and no timeout for an SCL held low forever.
- The I2C slave never stretches the clock. It needs f_clk >= ~50 x f_SCL.
- The SPI slave supports mode 0 only and needs SCLK <= f_clk/4.
- **SPI-slave read-ahead**: an N-byte read issues **N+3** register reads, so the bank must not have read side effects.
  `stat_rd` is unusable for clear-on-read status behind `dig_spi_slave`. It is exact behind APB and `dig_i2c_slave`.
- **`dig_regbank` behind `dig_spi_slave` needs `RD_REG = 1`**. The slave reads the two command-byte candidates back
  to back and samples `reg_rdata` two edges after `reg_re`. With the combinational `RD_REG = 0`, a read from an even
  address A returned reg[A+1] as its first byte. Behind `dig_i2c_slave` either setting works. `dig_apb_regbank` uses
  `RD_REG = 0`, because a zero-wait APB access needs combinational rdata.
- **UART**: 8N1 only. No parity, no 2 stop bits, no RTS/CTS. Bytes with a framing error are discarded, not stored with
  an error bit.
- **UART BAUDDIV**: it can be written at any time. Lowering it mid-frame only distorts the current bit, with no
  65536-clk stall. Write it while TX_IDLE and the line is idle to get clean frames.
- **SPI master**: software frames the transfers through CS. There is no automatic CS.

**Timers / watchdog**
- `dig_timer` with AUTO_RELOAD matches on COUNT >= CMP, so lowering CMP below COUNT reloads on the next tick.
  Without AUTO_RELOAD it matches on COUNT == CMP and keeps running. There is no one-shot mode: clear EN in the ISR.
- 100 % PWM duty needs DUTY > PERIOD, so PERIOD <= 0xFFFE. At 0xFFFF the maximum is 65535/65536.
- `dig_wdt`: use 0 < WARN < LOAD. WARN = 0 or WARN > LOAD never sets WARN, and WARN = LOAD sets it one cycle after
  every kick. Connect `rst_n` to the power-on reset, not to the reset that `wdt_rst` drives.

**CDC and utilities**
- `dig_sync2`: use it for single-bit levels or gray buses only.
- `dig_reset_sync`: use STAGES >= 2. STAGES = 1 is legal but gives no metastability protection.
- `dig_pulse_sync`:
  - Space the pulses by >= ~3 destination clocks + 1 source clock, and check `src_busy`.
  - Reset both domains together. Resetting only the source while its toggle flag is 1 gives a spurious `dst_pulse`;
    resetting only the destination can lose or add one pulse.
- `dig_async_fifo`:
  - Reset both sides together.
  - wfull / rempty (and the levels) are pessimistic toward the other domain: they release 2-3 cycles late.
  - AW >= 2.
- `dig_edge_detect`: set RESET_VAL to 1 for inputs that idle high. Otherwise you get a spurious rise after reset.
- `dig_clk_div`: div < 2 is treated as 2. An odd div gives a non-50 % duty. Prefer using `tick` as a clock enable
  over clocking logic with `clk_out`.
- `dig_lfsr` checker:
  - One channel bit error gives exactly 3 counted mismatches.
  - Lock comes after 32 correct bits, and drops after 4 errors without 32 correct bits in between.
  - A constant line never locks. After 63 consecutive zeros (a dead link) every further zero is an error.
  - `chk_err_cnt` counts only while locked.
- `dig_sar_ctrl`: the comparator and CDAC must settle and resolve within one clk period. For a clocked comparator,
  strobe it on the falling edge.

---

## 6. Hardened macros

Thirty-three cells were hardened with LibreLane 3.0.17 (SKY130A, `sky130_fd_sc_hd`, PDK `8afc8346a57f`): 13 in 0.1.0
and 20 more in 0.1.1 (the cores, FIFOs, CDC cells, utilities, `dig_regbank`, `dig_soc_irqctl` and `dig_ram_sp`). Each one ships
as `<cell>/<cell>.oas` (top cell = the module name), together with the `sky130_fd_sc_hd__*/sky130_fd_sc_hd__*.oas` standard-cell layouts it
references.

**Common settings**
- **Power**: macro PDN with met4 straps only (`FP_PDN_MULTILAYER false`, `RT_MAX_LAYER met4`), so a macro can sit
  under a met5 grid. Supplies `VPWR` / `VGND`.
- **SDC**: LibreLane's generic SDC: 0.25 ns clock uncertainty, 0.75 ns max transition, 0.2 pF max cap, and generic
  I/O delays. Re-time each macro with your own SDC before you integrate it. Three cells have their own SDC files,
  based on LibreLane's `base.sdc`:
  - `dig_async_fifo` (`flows/dig_async_fifo.sdc`) and `dig_pulse_sync` (`flows/dig_pulse_sync.sdc`) have two clocks
    (`wclk` / `rclk`, `src_clk` / `dst_clk`), both 20 ns, declared `set_clock_groups -asynchronous`, with the I/O
    delays of each port taken against its own domain. CTS builds one tree per clock.
  - `dig_ram_sp` uses `flows/dig_ram_sp_pnr.sdc` for place and route (max fanout 8 instead of 10, to leave room for
    the antenna diodes added after repair) and `flows/dig_ram_sp_signoff.sdc` (`base.sdc` unchanged, max fanout 10)
    for signoff.
- **Signoff**: the timing is from the LibreLane signoff STA over 9 corners (nom/min/max x tt_025C_1v80 / ss_100C_1v60 /
  ff_n40C_1v95).
- **Checks**:
  - In LibreLane, every macro has Magic DRC 0, KLayout DRC 0, routing DRC 0, antenna 0, and netgen LVS clean.
  - After the import into this library, Undine `run_checks` gives KLayout DRC 0 and Magic DRC 0 on every macro.
  - Undine LVS (KLayout, deep mode) matches each of the 30 macros that have a gate-level schematic against its
    layout. The schematic is the LibreLane netlist drawn with the PDK's standard-cell symbols. Fill, decap, tap
    and diode cells are not drawn, and Undine's standard-cell LVS leaves them out of the layout side too. This
    needs an Undine with the standard-cell macro LVS fixes (tie cells on ports, `or4b_2` / scan-flop implants,
    the `nand4b_*` symbols). With an older Undine, 16 of the 30 are refused or do not match.
  - The three large macros (`dig_ram_sp`, `dig_cpu_rv32i`, `dig_soc_top_1k`) have a symbol but no schematic, so
    Undine checks their DRC only.

**Symbols and schematics**
- Each `<cell>/<cell>.sym` has one pin per port bit, MSB first, plus the supplies `VPWR` and `VGND`. The pin sides follow
  the cell's intent file.
- Each `<cell>/<cell>.sch` connects the standard cells by net labels. `<cell>/<cell>.netlist.yaml` is the same netlist in
  Undine's form. Both are generated by `scripts/gen_dig_gatesch.py` in the sky130_ip repository, outside the package.
- The schematics are for LVS and for reading the structure, not for editing: if you change the RTL, re-harden the
  macro and regenerate the schematic.

**What is not in the package**
- **Abstracts and timing models**: LEF, Liberty and gate-level netlists are not included.
- **Flow configs, SDC files and run reports**: the LibreLane flow configs (`flows/<cell>.yaml`), the custom SDC files
  (`flows/*.sdc`) and the run reports are in the sky130_ip repository, outside the package. The design notes are in `notes/harden/<cell>.md`.

| Cell | Die (um) | Clock target | Utilisation | DRC / LVS | Setup WNS | Hold WNS | Timing status | Other signoff notes |
|---|---|---|---|---|---|---|---|---|
| `dig_apb_bridge` | 250 x 150 (pin-limited) | 20 ns | ~34 % (instances) | clean / clean | +6.43 ns (worst corner) | +0.043 ns | met, all 9 corners | slew / cap / fanout 0 |
| `dig_apb_gpio` | 200 x 200 | 20 ns | 57.6 % (std cells) | clean / clean | +3.37 ns (worst corner) | +0.119 ns | met, all 9 corners | slew / cap / fanout 0 |
| `dig_apb_i2c_master` | 120 x 120 | 20 ns | 69 % | clean / clean | +5.23 ns (max_ss) | +0.106 ns (min_ff) | met, all 9 corners | 1 fanout warning: clock-tree root (16 > 10) |
| `dig_apb_regbank` | 150 x 150 | 20 ns | 77 % of core | clean / clean | +3.09 ns (max_ss) | +0.29 ns (min_ff) | met, all 9 corners | slew / cap / fanout 0 |
| `dig_apb_spi_master` | 238.05 x 248.77 | 20 ns | 52 % | clean / clean | +4.87 ns (max_ss) | +0.015 ns (ff) | met, all 9 corners | 1 fanout warning: clock-tree root (16 > 8) |
| `dig_apb_timer` | 200 x 200 | 20 ns | 58.8 % | clean / clean | +4.23 ns (max_ss); tt +8.35 ns | +0.107 ns (min_ff) | met, all 9 corners | slew / cap / fanout 0 |
| `dig_apb_uart` | 177.7 x 188.5 | 20 ns | 60 % (std cells) | clean / clean | +5.37 ns (max_ss); tt +8.75, ff +9.85 ns | +0.107 ns (min_ff) | met, all 9 corners | slew / cap / fanout 0 |
| `dig_apb_wdt` | 138.33 x 149.05 | 20 ns | 40 % floorplan target (final not recorded) | clean / clean | +3.72 ns (worst corner) | +0.108 ns | met, all 9 corners | 1 fanout warning: clock-tree root (16 buffers) |
| `dig_async_fifo` | 130 x 130 | 20 ns on `wclk` and `rclk` (asynchronous groups) | 86.6 % (std cells) | clean / clean | +7.28 ns (max_ss) | +0.118 ns (min_ff) | met, all 9 corners | 1 fanout warning: clock-tree root `clkbuf_0_wclk` (16 > 10); custom two-clock SDC `flows/dig_async_fifo.sdc` |
| `dig_clk_div` | 80 x 80 | 20 ns | 77.7 % (std cells) | clean / clean | +7.71 ns (max_ss); tt +13.6, ff +14.5 ns | +0.112 ns (min_ff) | met, all 9 corners | slew / cap / fanout 0; `clk_out` timed as a data output |
| `dig_comms_fifo` | 90 x 90 | 20 ns | 88.6 % (std cells) | clean / clean | +8.72 ns (max_ss); tt +12.0, ff +13.3 ns | +0.116 ns (min_ff) | met, all 9 corners | 1 fanout warning: clock-tree root (16 > 10) |
| `dig_cpu_rv32i` | 513.9 x 524.6 | 20 ns | 51 % (std cells) | clean / clean | tt +7.22..+8.13 ns, ff +10.8 ns; **ss_100C_1v60 -2.4..-4.07 ns** | +0.063 ns (max_ff) | **tt / ff only**; ss needs ~24 ns | max slew 79-291 at ss (worst ~1.2 ns); 1 max cap (clock root); 10 fanout (clock-tree buffers) |
| `dig_crc` | 80 x 80 | 20 ns | 91.5 % (std cells) | clean / clean | +9.32 ns (max_ss) | +0.116 ns (min_ff) | met, all 9 corners | slew / cap / fanout 0; CRC-32 parameters |
| `dig_debounce` | 45 x 50 | 20 ns | 66 % (std cells) | clean / clean | +11.55 ns (max_ss) | +0.115 ns (min_ff) | met, all 9 corners | slew / cap / fanout 0 |
| `dig_edge_detect` | 40 x 40 | 20 ns | 60 % (std cells) | clean / clean | +14.05 ns (max_ss) | +0.425 ns (min_ff) | met, all 9 corners | slew / cap / fanout 0; WIDTH 1, SYNC 0 |
| `dig_gpio` | 115 x 115 (pin / wiring-limited, 323 pins) | 20 ns | 80 % (std cells) | clean / clean | +9.13 ns (max_ss); tt +11.4, ff +11.5 ns | +0.114 ns (min_ff) | met, all 9 corners | 1 fanout warning: clock-tree root (16 > 8); **no I/O port buffers** |
| `dig_i2c_master` | 100 x 100 | 20 ns | 78 % (std cells) | clean / clean | +6.60 ns (max_ss); tt +11.4, ff +13.1 ns | +0.117 ns (min_ff) | met, all 9 corners | slew / cap / fanout 0 |
| `dig_i2c_slave` | 100 x 100 | 20 ns | 82 % (instances) | clean / clean | +10.93 ns (ss) | +0.105 ns (ff) | met, all 9 corners | 1 fanout warning: clock-tree root (16 > 10) |
| `dig_lfsr` | 100 x 100 | 20 ns | 86 % (std cells) | clean / clean | +7.55 ns (max_ss); tt +9.96, ff +10.66 ns | +0.104 ns (min_ff) | met, all 9 corners | 1 fanout warning: clock-tree root (16 > 10) |
| `dig_pulse_sync` | 40 x 40 | 20 ns on `src_clk` and `dst_clk` (asynchronous groups) | 77 % (std cells) | clean / clean | +13.63 ns (max_ss); tt +14.6, ff +15.0 ns | +0.310 ns (min_ff) | met, all 9 corners | slew / cap / fanout 0; custom two-clock SDC `flows/dig_pulse_sync.sdc`; small CTS buffers (clkbuf_4 / clkbuf_2) |
| `dig_ram_sp` | 878.19 x 888.91 (256 x 32 flop RAM) | 20 ns | 74 % (std cells) | clean / clean | +4.27 ns (max_ss); tt +10.06..+10.26, ff +12.1..+12.3 ns | +0.065 ns (max_ff) | met, all 9 corners | slew / cap / fanout 0; separate PnR (max fanout 8) and signoff SDC |
| `dig_regbank` | 145 x 145 (pin-limited, 207 pins) | 20 ns | 79.7 % (std cells) | clean / clean | +3.57 ns (max_ss); tt +7.7, ff +9.3 ns | +0.292 ns (min_ff) | met, all 9 corners | slew / cap / fanout 0 (MAX_FANOUT_CONSTRAINT 8); RD_REG 0 |
| `dig_reset_sync` | 40 x 40 | 20 ns | 36 % (std cells) | clean / clean | +14.05 ns (max_ss) | +0.301 ns (min_ff) | met, all 9 corners | slew / cap / fanout 0 |
| `dig_sar_ctrl` | 90 x 90 | 10 ns | 41 % | clean / clean | +3.86 ns (worst corner) | +0.116 ns | met, all 9 corners | slew / cap / fanout 0 |
| `dig_soc_irqctl` | 55 x 55 (pin-limited; `pwdata` on N) | 20 ns | 85 % (std cells) | clean / clean | +7.46 ns (max_ss) | +0.122 ns (min_ff) | met, all 9 corners | slew / cap / fanout 0 |
| `dig_soc_top_1k` | 1071.86 x 1082.58 | **35 ns** (relaxed from 20 ns) | 62 % (std cells) | clean / clean | +4.42 ns (max_ss); tt +19.2..+20.6, ff +24.2 ns | +0.051 ns (min_ff) | met, all 9 corners at 35 ns | max slew 428 (tt) / 6214 (max_ss); max cap 30 / 49; max fanout 529 (mostly clock-tree leaves) |
| `dig_spi_master` | 144.03 x 154.75 | 20 ns | 67.7 % (std cells) | clean / clean | +3.75 ns (max_ss); tt +10.7, ff +11.0 ns | +0.106 ns (min_ff) | met, all 9 corners | 1 fanout warning: clock-tree root (16 > 10) |
| `dig_spi_slave` | 102.9 x 113.7 | 20 ns | 66.6 % | clean / clean | +9.99 ns (max_ss) | +0.106 ns (min_ff) | met, all 9 corners | 1 fanout warning: clock-tree root (16 > 10) |
| `dig_sync2` | 35 x 35 | 20 ns | 64 % (std cells) | clean / clean | +14.08 ns (max_ss) | +0.319 ns (min_ff) | met, all 9 corners | slew / cap / fanout 0 |
| `dig_sync_fifo` | 117.8 x 128.5 | 20 ns | 77.3 % (std cells) | clean / clean | +5.77 ns (max_ss); tt +10.8, ff +12.5 ns | +0.110 ns (min_ff) | met, all 9 corners | 1 fanout warning: clock-tree root (16 > 10) |
| `dig_timer` | 145 x 145 (pin-limited, 174 pins; `pwm_duty` on N) | 20 ns | 75.8 % (std cells) | clean / clean | +9.16 ns (max_ss); tt +12.40, ff +13.72 ns | +0.107 ns (min_ff) | met, all 9 corners | 1 fanout warning: clock-tree root (16 > 10) |
| `dig_uart` | 147.1 x 157.8 | 20 ns | 82 % (std cells) | clean / clean | +6.41 ns (max_ss); tt +11.3, ff +13.0 ns | +0.102 ns (min_ff) | met, all 9 corners | slew / cap / fanout 0 |
| `dig_wdt` | 83.69 x 94.41 (pin-limited on W) | 20 ns | 86 % (std cells) | clean / clean | +7.83 ns (max_ss); tt +13.0 ns | +0.125 ns (min_ff) | met, all 9 corners | slew / cap / fanout 0 |

Power at tt with LibreLane's default activity is 0.5-2.7 mW for the APB peripherals, 0.04-1.9 mW for the cores,
single-clock FIFOs, CDC cells, utilities, `dig_regbank` and `dig_soc_irqctl` (`dig_reset_sync` 0.038 mW to `dig_uart` 1.85 mW), 3.1 mW for
`dig_async_fifo` (both clocks running), 42 mW for `dig_ram_sp`, 17 mW for the CPU and 26 mW for the SoC.

---

## 7. Limitations

These limitations apply to the hardened macros. For the limitations of the RTL, see section 5.

- **`dig_cpu_rv32i` meets 20 ns only at tt and ff.**
  - At ss_100C_1v60, setup fails by 2.4-4.07 ns (1100-1250 endpoints). That corner closes at about 24 ns (~41 MHz).
  - LibreLane's default setup check covers only the tt corners (`TIMING_VIOLATION_CORNERS = *tt*`), so the run
    passed.
  - The ss corner also has max-slew violations: 291 / 134 / 79 at max / nom / min. The worst is ~1.2 ns, which is
    below the 1.5 ns Liberty limit.
  - For a slow / hot corner, clock it at >= 24 ns, or harden it again.
- **`dig_soc_top_1k` clock relaxed to 35 ns (28.6 MHz).**
  - A 20 ns run met tt but failed at ss by -6.2 ns (2478 endpoints), and 30 ns still failed by -0.58 ns. The
    critical path is instr reg -> regfile -> ALU -> address -> RAM decode / write enables (fanout 256+).
  - The tt corners of this layout would meet ~20 ns (about +4.9 ns of slack).
  - It has many max-slew / max-cap / max-fanout warnings:
    - Max slew: up to 1.94 ns at max_ss, with 110 pins above the 1.5 ns Liberty limit.
    - At nom_tt there are 428 max-slew warnings (worst 1.12 ns, below the Liberty limit).
    - Max cap: 30 (tt) / 49 (max_ss) pins above the 0.2 pF SDC limit, worst 0.31 pF.
    - These are mostly buf_2 fanout trees on the flop RAM's address, write-data and decode nets.
    - The STA includes these slews and still closes, but they were not fixed.
  - It is the 1 KiB variant (`RAM_WORDS = 256`). The default `dig_soc_top` (4 KiB) was not hardened.
- **`dig_ram_sp` is a flop RAM.**
  - The standalone `dig_ram_sp` macro (256 x 32) is clean at 20 ns, but it is 878.19 x 888.91 um (0.78 mm^2 of die),
    has 57 390 std cells (8224 flops, 23 474 repair buffers) and takes 42 mW at tt. Closing its slews needed a
    150 um max wire length, extra excluded cells and a CTS max cap of 0.15 pF (see `notes/harden/dig_ram_sp.md`).
  - In `dig_soc_top_1k` the flop RAM takes most of the area, and causes most of the ~26k hold / repair buffers and
    of the slew problems.
  - For a real chip, replace it with an SRAM macro (`sky130_sram_*` / OpenRAM, e.g.
    `sky130_sram_1kbyte_1rw1r_32x256_8`) or DFFRAM, then harden the SoC again. Use the `dig_ram_sp` layout only
    where its area and power are acceptable.
- **Two-clock cells (`dig_async_fifo`, `dig_pulse_sync`).**
  - Their SDC files (`flows/dig_async_fifo.sdc`, `flows/dig_pulse_sync.sdc`) are in the sky130_ip repository, not in
    the package. Both clocks are 20 ns and declared asynchronous, so no path between the domains is timed: the gray
    pointers / toggle flag into the 2-FF synchronizers and the FIFO's memory read `mem[rbin] -> rdata` are not
    checked by STA.
  - The integrator must re-do the multi-clock and CDC constraints at the top level: declare both clocks at the
    macro pins with their real periods, keep them in asynchronous clock groups (or false-path the crossings), and
    set the I/O delays of each port against its own domain. Check the crossings structurally (synchronizers, gray
    coding, the usage rules in section 5), not with STA.
  - `dig_sync2`, `dig_reset_sync` and `dig_debounce` were hardened with the generic single-clock SDC. Their `d` /
    `rst_n` / `din` inputs are asynchronous, so the default input delay on them is not meaningful.
- **`dig_clk_div` `clk_out`** is a flop output that is timed as data inside the macro. If the parent clocks logic
  with it, declare a generated clock on the macro's `clk_out` pin (`create_generated_clock -divide_by 2`, the
  fastest ratio). Using `tick` as a clock enable avoids this.
- **`dig_gpio` has no I/O port buffers.** With 323 ports, the port buffers made placement and routing fail, so
  `DESIGN_REPAIR_BUFFER_INPUT_PORTS` / `DESIGN_REPAIR_BUFFER_OUTPUT_PORTS` are off: the inputs drive the internal
  logic directly, and the outputs come straight from internal cells. It was timed with LibreLane's default port
  driving cell and load. In the parent, drive its inputs and load its outputs moderately, or add buffers there.
- **Pin placement.** Some layouts are pin-limited and have pins on more than two sides: `dig_gpio` on all four sides,
  `dig_regbank` with `cfg` on N and `stat` / `stat_rd` on S, `dig_timer` with `pwm_duty` on N, `dig_soc_irqctl`
  with `pwdata` on N. The pin sides are in each cell's intent and in `notes/harden/<cell>.md`.
- **Clock-tree root fanout warnings.**
  - The signoff reports one max-fanout violation, on `clkbuf_0_clk` (the CTS H-tree root, clkbuf_16 driving 16
    clock buffers), for `dig_apb_i2c_master`, `dig_apb_spi_master`, `dig_apb_wdt`, `dig_comms_fifo`, `dig_i2c_slave`,
    `dig_lfsr`, `dig_spi_master`, `dig_spi_slave`, `dig_sync_fifo` and `dig_timer` (limit 10), on `clkbuf_0_wclk` for
    `dig_async_fifo` (limit 10), and on `clkbuf_0_clk` for `dig_gpio` (limit 8). Its slew and cap are within limits,
    so these were accepted.
  - `dig_cpu_rv32i` has 10 such warnings on clock-tree buffers (fanout 11-16), plus one max-cap warning on its
    clock root (0.26-0.31 pF vs 0.2 pF).
  - `dig_soc_top_1k` has 529, mostly CTS leaf buffers.
- **Generic constraints**: the I/O delays and the SDC are LibreLane's defaults (or, for the two-clock cells and
  `dig_ram_sp`, small edits of them), not the ones of a real integration. For example, the asynchronous
  `scl_i` / `sda_i` of `dig_i2c_slave` go through internal synchronizers, so their input timing is not meaningful.
- **No LEF / Liberty in the package.** To place a macro in a LibreLane top level, regenerate the LEF and the Liberty
  from the flow configs in the source repository.
- **Fixed parameters**: each layout is for the cell's default parameters. For example, `dig_sar_ctrl` is N = 8 and
  SAMPLE_CYCLES = 2, `dig_crc` is CRC-32, `dig_ram_sp` is 256 x 32, `dig_sync_fifo` is 8 x 16, `dig_async_fifo` is
  WIDTH 8 / AW 4, `dig_comms_fifo` is 8 x 8, `dig_edge_detect` is WIDTH 1 with SYNC 0, `dig_sync2` is WIDTH 1,
  `dig_reset_sync` is STAGES 2, `dig_timer` is NPWM 4, `dig_gpio` is W 32 and `dig_soc_irqctl` is NIRQ 8. Other
  parameter values need their own hardening.
  - The `dig_regbank` layout is `RD_REG = 0` (combinational `rdata`), so it is not suitable behind `dig_spi_slave`,
    which needs `RD_REG = 1` (section 5). That combination needs its own hardening.

---

## 8. Verification summary

- **All 56 testbenches PASS** in Undine `run_rtl_sim` (Verilator), last full run on **2026-11-23**. This includes:
  - stress, corner and interop benches written independently of the designers' testbenches
  - `tb_dig_cpu_rv32i` (assembly + C self-test, 12959 cycles)
  - `tb_dig_cpu_rv32i_isa` (2101 checks with random wait states, 66691 cycles)
  - `tb_dig_soc_top` (full system, ~19.9k cycles)
- **Hardened macros**: all 33 layouts are LibreLane-signoff clean (routing DRC 0, Magic DRC 0, KLayout DRC 0, netgen
  LVS clean, antenna 0, 9-corner STA). Undine LVS matches the 30 macros that have a gate-level schematic
  (0.1.2). The 20 cells added in 0.1.1 meet 20 ns (50 MHz) setup and hold at all 9
  corners. After the import into this library, Undine `run_checks` gives KLayout DRC 0 and Magic DRC 0 on every
  macro. Timing exceptions are listed in sections 6 and 7.
- **Lint**: every RTL cell is clean in `lint_rtl` (Verilator -Wall) except `dig_soc_top`, which has the single
  `SYNCASYNCNET` false positive described above. Testbenches show only tb-style warnings (`ZERODLY` for variable
  delays, `BLKSEQ` / `PROCASSINIT`).
- **Bugs found and fixed** in an adversarial verification round with independent verifier testbenches:
  - **CPU**:
    - An interrupt pending at `csrci mstatus,8` was still taken with MPIE = 1.
    - Enabling MIE and `mret` took effect one instruction late.
    - The bus re-requested in the cycle right after a load/store.
    - Interrupts are now taken before the instruction, with mepc = that instruction.
  - **SPI master**: an RX FIFO overflow race lost a word, with no RX_OVF, when RXDATA was read in the completion clk.
  - **UART**: lowering BAUDDIV mid-frame stalled the line for 65536 clk. The prescalers now compare `>=`.
  - **I2C master**: added an SCL/SDA glitch filter and the quarter timer `cnt >= prescale`, and fixed DONE priority for a CMD in the done clk.
  - **I2C slave**: added an SDA hold delay (HOLD) for the 300 ns internal hold time.
  - **dig_regbank**: added `RD_REG` for its read latency behind `dig_spi_slave`.
  - **dig_lfsr checker**: predicts with the plain tap XOR, counts exactly 3 errors per bit error, and detects a dead link.

---

## 9. Integrating this library

Since 0.3.0 the intents of the macros that the sky130_soc tape-out-ready examples (Tiny Tapeout PLL and SAR tiles, a
Caravel MCU) put into tops carry integration constraints: items of kind `constraint` with
`rule: {type: integration, ports: [...]}` (ids `ci1`.., `source.by: agent:integration`), strength `must` or `should`,
each with its numbers and its source in `reason`. Undine keeps rule types it does not know "for people only": they
show in the intent and in reviews, and no flow checks them yet. `scripts/gen_integration.py` writes them; re-run it
after a generator rewrites an intent.

| Cell | Strength | Ports | Constraint |
|---|---|---|---|
| `dig_ram_sp` | must | clk, addr, wdata, we, be, cs, rdata | time it per corner: clk -> rdata 2.1 ns (ff) .. 5.7 ns (ss); input hold 1.17 / 1.78 / 3.27 ns (ff / tt / ss). A flop RAM: 878.19 x 888.91 um (0.78 mm2), 120,316 instances, 42 mW at a 20 ns clock |
| `dig_ram_sp` | should | clk, addr, wdata, rdata | the package macro's pins follow the intent (W, rdata on E); sky130_soc hardened its own copy with all pins on S through a pin-order file, so re-harden the same way if you need other sides; rename its GDS cells on import (names clash with other macros); 201 `diode_2` cells inside |
| `dig_reset_sync` | should | rst_n, rst_n_out | Verilator lint (Undine `lint_rtl`) reports SYNCASYNCNET on the `sr` chain (`dig_reset_sync.sv` line 14) in every top that contains it (sky130_soc `cf_mcu_core`, `user_project_wrapper`): a false positive for a reset synchroniser, waive it; splitting `sr` into separate registers in the package is an open item |
| `dig_clk_div` | should | clk, rst_n, en, div[15:0] | W-edge met3 pins at 4.08 um pitch (clk y 3.06, rst_n 7.14, en 11.22, div[0] 15.3 .. div[15] 76.5 um): route them at least 3.68 um apart; div < 2 acts as 2; div is taken once per output period; 4 `diode_2` cells inside |
| `dig_sar_ctrl` | must | cmp, clk, sample | it samples cmp on the rising clk: strobe the comparator with ~clk (`ana_comp_strongarm` CLK = ~clk); reset / idle hold sample = 0; dac sits at 0x00 until the first start (the first trial code 0x80 comes with sample = 1), so the bottom plates see code 0 before the first conversion |
| `dig_ram_sp`, `dig_clk_div` | should | clk / clk_out | the `diode_2` model bug below |

**The `diode_2` model bug.** The PDK's `sky130_fd_pr` model behind `sky130_fd_sc_hd__diode_2` (the antenna diode
LibreLane inserts) has area 4.347e11 and perimeter 2.64e6 where 0.4347 and 2.64 are meant (um at scale 1u). In a
post-layout SPICE netlist each one conducts ~0.86 mA at 0.27 V forward instead of leaking ~43 pA (0.5 V reverse,
125 C); in sky130_soc one on an analog net pulled the SAR comparator's VCM to 0.47 V. The hardened `dig_clk_div` has
4 of them and `dig_ram_sp` 201 (`dig_sar_ctrl`, `dig_reset_sync` and `dig_sync2` none). Patch the model, or leave the
diodes out, before simulating an extracted macro or a mixed-signal top at transistor level.

**With the analog package.** `sky130_ana_ip` 0.3.0 ships behavioural stand-ins of its slow blocks (`ana_cdac8_beh`,
`ana_comp_strongarm_beh`, the PLL and power blocks) and an example top `tb_ana_sar8_sys_beh`: a SAR loop with
`dig_sar_ctrl`-style timing runs ~10x faster with them. See section 4 of its README.

---

## 日本語サマリ

`sky130_dig_ip` は SKY130A (`sky130_fd_sc_hd`、PDK コミット 8afc8346a57f) 向けのデジタル IP 集で、SystemVerilog RTL で書かれています。

- **内容**: RV32I CPU、APB3 ブリッジ、SPI / I2C / UART、GPIO、タイマ / PWM、WDT、FIFO、CDC、CRC / PRBS、SAR ADC コントローラ、アナログトリム用レジスタバンク、サンプル SoC (`dig_soc_top`)。
- **導入**: `undine pkg add <project> sky130_dig_ip` (標準のパッケージインデックスから) または `undine lib add <project> sky130_dig_ip https://github.com/kadomoto-lab/sky130_ip.git --rev sky130_dig_ip-v0.3.0 --subdir libs/sky130_dig_ip` で追加し、自分の RTL からモジュールをインスタンスします。
- **0.3.0 の変更**: 統合用の制約を追加しました。`dig_ram_sp`、`dig_reset_sync`、`dig_clk_div`、`dig_sar_ctrl` の intent に rule type `integration` の制約 (コーナーごとのタイミング、ピン配置、lint の誤検出、コンパレータのストローブ、`diode_2` モデルの不具合) を sky130_soc の数値と出典つきで入れています (9 章)。RTL とマクロは 0.2.0 と同じです。
- **0.2.0 の変更**: セルごとのフォルダ (`<cell>/<cell>.sv`、`.sym`、`.oas` など) に移しました。Undine のプロジェクト形式 4 (セルフォルダ) に対応した Undine が必要です。古い Undine では 0.1.x を使ってください。シンボルは `sky130_dig_ip/<cell>/<cell>.sym` で配置します。セルの中身は 0.1.3 と同じです。
- **規約**: クロックは `clk`、リセットは非同期 Low アクティブの `rst_n`、バスは APB3 (待ちなし、32 ビットアクセスのみ)。
- **検証状況**: 56 本のテストベンチがすべて PASS (2026-11-23)。Lint は `dig_soc_top` の SYNCASYNCNET 1 件 (誤検出) を除いてクリーンです。
- **ハード化**: 33 セルを LibreLane 3.0.17 で配置配線しました (`.oas` 同梱、`[exports]` はこの 33 セル)。0.1.1 で、コア、FIFO、CDC セル、ユーティリティ、`dig_regbank`、`dig_soc_irqctl`、`dig_ram_sp` の 20 セルを追加しました。いずれも DRC / LVS はクリーンで、取り込み後の Undine `run_checks` でも KLayout DRC 0 / Magic DRC 0 です。ハード化していないのは `dig_soc_top` (RAM 4 KiB) だけで、`internal` 扱いですが、モジュール名でインスタンスすればそのまま使えます (1 KiB 版の `dig_soc_top_1k` はハード化済み)。
- **シンボルと回路図 (0.1.2)**: ハード化した 33 マクロすべてにシンボル (`.sym`) を付けました。標準セル 3000 個以下の 30 マクロには、LibreLane のネットリストから作ったゲートレベル回路図 (`.sch`) も付けています。この 30 個は Undine の LVS でレイアウトと一致します。この LVS には、標準セルマクロの LVS を修正した Undine が必要です。大きい 3 マクロ (`dig_ram_sp`、`dig_cpu_rv32i`、`dig_soc_top_1k`) はシンボルだけです。
- **タイミング**:
  - 0.1.1 で追加した 20 セルは、9 コーナすべてで 20 ns (50 MHz) を満たします。
  - `dig_cpu_rv32i` が 20 ns を満たすのは tt / ff だけです。ss 100C では約 24 ns が必要です。
  - `dig_soc_top_1k` (RAM 1 KiB) はクロックを 35 ns に緩めています。
  - 数セルで、CTS ルートバッファのファンアウト警告を許容しています。
  - 2 クロックのセル (`dig_async_fifo`、`dig_pulse_sync`) は、両クロックを非同期グループにした専用 SDC (`flows/` 内、パッケージ外) で STA しています。マルチクロック / CDC の制約は、統合する側でトップレベルに合わせて作り直してください。
  - `dig_gpio` は 323 ピンのため入出力ポートバッファを入れていません。
- **未実施**: `dig_soc_top` (4 KiB) の面積は、Yosys による配置配線前の見積もりです。LEF / Liberty はパッケージに含みません。
- **注意点**:
  - `dig_ram_sp` はフリップフロップによる RAM です。256 x 32 のレイアウト (0.88 x 0.89 mm、42 mW) はクリーンですが、実チップでは SRAM マクロか DFFRAM に置き換えてください。
  - レイアウトはデフォルトパラメータ用です。`dig_regbank` のレイアウトは `RD_REG = 0` なので、`dig_spi_slave` の後ろには使えません。
  - `dig_spi_slave` の後ろに `dig_regbank` を置くときは `RD_REG = 1` が必須です (先読みのため N+3 回読み出します)。
  - I2C の Fast-mode は 50 MHz で約 360 kHz が上限です。
  - CPU に乗除算はなく、UART にパリティはありません。
