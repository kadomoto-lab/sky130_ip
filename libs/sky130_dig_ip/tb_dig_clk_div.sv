`timescale 1ns/1ps
module tb_dig_clk_div;
  logic clk = 0, rst_n = 0, en = 0;
  logic [7:0] div = 0;
  logic clk_out, tick;
  int errors = 0;
  always #5 clk = ~clk;
  dig_clk_div #(.DW(8)) dut (.clk(clk), .rst_n(rst_n), .en(en), .div(div), .clk_out(clk_out), .tick(tick));

  // measure high / low time (in clk cycles) and ticks over several periods
  task automatic check(input int d);
    int hi, lo, exp_hi, exp_lo, ticks;
    div = 8'(d); en = 1;
    repeat (3 * 256) @(posedge clk);       // let the new value take effect
    @(posedge clk_out);
    exp_hi = (d < 2) ? 1 : d / 2; exp_lo = (d < 2) ? 1 : d - d / 2;
    for (int p = 0; p < 4; p++) begin
      hi = 0; lo = 0; ticks = 0;
      while (clk_out) begin @(posedge clk); #1; hi++; if (tick) ticks++; end
      while (!clk_out) begin @(posedge clk); #1; lo++; if (tick) ticks++; end
      if (hi != exp_hi || lo != exp_lo || ticks != 1) begin
        $error("div=%0d: hi=%0d lo=%0d ticks=%0d (exp %0d/%0d/1)", d, hi, lo, ticks, exp_hi, exp_lo); errors++;
      end
    end
  endtask

  initial begin
    $dumpfile("wave.vcd"); $dumpvars(0, tb_dig_clk_div);
    #22 rst_n = 1;
    repeat (5) @(posedge clk);
    if (clk_out !== 0) begin $error("clk_out not low when disabled"); errors++; end
    check(2); check(3); check(4); check(7); check(10); check(0); check(1); check(255);
    en = 0; repeat (2) @(posedge clk); #1;
    if (clk_out !== 0) begin $error("clk_out not low after en=0"); errors++; end
    if (errors == 0) $display("PASS tb_dig_clk_div");
    $finish;
  end
endmodule
