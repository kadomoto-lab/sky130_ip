`timescale 1ns/1ps
module tb_dig_sync2;
  logic clk = 0, rst_n = 0;
  logic [3:0] d = 4'h0, q;
  int errors = 0;
  always #5 clk = ~clk;
  dig_sync2 #(.WIDTH(4)) dut (.clk(clk), .rst_n(rst_n), .d(d), .q(q));
  initial begin
    $dumpfile("wave.vcd"); $dumpvars(0, tb_dig_sync2);
    repeat (2) @(posedge clk);
    #1 rst_n = 1;
    @(negedge clk) d = 4'hA;
    @(negedge clk) if (q !== 4'h0) begin $error("q changed after 1 cycle: %h", q); errors++; end
    @(negedge clk) if (q !== 4'hA) begin $error("q not A after 2 cycles: %h", q); errors++; end
    d = 4'h5;
    repeat (2) @(negedge clk);
    if (q !== 4'h5) begin $error("q not 5: %h", q); errors++; end
    rst_n = 0; #1;
    if (q !== 4'h0) begin $error("async reset failed"); errors++; end
    if (errors == 0) $display("PASS tb_dig_sync2");
    else $display("FAIL tb_dig_sync2 errors=%0d", errors);
    $finish;
  end
endmodule
