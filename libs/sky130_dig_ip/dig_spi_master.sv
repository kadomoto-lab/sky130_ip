`timescale 1ns/1ps
// dig_spi_master: SPI master core, modes 0-3, MSB/LSB first, 8/16/32-bit
// transfers, programmable SCLK divider, manual chip selects.
//
//   SCLK frequency = f_clk / (2 * (div + 1)); div = 0 gives f_clk / 2.
//   len: 0 = 8 bit, 1 = 16 bit, 2/3 = 32 bit. tx_data/rx_data are right
//   aligned (an 8-bit transfer uses bits [7:0]).
//   start (one clk pulse, ignored while busy) latches tx_data and the
//   configuration; done pulses one clk when rx_data is valid (it holds the
//   value until the next transfer completes).
//   Timing: after start, the first SCLK edge comes div+1 clks later (CS setup)
//   and done comes div+1 clks after the last edge (CS hold). cs_n follows
//   cs_en directly (cs_n[i] = ~cs_en[i]); software frames the transfers.
//   MISO is sampled on the clk edge that makes the sampling SCLK edge.
module dig_spi_master (
    input  logic        clk,
    input  logic        rst_n,
    // configuration (latched at start)
    input  logic        cpol,
    input  logic        cpha,
    input  logic        lsb_first,
    input  logic [1:0]  len,
    input  logic [15:0] div,
    // transfer interface
    input  logic        start,
    input  logic [31:0] tx_data,
    output logic [31:0] rx_data,
    output logic        busy,
    output logic        done,
    // chip selects
    input  logic [3:0]  cs_en,
    output logic [3:0]  cs_n,
    // SPI pins
    output logic        sclk,
    output logic        mosi,
    input  logic        miso
);
    logic [31:0] tx_sr, rx_sr;
    logic [15:0] cnt, div_q;
    logic [6:0]  edge_cnt;     // 0 .. 2*nbits
    logic [6:0]  last_edge;    // 2*nbits
    logic [5:0]  nbits;
    logic        cpha_q, cpol_q, lsb_q;
    logic [1:0]  len_q;

    function automatic logic [31:0] rev32(input logic [31:0] x);
        for (int i = 0; i < 32; i++) rev32[i] = x[31-i];
    endfunction

    function automatic logic [5:0] len2bits(input logic [1:0] l);
        case (l)
            2'd0:    len2bits = 6'd8;
            2'd1:    len2bits = 6'd16;
            default: len2bits = 6'd32;
        endcase
    endfunction

    assign nbits     = len2bits(len_q);
    assign last_edge = {nbits, 1'b0};
    assign mosi      = tx_sr[31];
    assign cs_n      = ~cs_en;

    // result: first received bit ends up at rx_sr[nbits-1]
    logic [31:0] rx_msb, rx_lsb, rx_mask;
    always_comb begin
        rx_mask = (len_q == 2'd0) ? 32'h0000_00ff :
                  (len_q == 2'd1) ? 32'h0000_ffff : 32'hffff_ffff;
        rx_msb  = rx_sr & rx_mask;
        rx_lsb  = rev32(rx_sr) >> (6'd32 - nbits);
    end

    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            tx_sr    <= '0;
            rx_sr    <= '0;
            rx_data  <= '0;
            cnt      <= '0;
            div_q    <= '0;
            edge_cnt <= '0;
            busy     <= 1'b0;
            done     <= 1'b0;
            sclk     <= 1'b0;
            cpha_q   <= 1'b0;
            cpol_q   <= 1'b0;
            lsb_q    <= 1'b0;
            len_q    <= 2'd0;
        end else begin
            done <= 1'b0;
            if (!busy) begin
                sclk <= cpol;            // idle level follows CPOL
                if (start) begin
                    busy     <= 1'b1;
                    cpha_q   <= cpha;
                    cpol_q   <= cpol;
                    lsb_q    <= lsb_first;
                    len_q    <= len;
                    div_q    <= div;
                    cnt      <= '0;
                    edge_cnt <= '0;
                    rx_sr    <= '0;
                    if (lsb_first)
                        tx_sr <= rev32(tx_data);
                    else
                        tx_sr <= tx_data << (6'd32 - len2bits(len));
                end
            end else if (cnt != div_q) begin
                cnt <= cnt + 1'b1;
            end else begin
                cnt <= '0;
                if (edge_cnt == last_edge) begin
                    busy    <= 1'b0;
                    done    <= 1'b1;
                    sclk    <= cpol_q;
                    rx_data <= lsb_q ? rx_lsb : rx_msb;
                end else begin
                    sclk     <= ~sclk;
                    edge_cnt <= edge_cnt + 1'b1;
                    // even edge_cnt = leading edge, odd = trailing edge
                    if (edge_cnt[0] == cpha_q)
                        rx_sr <= {rx_sr[30:0], miso};          // sample
                    else if (edge_cnt != 7'd0)
                        tx_sr <= {tx_sr[30:0], 1'b0};          // shift out
                end
            end
        end
    end
endmodule
