`timescale 1ns/1ps
// dig_clk_div: programmable integer clock divider.
// clk_out period = div clk cycles (div < 2 is treated as 2). For even div the
// duty cycle is exactly 50 %; for odd div clk_out is high for (div-1)/2 and low
// for (div+1)/2 cycles. clk_out comes straight from a flop (glitch free).
// tick is a one-cycle pulse in the clk domain once per output period (at the
// rising edge of clk_out); prefer using tick as a clock enable over clocking
// logic with clk_out. While en = 0, clk_out is held low and the counter is
// cleared. A new div takes effect at the end of the current period.
module dig_clk_div #(
  parameter int DW = 16
) (
  input  logic          clk,
  input  logic          rst_n,
  input  logic          en,
  input  logic [DW-1:0] div,
  output logic          clk_out,
  output logic          tick
);
  logic [DW-1:0] cnt;
  logic [DW-1:0] div_q;     // divider value latched once per period
  logic [DW-1:0] div_eff;

  assign div_eff = (div < DW'(2)) ? DW'(2) : div;

  always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
      cnt     <= '0;
      div_q   <= DW'(2);
      clk_out <= 1'b0;
      tick    <= 1'b0;
    end else if (!en) begin
      cnt     <= '0;
      div_q   <= div_eff;
      clk_out <= 1'b0;
      tick    <= 1'b0;
    end else begin
      tick <= 1'b0;
      if (cnt == '0) begin
        // start of a period: output goes high, latch the new divider
        clk_out <= 1'b1;
        tick    <= 1'b1;
        div_q   <= div_eff;
        cnt     <= DW'(1);
      end else begin
        if (cnt == (div_q >> 1)) clk_out <= 1'b0;
        if (cnt == div_q - DW'(1)) cnt <= '0;
        else                       cnt <= cnt + DW'(1);
      end
    end
  end
endmodule
