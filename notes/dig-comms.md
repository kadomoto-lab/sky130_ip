# dig-comms: communication peripherals (sky130_dig_ip)

Author: agent `dig-comms`. All files in `libs/sky130_dig_ip/`. SystemVerilog subset per CONVENTIONS.md
(one module per file, `timescale 1ns/1ps` like the other dig cells, single clock `clk`, async active-low `rst_n`).
Every cell has `<cell>.intent.yaml` (ports + notes with the register map / protocol, copied from the RTL header).

## Cells

Area and cell count: yosys `synth -flatten; dfflibmap; abc; stat` against `sky130_fd_sc_hd__tt_025C_1v80.lib`
(the CONVENTIONS command, only the files the top needs). APB wrappers include their core and FIFOs.
Lint: Undine `lint_rtl` (Verilator -Wall), all clean (0 messages). Test: Undine `run_rtl_sim`.

| Cell | Purpose | Key ports | Registers / interface | Area um^2 | Cells | Flops | Test |
|---|---|---|---|---|---|---|---|
| `dig_comms_fifo` | helper: sync FIFO, first-word-fall-through (WIDTH, DEPTH power of 2) | push/wdata, pop/rdata, full, empty, count, clr | - | 2932 (8x8) | 201 | 74 | `tb_dig_comms_fifo` PASS |
| `dig_spi_master` | SPI master core, modes 0-3, MSB/LSB, 8/16/32 bit, 4 manual CS | cpol, cpha, lsb_first, len[1:0], div[15:0], start, tx_data[31:0], rx_data[31:0], busy, done, cs_en[3:0], cs_n[3:0], sclk, mosi, miso | SCLK = clk/(2(div+1)) | 6724 | 724 | 143 | `tb_dig_spi_master` PASS (50 transfers, all modes/orders/lengths) |
| `dig_apb_spi_master` | APB3 SPI master, 4-deep 32-bit TX/RX FIFOs | APB3, irq, sclk, mosi, miso, cs_n[3:0] | CTRL, DIV, TXDATA, RXDATA, STATUS, CS, IRQ_EN | 18231 | 1331 | 444 | `tb_dig_apb_spi_master` PASS |
| `dig_spi_slave` | SPI mode-0 slave -> register bus, oversampled (SCLK <= clk/4) | sclk, mosi, cs_n, miso, miso_oe, reg_addr[6:0], reg_wdata[7:0], reg_we, reg_re, reg_rdata[7:0] | protocol below | 3508 | 330 | 78 | `tb_dig_spi_slave` PASS (clk/4, and slower odd periods) |
| `dig_i2c_master` | I2C master core, byte commands, stretching, arbitration lost, input glitch filter (param FILT=4) | prescale[15:0], cmd_valid, cmd_start/stop/write/read/nack, tx_data, rx_data, rx_nack, busy, done, arb_lost, scl_i, scl_o_en, sda_i, sda_o_en | f_SCL ~ clk/(4(prescale+1)) | 3098 | 296 | 65 | `tb_dig_i2c`, `tb_dig_i2c_fm_spike` PASS |
| `dig_apb_i2c_master` | APB3 I2C master (param FILT=4) | APB3, irq, scl_i, scl_o_en, sda_i, sda_o_en | PRESCALE, CTRL, CMD, TXDATA, RXDATA, STATUS | 4442 | 418 | 93 | `tb_dig_apb_i2c_master`, `tb_dig_i2c_apb_interop`, `tb_dig_apb_i2c_cmd_race` PASS |
| `dig_i2c_slave` | I2C slave (7-bit dev_addr port), glitch filter, SDA hold delay, register pointer -> register bus | dev_addr[6:0], scl_i, scl_o_en (=0), sda_i, sda_o_en, reg bus (as SPI slave), addressed | protocol below; params FILT=4, HOLD=8 | 3184 | 270 | 73 | `tb_dig_i2c`, `tb_dig_i2c_apb_interop`, `tb_dig_i2c_regbank` PASS |
| `dig_uart` | 8N1 UART core, 16x oversampling, 8-deep TX/RX FIFOs, framing / overrun flags | baud_div[15:0], tx_en, rx_en, tx_wdata, tx_push, tx_full, tx_empty, tx_idle, rx_rdata, rx_pop, rx_empty, rx_full, frame_err, overrun, *_clr, txd, rxd | baud = clk/(16(baud_div+1)) | 9530 | 770 | 223 | `tb_dig_uart` PASS (44 bytes) |
| `dig_apb_uart` | APB3 UART | APB3, irq, txd, rxd | DATA, STATUS, CTRL, BAUDDIV, IRQ_EN | 10465 | 857 | 244 | `tb_dig_apb_uart` PASS |

