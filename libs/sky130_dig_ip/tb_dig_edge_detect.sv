`timescale 1ns/1ps
module tb_dig_edge_detect;
  logic clk = 0, rst_n = 0;
  logic [3:0] din = 0, rise, fall, any, rise_s, fall_s, any_s;
  logic [3:0] prev = 0, d1 = 0, d2 = 0, d3 = 0;
  int errors = 0;
  always #5 clk = ~clk;
  dig_edge_detect #(.WIDTH(4)) dut (.clk(clk), .rst_n(rst_n), .din(din), .rise(rise), .fall(fall), .any(any));
  dig_edge_detect #(.WIDTH(4), .SYNC(1)) dut_s (.clk(clk), .rst_n(rst_n), .din(din), .rise(rise_s), .fall(fall_s), .any(any_s));
  // reference model: history of din sampled at posedge
  always @(posedge clk) begin d3 <= d2; d2 <= d1; d1 <= din; end
  initial begin
    $dumpfile("wave.vcd"); $dumpvars(0, tb_dig_edge_detect);
    #22 rst_n = 1;
    for (int i = 0; i < 200; i++) begin
      @(negedge clk);
      // outputs now reflect edges between d2 (two samples ago) and d1 (last sample)
      if (i > 3) begin
        if (rise !== (d1 & ~d2) || fall !== (~d1 & d2) || any !== (d1 ^ d2)) begin
          $error("nosync mismatch i=%0d", i); errors++; end
        if (rise_s !== (d3 & ~d3_prev) || fall_s !== (~d3 & d3_prev)) begin
          $error("sync mismatch i=%0d", i); errors++; end
      end
      din = 4'($urandom);
    end
    if (errors == 0) $display("PASS tb_dig_edge_detect");
    $finish;
  end
  logic [3:0] d3_prev = 0;
  always @(posedge clk) d3_prev <= d3;
endmodule
