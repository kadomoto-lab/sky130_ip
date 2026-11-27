`timescale 1ns/1ps
// dig_edge_detect: per-bit rising / falling / any edge detector.
// With SYNC = 1 the input is first synchronized by two flops (asynchronous
// inputs); with SYNC = 0 din must already be synchronous to clk.
// Outputs are one-cycle pulses, registered (one cycle after the edge is seen
// at the detector input; SYNC adds two cycles).
// RESET_VAL is the assumed input level during reset (history and synchronizer
// flops reset to it): set the bits of inputs that idle high (active-low
// buttons / lines) to 1, otherwise such an input gives a rise pulse after reset.
module dig_edge_detect #(
  parameter int WIDTH = 1,
  parameter bit SYNC  = 1'b0,
  parameter logic [WIDTH-1:0] RESET_VAL = '0
) (
  input  logic             clk,
  input  logic             rst_n,
  input  logic [WIDTH-1:0] din,
  output logic [WIDTH-1:0] rise,
  output logic [WIDTH-1:0] fall,
  output logic [WIDTH-1:0] any
);
  logic [WIDTH-1:0] s, prev;

  generate
    if (SYNC) begin : g_sync
      dig_sync2 #(.WIDTH(WIDTH), .RESET_VAL(RESET_VAL)) u_sync (.clk(clk), .rst_n(rst_n), .d(din), .q(s));
    end else begin : g_nosync
      assign s = din;
    end
  endgenerate

  always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
      prev <= RESET_VAL;
      rise <= '0;
      fall <= '0;
      any  <= '0;
    end else begin
      prev <= s;
      rise <= s & ~prev;
      fall <= ~s & prev;
      any  <= s ^ prev;
    end
  end
endmodule
