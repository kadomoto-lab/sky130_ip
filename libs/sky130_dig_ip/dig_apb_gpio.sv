`timescale 1ns/1ps
// dig_apb_gpio: 32-bit GPIO with APB3 slave.
// Register map (offsets, 32-bit registers, zero wait states, pslverr = 0):
//   0x00 OUT      R/W  output data
//   0x04 OE       R/W  output enable (1 = drive pad)
//   0x08 IN       RO   synchronized pad input
//   0x0C RISE_IE  R/W  rising-edge interrupt enable
//   0x10 FALL_IE  R/W  falling-edge interrupt enable
//   0x14 IRQ      R/W1C pending edge interrupts (write 1 to clear)
//   0x18 OUT_SET  WO   OUT |=  wdata (reads 0)
//   0x1C OUT_CLR  WO   OUT &= ~wdata (reads 0)
//   0x20 OUT_TGL  WO   OUT ^=  wdata (reads 0)
// irq = |(IRQ). Unmapped offsets read 0.
module dig_apb_gpio (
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
  input  logic [31:0] gpio_in,
  output logic [31:0] gpio_out,
  output logic [31:0] gpio_oe
);
  logic [31:0] r_out, r_oe, r_rie, r_fie, clr, din, pend;
  logic        wr;
  logic [9:0]  wa;
  logic        unused;
  assign unused = ^{paddr[1:0]};
  assign wa = paddr[11:2];
  assign wr = psel & penable & pwrite;

  always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
      r_out <= '0; r_oe <= '0; r_rie <= '0; r_fie <= '0;
    end else if (wr) begin
      case (wa)
        10'h0: r_out <= pwdata;
        10'h1: r_oe  <= pwdata;
        10'h3: r_rie <= pwdata;
        10'h4: r_fie <= pwdata;
        10'h6: r_out <= r_out | pwdata;
        10'h7: r_out <= r_out & ~pwdata;
        10'h8: r_out <= r_out ^ pwdata;
        default: ;
      endcase
    end
  end
  assign clr = (wr && wa == 10'h5) ? pwdata : 32'h0;

  dig_gpio #(.W(32)) u_gpio (.clk(clk), .rst_n(rst_n), .gpio_in(gpio_in), .gpio_out(gpio_out), .gpio_oe(gpio_oe),
    .dout(r_out), .doe(r_oe), .rise_ie(r_rie), .fall_ie(r_fie), .irq_clr(clr), .din(din), .irq_pend(pend), .irq(irq));

  always_comb begin
    case (wa)
      10'h0:   prdata = r_out;
      10'h1:   prdata = r_oe;
      10'h2:   prdata = din;
      10'h3:   prdata = r_rie;
      10'h4:   prdata = r_fie;
      10'h5:   prdata = pend;
      default: prdata = 32'h0;
    endcase
  end
  assign pready  = 1'b1;
  assign pslverr = 1'b0;
endmodule
