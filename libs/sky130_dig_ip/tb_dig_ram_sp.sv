`timescale 1ns/1ps
module tb_dig_ram_sp;
  logic clk = 0, cs = 0, we = 0;
  logic [3:0] be = 0;
  logic [5:0] addr = 0;
  logic [31:0] wdata = 0, rdata;
  logic [31:0] model [64];
  int errors = 0;
  always #5 clk = ~clk;
  dig_ram_sp #(.WORDS(64), .DW(32)) dut (.clk, .cs, .we, .be, .addr, .wdata, .rdata);
  initial begin
    $dumpfile("wave.vcd"); $dumpvars(0, tb_dig_ram_sp);
    // initialize all words with full writes
    for (int i = 0; i < 64; i++) begin
      @(negedge clk); cs = 1; we = 1; be = 4'hF; addr = 6'(i); wdata = $urandom; model[i] = wdata;
    end
    for (int i = 0; i < 2000; i++) begin
      @(negedge clk);
      cs = ($urandom_range(0, 9) < 8); we = 1'($urandom); be = 4'($urandom); addr = 6'($urandom); wdata = $urandom;
      if (cs && we) for (int b = 0; b < 4; b++) if (be[b]) model[addr][8*b +: 8] = wdata[8*b +: 8];
      if (cs && !we) begin
        automatic logic [31:0] e = model[addr];
        automatic logic [31:0] hold;
        @(negedge clk); cs = 0;
        if (rdata !== e) begin $error("read %0d: %h exp %h", addr, rdata, e); errors++; end
        hold = rdata;
        @(negedge clk);   // idle cycle: rdata must hold
        if (rdata !== hold) begin $error("rdata did not hold"); errors++; end
      end
    end
    if (errors == 0) $display("PASS tb_dig_ram_sp");
    $finish;
  end
endmodule
