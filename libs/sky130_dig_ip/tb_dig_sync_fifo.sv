`timescale 1ns/1ps
module tb_dig_sync_fifo;
  localparam int W = 8;
  logic clk = 0, rst_n = 0, clr = 0, wr = 0, rd = 0;
  logic [W-1:0] wdata = 0;
  int errors = 0;
  always #5 clk = ~clk;
  // two instances: power-of-two depth and odd depth
  logic [W-1:0] rd16, rd5; logic f16, e16, f5, e5, of16, uf16, of5, uf5;
  logic [4:0] c16; logic [2:0] c5;
  dig_sync_fifo #(.WIDTH(W), .DEPTH(16)) u16 (.clk, .rst_n, .clr, .wr_en(wr), .wdata, .rd_en(rd), .rdata(rd16),
      .full(f16), .empty(e16), .count(c16), .overflow(of16), .underflow(uf16));
  dig_sync_fifo #(.WIDTH(W), .DEPTH(5)) u5 (.clk, .rst_n, .clr, .wr_en(wr), .wdata, .rd_en(rd), .rdata(rd5),
      .full(f5), .empty(e5), .count(c5), .overflow(of5), .underflow(uf5));
  logic [W-1:0] q16[$], q5[$];
  int n_of5 = 0;

  // scoreboard, evaluated before each rising edge
  always @(negedge clk) if (rst_n) begin
    if (c16 != q16.size() || c5 != q5.size()) begin $error("count %0d/%0d model %0d/%0d", c16, c5, q16.size(), q5.size()); errors++; end
    if (f16 != (q16.size() == 16) || e16 != (q16.size() == 0)) begin $error("flags 16"); errors++; end
    if (f5 != (q5.size() == 5) || e5 != (q5.size() == 0)) begin $error("flags 5"); errors++; end
    if (q16.size() > 0 && rd16 !== q16[0]) begin $error("data16 %h exp %h", rd16, q16[0]); errors++; end
    if (q5.size() > 0 && rd5 !== q5[0]) begin $error("data5 %h exp %h", rd5, q5[0]); errors++; end
  end
  always @(posedge clk) if (rst_n && !clr) begin
    automatic bit r16 = rd && q16.size() > 0, r5 = rd && q5.size() > 0;
    automatic bit w16 = wr && (q16.size() < 16 || r16), w5 = wr && (q5.size() < 5 || r5);
    if (wr && !w5) n_of5++;
    if (r16) void'(q16.pop_front());
    if (r5) void'(q5.pop_front());
    if (w16) q16.push_back(wdata);
    if (w5) q5.push_back(wdata);
  end

  initial begin
    $dumpfile("wave.vcd"); $dumpvars(0, tb_dig_sync_fifo);
    #22 rst_n = 1;
    for (int i = 0; i < 3000; i++) begin
      @(negedge clk); #1;
      // phases: mostly-write, mostly-read, random
      case ((i / 300) % 3)
        0: begin wr = ($urandom_range(0, 9) < 8); rd = ($urandom_range(0, 9) < 3); end
        1: begin wr = ($urandom_range(0, 9) < 3); rd = ($urandom_range(0, 9) < 8); end
        default: begin wr = 1'($urandom); rd = 1'($urandom); end
      endcase
      wdata = W'($urandom);
      if (i == 1500) begin clr = 1; end
      else if (clr) begin clr = 0; end
      if (clr) begin q16.delete(); q5.delete(); end
    end
    if (n_of5 == 0) begin $error("full never exercised"); errors++; end
    if (errors == 0) $display("PASS tb_dig_sync_fifo (overflows on depth-5: %0d)", n_of5);
    $finish;
  end
endmodule
