`timescale 1ns/1ps
// dig_apb_i2c_master: APB3 wrapper around dig_i2c_master.
//
// Register map (byte offsets, 32-bit registers, pready = 1, pslverr = 0):
//   0x00 PRESCALE RW [15:0] quarter SCL period - 1 (f_SCL ~ f_clk/(4*(PRESCALE+1)))
//                   reset 124 (~99 kHz at 50 MHz); Fast-mode needs
//                   (PRESCALE+1)/f_clk >= 0.65 us (tLOW = 2 quarters >= 1.3 us),
//                   e.g. 32 -> ~360 kHz at 50 MHz (400 kHz is not reachable in spec)
//   0x04 CTRL     RW [0] EN (commands accepted) [1] IRQ_EN
//   0x08 CMD      W  [0] STA [1] STO [2] WR [3] RD [4] NACK (ACK value sent after RD)
//                    starts the command when EN = 1 and BUSY = 0 (else ignored);
//                    also clears DONE. Reads 0.
//   0x0C TXDATA   RW [7:0] byte sent by a WR command
//   0x10 RXDATA   R  [7:0] byte received by the last RD command
//   0x14 STATUS   R  [0] BUSY [1] RX_NACK (ACK bit read after the last WR: 1 = NACK)
//                 RW1C [2] ARB_LOST [3] DONE (command finished)
//   irq = IRQ_EN & (DONE | ARB_LOST)  (level)
// A CMD accepted in the clk in which the previous command finishes leaves DONE
// clear (it belongs to the new command); ARB_LOST of the finished command is
// still set (sticky, W1C only). Parameter FILT: input glitch filter of the
// core (clk), FILT / f_clk >= 50 ns for Fast-mode.
module dig_apb_i2c_master #(
    parameter int FILT = 4
) (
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
    input  logic        scl_i,
    output logic        scl_o_en,
    input  logic        sda_i,
    output logic        sda_o_en
);
    localparam logic [9:0] A_PRESCALE = 10'h0, A_CTRL = 10'h1, A_CMD = 10'h2,
                           A_TXDATA = 10'h3, A_RXDATA = 10'h4, A_STATUS = 10'h5;

    logic [15:0] prescale;
    logic        en, irq_en, done_flag, al_flag;
    logic [7:0]  txdata, rx_data;
    logic        busy, done, arb_lost, rx_nack, cmd_valid;
    logic        wr;
    logic [9:0]  widx;
    logic        unused_bits;

    assign wr        = psel && penable && pwrite;
    assign widx      = paddr[11:2];
    assign pready    = 1'b1;
    assign pslverr   = 1'b0;
    assign cmd_valid = wr && widx == A_CMD && en && !busy;
    assign unused_bits = ^{paddr[1:0], pwdata[31:16]};

    dig_i2c_master #(.FILT(FILT)) u_core (
        .clk, .rst_n, .prescale, .cmd_valid,
        .cmd_start(pwdata[0]), .cmd_stop(pwdata[1]), .cmd_write(pwdata[2]),
        .cmd_read(pwdata[3]), .cmd_nack(pwdata[4]), .tx_data(txdata),
        .rx_data, .rx_nack, .busy, .done, .arb_lost,
        .scl_i, .scl_o_en, .sda_i, .sda_o_en);

    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            prescale  <= 16'd124;
            en        <= 1'b0;
            irq_en    <= 1'b0;
            txdata    <= 8'd0;
            done_flag <= 1'b0;
            al_flag   <= 1'b0;
        end else begin
            if (wr) begin
                case (widx)
                    A_PRESCALE: prescale <= pwdata[15:0];
                    A_CTRL:     begin en <= pwdata[0]; irq_en <= pwdata[1]; end
                    A_TXDATA:   txdata <= pwdata[7:0];
                    A_STATUS:   begin
                        if (pwdata[2]) al_flag   <= 1'b0;
                        if (pwdata[3]) done_flag <= 1'b0;
                    end
                    default: ;
                endcase
            end
            // a command accepted in the done clk of the previous one wins
            if (done)      done_flag <= 1'b1;
            if (cmd_valid) done_flag <= 1'b0;
            if (done && arb_lost) al_flag <= 1'b1;
        end
    end

    always_comb begin
        case (widx)
            A_PRESCALE: prdata = {16'd0, prescale};
            A_CTRL:     prdata = {30'd0, irq_en, en};
            A_TXDATA:   prdata = {24'd0, txdata};
            A_RXDATA:   prdata = {24'd0, rx_data};
            A_STATUS:   prdata = {28'd0, done_flag, al_flag, rx_nack, busy};
            default:    prdata = 32'd0;
        endcase
    end

    assign irq = irq_en && (done_flag || al_flag);
endmodule
