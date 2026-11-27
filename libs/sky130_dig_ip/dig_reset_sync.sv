`timescale 1ns/1ps
// dig_reset_sync: reset synchronizer, asynchronous assertion, synchronous
// de-assertion. rst_n_out goes low immediately when rst_n goes low and goes
// high STAGES rising edges of clk after rst_n is released.
// Use STAGES >= 2 (2 flops minimum for metastability); STAGES = 1 is accepted
// (one flop, release after one edge) but gives no metastability protection.
module dig_reset_sync #(
  parameter int STAGES = 2
) (
  input  logic clk,
  input  logic rst_n,      // asynchronous reset in (active low)
  output logic rst_n_out   // reset out, synchronous release (active low)
);
  logic [STAGES-1:0] sr;
  generate
    if (STAGES >= 2) begin : g_chain
      always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) sr <= '0;
        else        sr <= {sr[STAGES-2:0], 1'b1};
      end
    end else begin : g_one
      always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) sr <= '0;
        else        sr <= 1'b1;
      end
    end
  endgenerate
  assign rst_n_out = sr[STAGES-1];
endmodule