APB3 port set of every wrapper: `clk, rst_n, psel, penable, pwrite, paddr[11:0], pwdata[31:0], prdata[31:0], pready, pslverr, irq`
(pready = 1, pslverr = 0, no wait states; prdata is combinational from paddr; unmapped offsets read 0, writes ignored;
paddr[11:2] fully decoded).

## Register maps (byte offsets)

### dig_apb_spi_master (+ `sclk, mosi, miso, cs_n[3:0]`)
| Off | Name | Bits |
|---|---|---|
| 0x00 | CTRL | RW [0] CPOL [1] CPHA [2] LSB_FIRST [5:4] LEN (0:8, 1:16, 2/3:32 bit); W [8] TX_FLUSH [9] RX_FLUSH (self-clearing) |
| 0x04 | DIV | RW [15:0], SCLK = f_clk/(2(DIV+1)), reset 4 |
| 0x08 | TXDATA | W push TX FIFO (right-aligned data); a transfer starts whenever the TX FIFO is not empty and the core idles |
| 0x0C | RXDATA | R pop RX FIFO (0 when empty) |
| 0x10 | STATUS | R [0] BUSY [1] TX_FULL [2] TX_EMPTY [3] RX_FULL [4] RX_NOT_EMPTY, W1C [5] DONE [6] RX_OVF, R [10:8] TX_COUNT [14:12] RX_COUNT |
| 0x14 | CS | RW [3:0] chip-select enables (1 -> cs_n[i] = 0); software frames transfers |
| 0x18 | IRQ_EN | RW [0] DONE [1] RX_NOT_EMPTY [2] TX_EMPTY; irq = OR of enabled sources (level) |

### dig_apb_i2c_master (+ `scl_i, scl_o_en, sda_i, sda_o_en`)
| Off | Name | Bits |
|---|---|---|
| 0x00 | PRESCALE | RW [15:0] quarter period - 1, reset 124 (~99 kHz @ 50 MHz); Fast-mode needs (PRESCALE+1)/f_clk >= 0.65 us (tLOW = 2 quarters >= 1.3 us): 32 -> ~360 kHz @ 50 MHz (400 kHz is not reachable in spec). May be written any time (a lower value ends the current quarter at once) |
| 0x04 | CTRL | RW [0] EN [1] IRQ_EN |
| 0x08 | CMD | W [0] STA [1] STO [2] WR [3] RD [4] NACK; runs if EN and not BUSY, clears DONE (also when accepted in the clk the previous command finishes; ARB_LOST stays sticky) |
| 0x0C | TXDATA | RW [7:0] |
| 0x10 | RXDATA | R [7:0] |
| 0x14 | STATUS | R [0] BUSY [1] RX_NACK; W1C [2] ARB_LOST [3] DONE; irq = IRQ_EN & (DONE or ARB_LOST) |

### dig_apb_uart (+ `txd, rxd`)
| Off | Name | Bits |
|---|---|---|
| 0x00 | DATA | W push TX FIFO; R pop RX FIFO (0 when empty) |
| 0x04 | STATUS | R [0] RX_NOT_EMPTY [1] RX_FULL [2] TX_EMPTY [3] TX_FULL [4] TX_IDLE; W1C [5] FRAME_ERR [6] RX_OVERRUN |
| 0x08 | CTRL | RW [0] TX_EN [1] RX_EN, reset 0x3 |
| 0x0C | BAUDDIV | RW [15:0], baud = f_clk/(16(BAUDDIV+1)), reset 26 (115.7 kBd @ 50 MHz); writable any time: the prescalers compare `>=`, so lowering it mid-frame only distorts the current bit (no 65536-clk stall); write while TX_IDLE / line idle for clean frames |
| 0x10 | IRQ_EN | RW [0] RX_NOT_EMPTY [1] TX_EMPTY [2] ERROR (FRAME_ERR or RX_OVERRUN); irq level |

