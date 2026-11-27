`timescale 1ns/1ps
module tb_dig_debounce;
  logic clk = 0, rst_n = 0, din = 0, dout, rise, fall;
  int errors = 0, nrise = 0, nfall = 0;
  always #5 clk = ~clk;
  dig_debounce #(.COUNT(8)) dut (.clk(clk), .rst_n(rst_n), .tick(1'b1), .din(din), .dout(dout), .rise(rise), .fall(fall));
  always @(posedge clk) begin if (rise) nrise++; if (fall) nfall++; end
  task automatic bounce(input logic final_val);
    for (int i = 0; i < 6; i++) begin
      din = ~din; #($urandom_range(5, 45));     // bounces shorter than 8 cycles
    end
    din = final_val;
  endtask
  initial begin
    $dumpfile("wave.vcd"); $dumpvars(0, tb_dig_debounce);
    #22 rst_n = 1; #100;
    // glitch shorter than COUNT: ignored
    din = 1; #50; din = 0; #300;
    if (dout !== 0 || nrise != 0) begin $error("short glitch passed"); errors++; end
    bounce(1); #60;
    if (dout !== 0) begin $error("dout changed too early"); errors++; end
    #200;
    if (dout !== 1 || nrise != 1) begin $error("press not detected dout=%b nrise=%0d", dout, nrise); errors++; end
    bounce(0); #300;
    if (dout !== 0 || nfall != 1 || nrise != 1) begin $error("release wrong dout=%b r=%0d f=%0d", dout, nrise, nfall); errors++; end
    if (errors == 0) $display("PASS tb_dig_debounce");
    $finish;
  end
endmodule
