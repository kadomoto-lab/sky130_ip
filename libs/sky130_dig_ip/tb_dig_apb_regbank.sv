`timescale 1ns/1ps
module tb_dig_apb_regbank;
  logic clk = 0, rst_n = 0, psel = 0, penable = 0, pwrite = 0;
  logic [11:0] paddr = 0;
  logic [31:0] pwdata = 0, prdata;
  logic pready, pslverr;
  logic [16*8-1:0] cfg; logic [15:0] cfg_wr;
  logic [31:0] stat = 32'hDEADBEEF; logic [3:0] stat_rd;
  int errors = 0;
  always #5 clk = ~clk;
  int nstat = 0;
  always @(posedge clk) if (|stat_rd) nstat++;
  dig_apb_regbank dut (.clk, .rst_n, .psel, .penable, .pwrite, .paddr, .pwdata, .prdata, .pready, .pslverr,
                       .cfg, .cfg_wr, .stat, .stat_rd);
  task automatic apb_wr(input logic [11:0] a, input logic [31:0] d);
    @(negedge clk) psel = 1; pwrite = 1; paddr = a; pwdata = d;
    @(negedge clk) penable = 1;
    @(posedge clk); while (!pready) @(posedge clk);
    #1 psel = 0; penable = 0;
  endtask
  task automatic apb_rd(input logic [11:0] a, output logic [31:0] d);
    @(negedge clk) psel = 1; pwrite = 0; paddr = a;
    @(negedge clk) penable = 1;
    @(posedge clk); while (!pready) @(posedge clk);
    d = prdata; #1 psel = 0; penable = 0;
  endtask
  task automatic chk(input logic [11:0] a, input logic [31:0] e);
    logic [31:0] d;
    apb_rd(a, d);
    if (d !== e) begin $error("APB read %h: %h exp %h", a, d, e); errors++; end
  endtask
  initial begin
    $dumpfile("wave.vcd"); $dumpvars(0, tb_dig_apb_regbank);
    #22 rst_n = 1;
    chk(12'h000, 0);
    for (int i = 0; i < 16; i++) apb_wr(12'(4*i), 32'hFFFFFF00 | (8'h11 * i[7:0] + 8'h3));
    for (int i = 0; i < 16; i++) chk(12'(4*i), {24'h0, 8'h11 * i[7:0] + 8'h3});
    for (int i = 0; i < 16; i++)
      if (cfg[8*i +: 8] !== 8'h11 * i[7:0] + 8'h3) begin $error("cfg[%0d]", i); errors++; end
    chk(12'h100, 32'hEF); chk(12'h104, 32'hBE); chk(12'h108, 32'hAD); chk(12'h10C, 32'hDE);
    apb_wr(12'h100, 32'h0); chk(12'h100, 32'hEF);
    if (pslverr !== 0) begin $error("pslverr"); errors++; end
    // offsets 0x200..0xFFF are unmapped: no alias of the 512-byte map
    for (int k = 1; k < 8; k++) begin
      chk(12'(k*12'h200), 0); chk(12'(k*12'h200 + 12'h100), 0); chk(12'(k*12'h200 + 12'h3C), 0);
      apb_wr(12'(k*12'h200), 32'h5A);
      apb_wr(12'(k*12'h200 + 12'h3C), 32'hA5);
    end
    for (int i = 0; i < 16; i++)
      if (cfg[8*i +: 8] !== 8'h11 * i[7:0] + 8'h3) begin $error("cfg[%0d] changed by unmapped write", i); errors++; end
    begin
      automatic int n0;
      repeat (2) @(negedge clk); n0 = nstat;
      chk(12'h900, 0); chk(12'hF00, 0); repeat (2) @(negedge clk);
      if (nstat != n0) begin $error("stat_rd on unmapped read"); errors++; end
      chk(12'h104, 32'hBE); repeat (2) @(negedge clk);
      if (nstat != n0 + 1) begin $error("stat_rd count %0d exp %0d", nstat, n0 + 1); errors++; end
    end
    chk(12'h101, 32'hEF); // paddr[1:0] ignored (documented)
    if (errors == 0) $display("PASS tb_dig_apb_regbank");
    $finish;
  end
endmodule