## Protocols

**Register bus (both slaves):** `reg_we` pulses 1 clk with `reg_addr[6:0]`/`reg_wdata[7:0]`; `reg_re` pulses 1 clk with
`reg_addr`, `reg_rdata` is captured on the next clk edge (a registered bank works). The bank must not have read side
effects (the SPI slave prefetches).

**SPI slave (mode 0, MSB first, one transaction per CS low):** byte 0 = `{RW, A[6:0]}` (RW=1 read). Write: following MOSI
bytes go to A, A+1, ... Read: following bytes return reg[A], reg[A+1], ... on MISO (MISO = 0 during the command byte).
Address wraps 7F -> 00; a partial byte at CS rise is discarded. Inputs are 2-FF synchronized, so SCLK <= f_clk/4.
Because the synchronizer latency (2-3 clk) does not fit in half an SCLK period at clk/4, MISO is updated 2-3 clk after
each *rising* SCLK (valid at the next rising edge, which is when a mode-0 master samples), and read data is prefetched:
after the 7th command bit both candidates {A[6:1],0} / {A[6:1],1} are read and bit 8 selects one; during each data byte
the register for the next byte is read. An N-byte read issues N+3 register reads ({A[6:1],0}, {A[6:1],1}, A+1 .. A+N+1; the last one, fetched at the end of
the last byte because the slave cannot know CS will rise, and the unused candidate are discarded), so the bank must not
have read side effects. `miso_oe = ~cs_n` for a shared MISO.

**I2C slave:** write `S {dev,0} A PTR A D0 A D1 A ... P` (D0 -> reg[PTR], auto-increment; PTR only = set pointer);
read `S {dev,1} A D0 A ... Dn N P` from the current pointer (normally after `S {dev,0} A PTR A Sr`). Wrong address: no
ACK, ignored until the next START. PTR bit 7 ignored; pointer kept between transactions. 2-FF sync + glitch filter (a
change must be stable FILT=4 clk). SDA hold: SDA changes (2..3 + FILT + 1 + HOLD) clk after SCL falls; choose
(3+FILT+HOLD)/f_clk >= 300 ns (UM10204 Table 10 note 3 internal hold) and < tVD;DAT; defaults FILT=4, HOLD=8 give
300 ns at 50 MHz. No clock stretching (scl_o_en = 0); needs SCL high >= FILT+6 clk and SCL low >= FILT+HOLD+6 clk
(f_clk >= ~50 x f_SCL). One register read per transmitted byte (issued at the ACK of the previous byte).
`addressed` = 1 from the address ACK until STOP / START; in a read it drops when the master NACKs a byte.

**I2C master:** a command (when not busy) runs [START or repeated START] -> [WRITE byte + read ACK into rx_nack |
READ byte + send ACK/NACK] -> [STOP]. Each bit is 4 quarters (prescale+1 clk each); START 6 and STOP 5 quarters for
setup/hold. After releasing SCL it waits for SCL to read high (clock stretching). Arbitration loss (a released SDA reads
0 while SCL high during a data bit or START) releases both lines and ends the command with arb_lost. SCL/SDA inputs:
2-FF sync + glitch filter (stable FILT=4 clk = 80 ns at 50 MHz, >= the 50 ns tSP of Fast-mode); SCL low = 2 quarters,
high = 2 quarters + input latency (2..3 + FILT clk).

## Verification summary

- `tb_dig_spi_master`: behavioural slave model, 4 modes x MSB/LSB x 8/16/32 bit x dividers, checks both data
  directions, SCLK edge count, half period, idle level, CS mapping, start ignored while busy.
