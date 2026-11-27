`timescale 1ns/1ps
// dig_apb_uart: APB3 wrapper around dig_uart (8N1, 16x oversampling,
// 8-entry TX and RX FIFOs).
//
// Register map (byte offsets, 32-bit registers, pready = 1, pslverr = 0):
//   0x00 DATA    W  [7:0] push into TX FIFO (ignored when full)
//                R  [7:0] pop from RX FIFO (0 and no pop when empty)
//   0x04 STATUS  R  [0] RX_NOT_EMPTY [1] RX_FULL [2] TX_EMPTY [3] TX_FULL
//                   [4] TX_IDLE (FIFO empty and shifter idle)
//                RW1C [5] FRAME_ERR [6] RX_OVERRUN
//   0x08 CTRL    RW [0] TX_EN [1] RX_EN                         reset 0x3
//   0x0C BAUDDIV RW [15:0] baud = f_clk / (16 * (BAUDDIV + 1))  reset 26
//                   (115.2 kBd at 50 MHz, +0.5 %)
//   0x10 IRQ_EN  RW [0] RX_NOT_EMPTY [1] TX_EMPTY [2] ERROR (FRAME_ERR | RX_OVERRUN)
//   irq = |(IRQ_EN & {ERROR, TX_EMPTY, RX_NOT_EMPTY})  (level)
module dig_apb_uart (
    input  logic        clk,
    input  logic        rst_n,
    input  logic        psel,
    input  logic        penable,
    input  logic        pwrite,
    input  logic [11:0] paddr,
    input  logic [31:0] pwdata,
    output logic [31:0] prdata,
    output logic        pready,
    output logic        pslverr,
    output logic        irq,
    output logic        txd,
    input  logic        rxd
);
    localparam logic [9:0] A_DATA = 10'h0, A_STATUS = 10'h1, A_CTRL = 10'h2,
                           A_BAUDDIV = 10'h3, A_IRQEN = 10'h4;

    logic        wr, rd;
    logic [9:0]  widx;
    logic        tx_en, rx_en;
    logic [15:0] baud_div;
    logic [2:0]  irq_en;
    logic        tx_full, tx_empty, tx_idle, rx_empty, rx_full, frame_err, overrun;
    logic [7:0]  rx_rdata;
    logic        unused_paddr;

    assign wr      = psel && penable && pwrite;
    assign rd      = psel && penable && !pwrite;
    assign widx    = paddr[11:2];
    assign pready  = 1'b1;
    assign pslverr = 1'b0;
    assign unused_paddr = ^{paddr[1:0], pwdata[31:16]};

    dig_uart #(.DEPTH(8)) u_core (
        .clk, .rst_n, .baud_div, .tx_en, .rx_en,
        .tx_wdata(pwdata[7:0]), .tx_push(wr && widx == A_DATA), .tx_full, .tx_empty, .tx_idle,
        .rx_rdata, .rx_pop(rd && widx == A_DATA), .rx_empty, .rx_full,
        .frame_err, .overrun,
        .frame_err_clr(wr && widx == A_STATUS && pwdata[5]),
        .overrun_clr(wr && widx == A_STATUS && pwdata[6]),
        .txd, .rxd);

    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            tx_en    <= 1'b1;
            rx_en    <= 1'b1;
            baud_div <= 16'd26;
            irq_en   <= 3'd0;
        end else if (wr) begin
            case (widx)
                A_CTRL:    begin tx_en <= pwdata[0]; rx_en <= pwdata[1]; end
                A_BAUDDIV: baud_div <= pwdata[15:0];
                A_IRQEN:   irq_en <= pwdata[2:0];
                default: ;
            endcase
        end
    end

    always_comb begin
        case (widx)
            A_DATA:    prdata = rx_empty ? 32'd0 : {24'd0, rx_rdata};
            A_STATUS:  prdata = {25'd0, overrun, frame_err, tx_idle, tx_full, tx_empty,
                                 rx_full, !rx_empty};
            A_CTRL:    prdata = {30'd0, rx_en, tx_en};
            A_BAUDDIV: prdata = {16'd0, baud_div};
            A_IRQEN:   prdata = {29'd0, irq_en};
            default:   prdata = 32'd0;
        endcase
    end

    assign irq = |(irq_en & {(frame_err || overrun), tx_empty, !rx_empty});
endmodule
