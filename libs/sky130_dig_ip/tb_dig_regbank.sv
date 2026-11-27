`timescale 1ns/1ps
module tb_dig_regbank;
  localparam int NREG = 8, NSTAT = 3;
  logic clk = 0, rst_n = 0, we = 0, re = 0;
  logic [6:0] addr = 0;
  logic [7:0] wdata = 0, rdata;
  logic [NREG*8-1:0] cfg;
  logic [NREG-1:0] cfg_wr;
  logic [NSTAT*8-1:0] stat = 24'hC3B2A1;
  logic [NSTAT-1:0] stat_rd;
  logic [7:0] model [NREG];
  int errors = 0, nwr = 0;
  localparam logic [63:0] RV = 64'h0706050403020100 ^ 64'h8080808080808080;
  always #5 clk = ~clk;
  dig_regbank #(.NREG(NREG), .NSTAT(NSTAT), .RST_VAL(RV)) dut (.clk, .rst_n, .addr, .wdata, .we, .re, .rdata,
      .cfg, .cfg_wr, .stat, .stat_rd);
  always @(posedge clk) if (|cfg_wr) nwr++;
  // second instance, RD_REG = 1 (registered rdata, as used behind dig_spi_slave)
  logic [6:0] addr2 = 0; logic re2 = 0; logic [7:0] rdata2;
  logic [NREG*8-1:0] cfg2; logic [NREG-1:0] cfg_wr2; logic [NSTAT-1:0] stat_rd2;
  dig_regbank #(.NREG(NREG), .NSTAT(NSTAT), .RST_VAL(RV), .RD_REG(1'b1)) dut2 (.clk, .rst_n, .addr(addr2),
      .wdata(8'h00), .we(1'b0), .re(re2), .rdata(rdata2), .cfg(cfg2), .cfg_wr(cfg_wr2), .stat, .stat_rd(stat_rd2));

  task automatic wr(input logic [6:0] a, input logic [7:0] d);
    @(negedge clk) addr = a; wdata = d; we = 1; @(negedge clk) we = 0;
  endtask
  task automatic rd(input logic [6:0] a, input logic [7:0] e);
    @(negedge clk) addr = a; re = 1; #1;
    if (rdata !== e) begin $error("read %h: %h exp %h", a, rdata, e); errors++; end
    @(negedge clk) re = 0;
    if (rdata !== e) begin $error("read %h (next cycle): %h exp %h", a, rdata, e); errors++; end
  endtask

  initial begin
    $dumpfile("wave.vcd"); $dumpvars(0, tb_dig_regbank);
    #22 rst_n = 1;
    for (int i = 0; i < NREG; i++) begin model[i] = RV[8*i +: 8]; rd(7'(i), model[i]); end
    for (int k = 0; k < 200; k++) begin
      automatic logic [6:0] a = 7'($urandom_range(0, NREG + 2));
      automatic logic [7:0] d = 8'($urandom);
      if ($urandom_range(0, 1)) begin wr(a, d); if (a < NREG) model[a] = d; end
      else rd(a, (a < NREG) ? model[a] : 8'h00);
      for (int i = 0; i < NREG; i++)
        if (cfg[8*i +: 8] !== model[i]) begin $error("cfg[%0d] %h exp %h", i, cfg[8*i +: 8], model[i]); errors++; end
    end
    // status: read only, synchronized
    rd(7'h40, 8'hA1); rd(7'h41, 8'hB2); rd(7'h42, 8'hC3); rd(7'h43, 8'h00);
    wr(7'h40, 8'h55); rd(7'h40, 8'hA1);
    stat = 24'h123456; repeat (3) @(negedge clk);
    rd(7'h41, 8'h34);
    if (nwr == 0) begin $error("cfg_wr never pulsed"); errors++; end
    // stat_rd strobe
    fork
      rd(7'h42, 8'h12);
      begin @(posedge stat_rd[2]); end
    join
    // RD_REG = 1: back-to-back reads with addr moving every cycle (the
    // dig_spi_slave candidate pattern); data of the read issued in cycle C is
    // on rdata2 during cycle C+1 and held while re2 is low.
    @(negedge clk) addr2 = 7'h02; re2 = 1;
    @(negedge clk) addr2 = 7'h03; re2 = 1;
    if (rdata2 !== RV[8*2 +: 8]) begin $error("RD_REG: rdata after re@02 = %h exp %h", rdata2, RV[8*2 +: 8]); errors++; end
    @(negedge clk) addr2 = 7'h41; re2 = 0;
    if (rdata2 !== RV[8*3 +: 8]) begin $error("RD_REG: rdata after re@03 = %h exp %h", rdata2, RV[8*3 +: 8]); errors++; end
    @(negedge clk) addr2 = 7'h00;
    if (rdata2 !== RV[8*3 +: 8]) begin $error("RD_REG: rdata not held = %h", rdata2); errors++; end
    for (int i = 0; i < NREG + 3; i++) begin
      @(negedge clk) addr2 = 7'(i); re2 = 1;
      @(negedge clk) addr2 = 7'h7F; re2 = 0;
      if (rdata2 !== ((i < NREG) ? RV[8*i +: 8] : 8'h00)) begin $error("RD_REG: read %0d = %h", i, rdata2); errors++; end
    end
    @(negedge clk) addr2 = 7'h41; re2 = 1;
    @(negedge clk) re2 = 0;
    if (rdata2 !== 8'h34) begin $error("RD_REG: stat read = %h exp 34", rdata2); errors++; end
    if (stat_rd2 !== 3'b010) begin $error("RD_REG: stat_rd2 = %b", stat_rd2); errors++; end
    if (errors == 0) $display("PASS tb_dig_regbank");
    $finish;
  end
endmodule