- `tb_dig_apb_spi_master`: reset values, RW regs, CS pins, FIFO full / overflow (RX_OVF), W1C, three irq sources,
  16-bit LSB-first and 32-bit transfers, TX flush (inverted MISO loopback).
- `tb_dig_spi_slave`: SCLK half periods 20 ns (= clk/4 at 100 MHz), 27.3 ns and 61.7 ns (sliding phase); bursts,
  wrap-around, random transactions, aborted partial byte; registered-read bank model.
- `tb_dig_i2c`: master + slave on a wired-AND bus: writes / reads with repeated START, pointer-only write, pointer kept,
  wrap, wrong address NACK (write and read, no register access), clock stretching (700 ns holds), SCL spikes (20 ns)
  during transfers, SDA spikes on the idle bus, prescale 9 and 24, SCL high/low >= 2 quarters, arbitration loss + recovery.
- `tb_dig_apb_i2c_master`: register map, EN gating, writes / reads through CMD with a dig_i2c_slave, NACK status, DONE irq, W1C, BUSY.
- `tb_dig_i2c_apb_interop` (verifier): APB master + two slaves (FILT 4 / 6), independent bus decoder transcript and
  UM10204 timing monitor at PRESCALE 124 / 32 incl. internal SDA hold >= 300 ns (measured 300 ns).
- `tb_dig_apb_i2c_cmd_race` (verifier): CMD accepted in the clk the previous command finishes -> DONE clear.
- `tb_dig_i2c_fm_spike` (verifier): 40 ns SDA spikes at the master's sample point (read 0xFF, write 0xFF without false
  arbitration loss).
- Fixes after verification (vrf-i2c-fix): master SCL/SDA glitch filter, quarter timer `cnt >= prescale`, APB DONE
  priority for a CMD in the done clk, slave SDA hold delay (HOLD), PRESCALE docs (no "30 -> 400 kHz").
- `tb_dig_uart`: loopback at baud_div 3 and 10 with an independent tb decoder of TX timing, FIFO full + overrun, framing
  error (byte discarded), break, +/-3 % baud, start glitch rejection, rx_en / tx_en gating.
- `tb_dig_apb_uart`: register map, loopback via DATA, RX_NOT_EMPTY / TX_EMPTY / ERROR irqs, W1C, CTRL enables.

Warnings: `run_rtl_sim` reports `ZERODLY` (Verilator: variable `#(delay)` in tb_dig_spi_slave / tb_dig_uart); tb-only
and harmless (the runtime delay is used, the timing checks pass). Cores and wrappers: 0 lint messages.

## Notes / unfinished

- `dig_comms_fifo` is my shared helper (used by dig_apb_spi_master and dig_uart); it is not the dig-soc FIFO.
  A push while full is accepted when a pop happens in the same clk (count stays DEPTH). Before this fix a word received
  by dig_apb_spi_master in the same clk as an RXDATA read of a full RX FIFO was lost without RX_OVF
  (found by tb_dig_apb_spi_master_ovf); now a received word is always either stored or dropped with RX_OVF set.
  No dig-soc cell is instantiated (each block has its own inline 2-FF synchronizers).
- The yosys check maps a few `sky130_fd_sc_hd__lpflow_isobufsrc` cells (abc without a dont_use list); LibreLane would
  exclude them, so areas are estimates (+/- a few %).
- I2C Fast-mode: the SCL duty is symmetric (low = 2 quarters), so 400 kHz cannot meet tLOW >= 1.3 us; at 50 MHz the
  fastest compliant setting is PRESCALE 32 (measured 359.7 kHz, tLOW 1320 ns, tHIGH 1460 ns).
- I2C master has no bus-busy detection of other masters before START (only arbitration loss during transfers) and no
  timeout for an SCL held low forever.
- UART: no parity / 2 stop bits / RTS-CTS; framing-error bytes are discarded, not stored with an error bit.
- The SPI slave supports mode 0 only; SPI master/slave interoperability was not simulated together (each against tb models).
