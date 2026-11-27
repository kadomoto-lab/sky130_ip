`timescale 1ns/1ps
// dig_soc_irqctl: tiny interrupt status / mask block with an APB3 slave, used
// by dig_soc_top to combine the peripheral interrupts into the single CPU
// external interrupt (dig_cpu_rv32i irq, mcause 0x8000000B).
//
// Register map (byte offsets, 32-bit registers, zero wait states, pslverr = 0):
//   0x00 STATUS  RO  [NIRQ-1:0] raw (level) interrupt inputs irq_in
//   0x04 ENABLE  R/W [NIRQ-1:0] mask, reset all ones (irq = OR of all inputs)
//   0x08 PENDING RO  [NIRQ-1:0] STATUS & ENABLE
//   0x0C SWI     R/W [0] software interrupt (sets irq while 1)
//   unmapped offsets read 0, writes ignored.
// irq = |(STATUS & ENABLE) | SWI (combinational from irq_in, level).
// Interrupt inputs are levels from the peripherals in the clk domain; clear
// the source in the peripheral (its W1C status register), not here.
module dig_soc_irqctl #(
  parameter int NIRQ = 8                 // 1 .. 32
) (
  input  logic            clk,
  input  logic            rst_n,
  input  logic            psel,
  input  logic            penable,
  input  logic            pwrite,
  input  logic [11:0]     paddr,
  input  logic [31:0]     pwdata,
  output logic [31:0]     prdata,
  output logic            pready,
  output logic            pslverr,
  input  logic [NIRQ-1:0] irq_in,
  output logic            irq
);
  logic [NIRQ-1:0] en, pend;
  logic            swi, wr;
  logic [9:0]      wa;
  logic            unused;
  assign unused = ^{paddr[1:0], pwdata};

  assign wa   = paddr[11:2];
  assign wr   = psel & penable & pwrite;
  assign pend = irq_in & en;

  always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
      en  <= '1;
      swi <= 1'b0;
    end else if (wr) begin
      if (wa == 10'h1) en  <= pwdata[NIRQ-1:0];
      if (wa == 10'h3) swi <= pwdata[0];
    end
  end

  always_comb begin
    prdata = 32'h0;
    case (wa)
      10'h0:   prdata = 32'(irq_in);
      10'h1:   prdata = 32'(en);
      10'h2:   prdata = 32'(pend);
      10'h3:   prdata = {31'h0, swi};
      default: prdata = 32'h0;
    endcase
  end

  assign irq     = (|pend) | swi;
  assign pready  = 1'b1;
  assign pslverr = 1'b0;
endmodule
