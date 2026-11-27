`timescale 1ns/1ps
// dig_uart: 8N1 UART core with 16x oversampling and TX / RX FIFOs
// (dig_comms_fifo, DEPTH entries each).
//
//   baud = f_clk / (16 * (baud_div + 1)); baud_div >= 1 recommended.
//   e.g. 50 MHz: baud_div = 26 -> 115741 Bd (+0.5 %), 325 -> 9585 Bd.
// TX: while tx_en = 1 and the TX FIFO is not empty, frames are sent back to
//   back (start bit, 8 data bits LSB first, 1 stop bit). txd idles high.
// RX: rxd is synchronized (2 FF). A falling edge starts a frame; the start
//   bit is re-checked at its middle (8 ticks; a glitch returns to idle), data
//   and stop bits are sampled at their middle (every 16 ticks). A valid frame
//   is pushed into the RX FIFO (overrun sets when it is full; the byte is
//   lost). A 0 stop bit sets frame_err and the byte is discarded; the
//   receiver then waits for rxd high (break) before looking for a new start.
// FIFO interface: tx_push writes tx_wdata (ignored when tx_full); rx_rdata
//   shows the oldest byte while rx_empty = 0, rx_pop removes it.
// frame_err / overrun are sticky; clear them with frame_err_clr / overrun_clr.
module dig_uart #(
    parameter int DEPTH = 8
) (
    input  logic        clk,
    input  logic        rst_n,
    input  logic [15:0] baud_div,
    input  logic        tx_en,
    input  logic        rx_en,
    // TX FIFO
    input  logic [7:0]  tx_wdata,
    input  logic        tx_push,
    output logic        tx_full,
    output logic        tx_empty,
    output logic        tx_idle,      // TX FIFO empty and no frame in progress
    // RX FIFO
    output logic [7:0]  rx_rdata,
    input  logic        rx_pop,
    output logic        rx_empty,
    output logic        rx_full,
    // errors (sticky)
    output logic        frame_err,
    output logic        overrun,
    input  logic        frame_err_clr,
    input  logic        overrun_clr,
    // serial pins
    output logic        txd,
    input  logic        rxd
);
    localparam int CW = $clog2(DEPTH) + 1;

    // ---------------- FIFOs ----------------
    logic [7:0]    tx_head, rx_byte;
    logic          tx_pop, rx_push;
    logic [CW-1:0] unused_txc, unused_rxc;

    dig_comms_fifo #(.WIDTH(8), .DEPTH(DEPTH)) u_txf (
        .clk, .rst_n, .clr(1'b0), .push(tx_push), .wdata(tx_wdata), .pop(tx_pop),
        .rdata(tx_head), .full(tx_full), .empty(tx_empty), .count(unused_txc));

    dig_comms_fifo #(.WIDTH(8), .DEPTH(DEPTH)) u_rxf (
        .clk, .rst_n, .clr(1'b0), .push(rx_push), .wdata(rx_byte), .pop(rx_pop),
        .rdata(rx_rdata), .full(rx_full), .empty(rx_empty), .count(unused_rxc));

    // ---------------- transmitter ----------------
    logic [15:0] tx_pcnt;
    logic [3:0]  tx_scnt, tx_bits;
    logic [9:0]  tx_sr;
    logic        tx_busy;

    assign tx_pop  = !tx_busy && tx_en && !tx_empty;
    assign tx_idle = !tx_busy && tx_empty;
    assign txd     = tx_busy ? tx_sr[0] : 1'b1;

    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            tx_pcnt <= '0;
            tx_scnt <= '0;
            tx_bits <= '0;
            tx_sr   <= '1;
            tx_busy <= 1'b0;
        end else if (!tx_busy) begin
            if (tx_pop) begin
                tx_sr   <= {1'b1, tx_head, 1'b0};
                tx_bits <= 4'd9;
                tx_pcnt <= '0;
                tx_scnt <= '0;
                tx_busy <= 1'b1;
            end
        end else if (tx_pcnt < baud_div) begin   // '<' (not '!='): BAUDDIV lowered mid-frame ends the tick at once
            tx_pcnt <= tx_pcnt + 1'b1;
        end else begin
            tx_pcnt <= '0;
            tx_scnt <= tx_scnt + 1'b1;
            if (tx_scnt == 4'd15) begin
                tx_sr <= {1'b1, tx_sr[9:1]};
                if (tx_bits == 4'd0) tx_busy <= 1'b0;
                else                 tx_bits <= tx_bits - 1'b1;
            end
        end
    end

    // ---------------- receiver ----------------
    typedef enum logic [2:0] {R_WAITHIGH, R_IDLE, R_START, R_DATA, R_STOP} rstate_t;
    rstate_t     rstate;
    logic [1:0]  rxd_q;
    logic        rxd_s, rtick;
    logic [15:0] rx_pcnt;
    logic [3:0]  rx_scnt;
    logic [2:0]  rx_bitn;
    logic [7:0]  rx_sr;

    assign rxd_s   = rxd_q[1];
    assign rtick   = (rx_pcnt >= baud_div);   // '>=': no 2^16 wrap if baud_div is lowered mid-frame
    assign rx_byte = rx_sr;

    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            rxd_q     <= 2'b11;
            rstate    <= R_WAITHIGH;
            rx_pcnt   <= '0;
            rx_scnt   <= '0;
            rx_bitn   <= '0;
            rx_sr     <= '0;
            rx_push   <= 1'b0;
            frame_err <= 1'b0;
            overrun   <= 1'b0;
        end else begin
            rxd_q   <= {rxd_q[0], rxd};
            rx_push <= 1'b0;
            if (frame_err_clr) frame_err <= 1'b0;
            if (overrun_clr)   overrun   <= 1'b0;
            rx_pcnt <= rtick ? 16'd0 : rx_pcnt + 1'b1;
            if (!rx_en) begin
                rstate <= R_WAITHIGH;
            end else begin
                case (rstate)
                    R_WAITHIGH: if (rxd_s) rstate <= R_IDLE;
                    R_IDLE: if (!rxd_s) begin
                        rstate  <= R_START;
                        rx_pcnt <= '0;
                        rx_scnt <= '0;
                    end
                    R_START: if (rtick) begin
                        rx_scnt <= rx_scnt + 1'b1;
                        if (rx_scnt == 4'd7) begin
                            rx_scnt <= '0;
                            rx_bitn <= '0;
                            rstate  <= rxd_s ? R_IDLE : R_DATA;
                        end
                    end
                    R_DATA: if (rtick) begin
                        rx_scnt <= rx_scnt + 1'b1;
                        if (rx_scnt == 4'd15) begin
                            rx_sr   <= {rxd_s, rx_sr[7:1]};
                            rx_bitn <= rx_bitn + 1'b1;
                            if (rx_bitn == 3'd7) rstate <= R_STOP;
                        end
                    end
                    R_STOP: if (rtick) begin
                        rx_scnt <= rx_scnt + 1'b1;
                        if (rx_scnt == 4'd15) begin
                            if (rxd_s) begin
                                rstate <= R_IDLE;
                                if (rx_full && !rx_pop) overrun <= 1'b1;
                                else                    rx_push <= 1'b1;
                            end else begin
                                frame_err <= 1'b1;
                                rstate    <= R_WAITHIGH;
                            end
                        end
                    end
                    default: rstate <= R_WAITHIGH;
                endcase
            end
        end
    end
endmodule
