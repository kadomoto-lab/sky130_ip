`timescale 1ns/1ps
// dig_apb_spi_master: APB3 wrapper around dig_spi_master with 4-entry TX and
// RX FIFOs (dig_comms_fifo). A transfer starts whenever the TX FIFO holds a
// word and the core is idle; each completed transfer pushes the received word
// into the RX FIFO (dropped and RX_OVF set when it is full and RXDATA is not
// read in the same clk; a same-clk RXDATA read frees the slot and the word is stored).
//
// Register map (byte offsets, 32-bit registers, pready = 1, pslverr = 0):
//   0x00 CTRL    RW [0] CPOL [1] CPHA [2] LSB_FIRST [5:4] LEN (0:8 1:16 2,3:32 bit)
//                W  [8] TX_FLUSH [9] RX_FLUSH (self clearing, read 0)
//   0x04 DIV     RW [15:0] SCLK = f_clk / (2*(DIV+1))           reset 0x0004
//   0x08 TXDATA  W  [31:0] push into TX FIFO (ignored when full)  read 0
//   0x0C RXDATA  R  [31:0] pop from RX FIFO (0 when empty)
//   0x10 STATUS  R  [0] BUSY (transfer running or TX FIFO not empty) [1] TX_FULL
//                   [2] TX_EMPTY [3] RX_FULL [4] RX_NOT_EMPTY
//                RW1C [5] DONE (a transfer completed) [6] RX_OVF
//                R  [10:8] TX_COUNT [14:12] RX_COUNT
//   0x14 CS      RW [3:0] chip select enables (1 = cs_n[i] low)
//   0x18 IRQ_EN  RW [0] DONE [1] RX_NOT_EMPTY [2] TX_EMPTY
//   irq = |(IRQ_EN & {TX_EMPTY, RX_NOT_EMPTY, DONE})  (level)
module dig_apb_spi_master (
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
    output logic        sclk,
    output logic        mosi,
    input  logic        miso,
    output logic [3:0]  cs_n
);
    localparam logic [9:0] A_CTRL = 10'h0, A_DIV = 10'h1, A_TXDATA = 10'h2,
                           A_RXDATA = 10'h3, A_STATUS = 10'h4, A_CS = 10'h5,
                           A_IRQEN = 10'h6;

    logic        cpol, cpha, lsb_first;
    logic [1:0]  len;
    logic [15:0] div;
    logic [3:0]  cs_en;
    logic [2:0]  irq_en;
    logic        done_flag, rx_ovf;

    logic        core_busy, core_done, start, start_q;
    logic [31:0] core_rx;
    logic        unused_paddr;
    assign unused_paddr = ^paddr[1:0];

    logic        wr, rd;
    logic [9:0]  widx;
    assign wr   = psel && penable && pwrite;
    assign rd   = psel && penable && !pwrite;
    assign widx = paddr[11:2];
    assign pready  = 1'b1;
    assign pslverr = 1'b0;

    // FIFOs
    logic        tx_push, tx_pop, tx_full, tx_empty, tx_flush;
    logic        rx_push, rx_pop, rx_full, rx_empty, rx_flush;
    logic [31:0] tx_head, rx_head;
    logic [2:0]  tx_count, rx_count;

    assign tx_push  = wr && widx == A_TXDATA;
    assign rx_pop   = rd && widx == A_RXDATA;
    assign tx_flush = wr && widx == A_CTRL && pwdata[8];
    assign rx_flush = wr && widx == A_CTRL && pwdata[9];

    dig_comms_fifo #(.WIDTH(32), .DEPTH(4)) u_txf (
        .clk, .rst_n, .clr(tx_flush), .push(tx_push), .wdata(pwdata),
        .pop(tx_pop), .rdata(tx_head), .full(tx_full), .empty(tx_empty), .count(tx_count));

    dig_comms_fifo #(.WIDTH(32), .DEPTH(4)) u_rxf (
        .clk, .rst_n, .clr(rx_flush), .push(rx_push), .wdata(core_rx),
        .pop(rx_pop), .rdata(rx_head), .full(rx_full), .empty(rx_empty), .count(rx_count));

    // core
    assign start   = !core_busy && !start_q && !tx_empty;
    assign tx_pop  = start;
    assign rx_push = core_done;

    dig_spi_master u_core (
        .clk, .rst_n, .cpol, .cpha, .lsb_first, .len, .div,
        .start, .tx_data(tx_head), .rx_data(core_rx), .busy(core_busy), .done(core_done),
        .cs_en, .cs_n, .sclk, .mosi, .miso);

    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            cpol      <= 1'b0;
            cpha      <= 1'b0;
            lsb_first <= 1'b0;
            len       <= 2'd0;
            div       <= 16'd4;
            cs_en     <= 4'd0;
            irq_en    <= 3'd0;
            done_flag <= 1'b0;
            rx_ovf    <= 1'b0;
            start_q   <= 1'b0;
        end else begin
            start_q <= start;
            if (wr) begin
                case (widx)
                    A_CTRL:  begin
                        cpol <= pwdata[0]; cpha <= pwdata[1];
                        lsb_first <= pwdata[2]; len <= pwdata[5:4];
                    end
                    A_DIV:   div    <= pwdata[15:0];
                    A_CS:    cs_en  <= pwdata[3:0];
                    A_IRQEN: irq_en <= pwdata[2:0];
                    default: ;
                endcase
            end
            // sticky flags: set wins over clear
            if (wr && widx == A_STATUS && pwdata[5]) done_flag <= 1'b0;
            if (wr && widx == A_STATUS && pwdata[6]) rx_ovf    <= 1'b0;
            if (core_done) done_flag <= 1'b1;
            if (core_done && rx_full && !rx_pop) rx_ovf <= 1'b1;
        end
    end

    logic [31:0] status;
    assign status = {17'd0, rx_count, 1'b0, tx_count, 1'b0, rx_ovf, done_flag,
                     !rx_empty, rx_full, tx_empty, tx_full, (core_busy || start_q || !tx_empty)};

    always_comb begin
        case (widx)
            A_CTRL:   prdata = {26'd0, len, 1'b0, lsb_first, cpha, cpol};
            A_DIV:    prdata = {16'd0, div};
            A_RXDATA: prdata = rx_empty ? 32'd0 : rx_head;
            A_STATUS: prdata = status;
            A_CS:     prdata = {28'd0, cs_en};
            A_IRQEN:  prdata = {29'd0, irq_en};
            default:  prdata = 32'd0;
        endcase
    end

    assign irq = |(irq_en & {tx_empty, !rx_empty, done_flag});
endmodule
