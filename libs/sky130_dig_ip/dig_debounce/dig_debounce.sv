`timescale 1ns/1ps
// dig_debounce: switch / button debouncer.
// din (asynchronous) is synchronized with two flops, then dout follows it only
// after the synchronized input has been stable for COUNT consecutive samples.
// Samples are taken on clock cycles with tick = 1 (tie tick to 1 to sample
// every clk; drive it from dig_clk_div.tick for millisecond debounce times).
// rise / fall are one-cycle pulses when dout changes.
module dig_debounce #(
  parameter int COUNT     = 16,   // stable samples needed (>= 1)
  parameter bit RESET_VAL = 1'b0
) (
  input  logic clk,
  input  logic rst_n,
  input  logic tick,
  input  logic din,
  output logic dout,
  output logic rise,
  output logic fall
);
  localparam int CW = (COUNT < 2) ? 1 : $clog2(COUNT + 1);
  logic [1:0]    sync;
  logic [CW-1:0] cnt;

  always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
      sync <= {2{RESET_VAL}};
      cnt  <= '0;
      dout <= RESET_VAL;
      rise <= 1'b0;
      fall <= 1'b0;
    end else begin
      sync <= {sync[0], din};
      rise <= 1'b0;
      fall <= 1'b0;
      if (sync[1] == dout) begin
        cnt <= '0;
      end else if (tick) begin
        if (cnt == CW'(COUNT - 1)) begin
          cnt  <= '0;
          dout <= sync[1];
          rise <= sync[1];
          fall <= ~sync[1];
        end else begin
          cnt <= cnt + CW'(1);
        end
      end
    end
  end
endmodule
