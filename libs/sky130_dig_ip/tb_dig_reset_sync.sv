`timescale 1ns/1ps
module tb_dig_reset_sync;
  logic clk = 0, rst_n = 0, rst_n_out;
  int errors = 0;
  always #5 clk = ~clk;
  dig_reset_sync dut (.clk(clk), .rst_n(rst_n), .rst_n_out(rst_n_out));
  initial begin
    $dumpfile("wave.vcd"); $dumpvars(0, tb_dig_reset_sync);
    repeat (3) @(posedge clk);
    if (rst_n_out !== 1'b0) begin $error("out not low in reset"); errors++; end
    #2 rst_n = 1;                       // release mid-cycle
    @(posedge clk); #1;
    if (rst_n_out !== 1'b0) begin $error("released after 1 edge"); errors++; end
    @(posedge clk); #1;
    if (rst_n_out !== 1'b1) begin $error("not released after 2 edges"); errors++; end
    #2 rst_n = 0; #0.5;                 // asynchronous assertion, no clock edge
    if (rst_n_out !== 1'b0) begin $error("assertion not asynchronous"); errors++; end
    #3 rst_n = 1;
    repeat (3) @(posedge clk); #1;
    if (rst_n_out !== 1'b1) begin $error("not released second time"); errors++; end
    if (errors == 0) $display("PASS tb_dig_reset_sync");
    $finish;
  end
endmodule
