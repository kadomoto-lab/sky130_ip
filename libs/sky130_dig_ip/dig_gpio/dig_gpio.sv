`timescale 1ns/1ps
// dig_gpio: GPIO core (pad side + input synchronizer + edge interrupts).
// gpio_out / gpio_oe are driven from dout / doe (pass-through, kept in the
// core so the pad interface is the same with or without the bus wrapper).
// gpio_in is asynchronous: it is synchronized by two flops; din is the
// synchronized value. A rising (falling) edge of din on a bit with rise_ie
// (fall_ie) set latches irq_pend for that bit; irq_clr (one-cycle, per bit)
// clears it (a new edge in the same cycle wins). irq = |irq_pend.
// Latency gpio_in -> din: 2 cycles; -> irq_pend: 3 cycles.
module dig_gpio #(
  parameter int W = 32
) (
  input  logic         clk,
  input  logic         rst_n,
  // pads
  input  logic [W-1:0] gpio_in,
  output logic [W-1:0] gpio_out,
  output logic [W-1:0] gpio_oe,
  // control
  input  logic [W-1:0] dout,
  input  logic [W-1:0] doe,
  input  logic [W-1:0] rise_ie,
  input  logic [W-1:0] fall_ie,
  input  logic [W-1:0] irq_clr,
  output logic [W-1:0] din,
  output logic [W-1:0] irq_pend,
  output logic         irq
);
  logic [W-1:0] prev;

  dig_sync2 #(.WIDTH(W)) u_sync (.clk(clk), .rst_n(rst_n), .d(gpio_in), .q(din));

  always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
      prev     <= '0;
      irq_pend <= '0;
    end else begin
      prev     <= din;
      irq_pend <= (irq_pend & ~irq_clr) | (din & ~prev & rise_ie) | (~din & prev & fall_ie);
    end
  end

  assign gpio_out = dout;
  assign gpio_oe  = doe;
  assign irq      = |irq_pend;
endmodule
