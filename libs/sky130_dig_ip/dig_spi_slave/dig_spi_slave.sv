`timescale 1ns/1ps
// dig_spi_slave: SPI mode 0 (CPOL 0, CPHA 0) slave that gives an SPI master
// access to a register bank through a simple register bus.
//
// The SPI pins are oversampled in the clk domain through 2-FF synchronizers,
// so SCLK must be at most f_clk / 4 (high and low time >= 2 clk each).
// MSB first. MOSI is sampled on rising SCLK. MISO is updated 2-3 clk after
// each rising SCLK (not on the falling edge: the synchronizer latency would
// not fit in half an SCLK period at clk/4), so it is valid at the master's
// next rising edge and holds >= 2 clk after the previous one.
//
// Protocol (one transaction per CS low period):
//   byte 0 (command): {RW, A[6:0]}  RW = 0 write, RW = 1 read
//   write: each following MOSI byte is written to A, A+1, A+2, ...
//   read : each following byte returns on MISO the register at A, A+1, ...
//          (MOSI ignored). MISO is 0 during the command byte.
//   The address auto-increments and wraps 0x7F -> 0x00. Raising CS ends the
//   transaction; a partial byte is discarded.
//
// Register bus (clk domain):
//   reg_we pulses one clk with reg_addr / reg_wdata valid.
//   reg_re pulses one clk with reg_addr valid; reg_rdata is captured on the
//   NEXT clk edge (one cycle read latency allowed, so a registered bank works).
//   Reads are prefetched (see below): a read of N data bytes from A issues
//   N+3 register reads ({A[6:1],0}, {A[6:1],1}, A+1 .. A+N+1), the extra ones
//   discarded: the bank must not have read side effects.
//   miso_oe = 1 while cs_n is low (use it to tri-state MISO on a shared bus).
module dig_spi_slave (
    input  logic       clk,
    input  logic       rst_n,
    // SPI pins (asynchronous to clk)
    input  logic       sclk,
    input  logic       mosi,
    input  logic       cs_n,
    output logic       miso,
    output logic       miso_oe,
    // register bus
    output logic [6:0] reg_addr,
    output logic [7:0] reg_wdata,
    output logic       reg_we,
    output logic       reg_re,
    input  logic [7:0] reg_rdata
);
    logic [2:0] sclk_q;
    logic [1:0] mosi_q, csn_q;
    logic       rise, active, mosi_s;

    assign rise   = sclk_q[1] & ~sclk_q[2];
    assign active = ~csn_q[1];
    assign mosi_s = mosi_q[1];

    logic [2:0] bitcnt;
    logic [6:0] rx_sr;
    logic [7:0] tx_sr, rx_byte;
    logic [7:0] buf0, buf1;         // prefetched read data
    logic [6:0] ptr;                // next address to prefetch
    logic       first, rw;
    logic       rd_pend, rd_tag, re_tag, re2_pend;
    logic [6:0] re2_addr;

    assign rx_byte = {rx_sr, mosi_s};
    assign miso    = tx_sr[7];
    assign miso_oe = ~cs_n;

    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            sclk_q <= '0;
            mosi_q <= '0;
            csn_q  <= 2'b11;
        end else begin
            sclk_q <= {sclk_q[1:0], sclk};
            mosi_q <= {mosi_q[0], mosi};
            csn_q  <= {csn_q[0], cs_n};
        end
    end

    // Read timing: MISO bit 7 of a data byte must be valid before the next
    // rising SCLK, i.e. within one SCLK period of the rising edge that ends
    // the previous byte. Data is therefore prefetched: during the command
    // byte (after its 7th bit) both candidate registers {A[6:1],0} and
    // {A[6:1],1} are read and the 8th bit selects one; during each data byte
    // the register for the following byte is read.
    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            bitcnt    <= '0;
            rx_sr     <= '0;
            tx_sr     <= '0;
            buf0      <= '0;
            buf1      <= '0;
            ptr       <= '0;
            first     <= 1'b1;
            rw        <= 1'b0;
            rd_pend   <= 1'b0;
            rd_tag    <= 1'b0;
            re_tag    <= 1'b0;
            re2_pend  <= 1'b0;
            re2_addr  <= '0;
            reg_addr  <= '0;
            reg_wdata <= '0;
            reg_we    <= 1'b0;
            reg_re    <= 1'b0;
        end else begin
            reg_we   <= 1'b0;
            reg_re   <= 1'b0;
            re2_pend <= 1'b0;
            rd_pend  <= reg_re;
            rd_tag   <= re_tag;
            if (rd_pend) begin
                if (rd_tag) buf1 <= reg_rdata;
                else        buf0 <= reg_rdata;
            end
            if (re2_pend) begin                  // second candidate read
                reg_addr <= re2_addr;
                reg_re   <= 1'b1;
                re_tag   <= 1'b1;
            end
            if (!active) begin
                bitcnt <= '0;
                first  <= 1'b1;
                rw     <= 1'b0;
                tx_sr  <= '0;
            end else if (rise) begin
                rx_sr  <= rx_byte[6:0];
                bitcnt <= bitcnt + 1'b1;
                tx_sr  <= {tx_sr[6:0], 1'b0};   // next MISO bit (overridden by a load below)
                if (first && bitcnt == 3'd6 && rx_byte[6]) begin
                    // read command, 7 bits in: fetch both candidates
                    reg_addr <= {rx_byte[5:0], 1'b0};
                    reg_re   <= 1'b1;
                    re_tag   <= 1'b0;
                    re2_pend <= 1'b1;
                    re2_addr <= {rx_byte[5:0], 1'b1};
                end
                if (bitcnt == 3'd7) begin
                    if (first) begin
                        first <= 1'b0;
                        rw    <= rx_byte[7];
                        if (rx_byte[7]) begin
                            tx_sr    <= mosi_s ? buf1 : buf0;
                            reg_addr <= rx_byte[6:0] + 7'd1;
                            reg_re   <= 1'b1;
                            re_tag   <= 1'b0;
                            ptr      <= rx_byte[6:0] + 7'd2;
                        end else begin
                            ptr      <= rx_byte[6:0];
                        end
                    end else if (rw) begin
                        tx_sr    <= buf0;
                        reg_addr <= ptr;
                        reg_re   <= 1'b1;
                        re_tag   <= 1'b0;
                        ptr      <= ptr + 1'b1;
                    end else begin
                        reg_addr  <= ptr;
                        reg_wdata <= rx_byte;
                        reg_we    <= 1'b1;
                        ptr       <= ptr + 1'b1;
                    end
                end
            end
        end
    end
endmodule
