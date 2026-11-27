`timescale 1ns/1ps
module tb_dig_crc;
  logic clk = 0, rst_n = 0, init = 0, v = 0;
  logic [7:0] din = 0;
  logic [7:0]  c8;
  logic [15:0] c16;
  logic [31:0] c32;
  int errors = 0;
  always #5 clk = ~clk;
  dig_crc #(.WIDTH(8),  .POLY(32'h07),   .INIT(32'h0),    .REFIN(0), .REFOUT(0), .XOROUT(32'h0)) u8
    (.clk(clk), .rst_n(rst_n), .init(init), .din_valid(v), .din(din), .crc(c8));
  dig_crc #(.WIDTH(16), .POLY(32'h1021), .INIT(32'hFFFF), .REFIN(0), .REFOUT(0), .XOROUT(32'h0)) u16
    (.clk(clk), .rst_n(rst_n), .init(init), .din_valid(v), .din(din), .crc(c16));
  dig_crc u32 (.clk(clk), .rst_n(rst_n), .init(init), .din_valid(v), .din(din), .crc(c32));

  task automatic send(input string s, input logic [7:0] e8, input logic [15:0] e16, input logic [31:0] e32);
    @(negedge clk) init = 1; @(negedge clk) init = 0;
    for (int i = 0; i < s.len(); i++) begin
      v = 1; din = s[i]; @(negedge clk);
      if (i % 3 == 1) begin v = 0; @(negedge clk); end   // gaps in the stream
    end
    v = 0;
    if (c8 !== e8)   begin $error("CRC-8 '%s' got %h exp %h", s, c8, e8); errors++; end
    if (c16 !== e16) begin $error("CRC-16 '%s' got %h exp %h", s, c16, e16); errors++; end
    if (c32 !== e32) begin $error("CRC-32 '%s' got %h exp %h", s, c32, e32); errors++; end
  endtask

  initial begin
    $dumpfile("wave.vcd"); $dumpvars(0, tb_dig_crc);
    #22 rst_n = 1;
    send("123456789", 8'hF4, 16'h29B1, 32'hCBF43926);
    send("The quick brown fox jumps over the lazy dog", 8'hC1, 16'h8FDD, 32'h414FA339);
    send("A", 8'hC0, 16'hB915, 32'hD3D99E8B);
    if (errors == 0) $display("PASS tb_dig_crc");
    $finish;
  end
endmodule
