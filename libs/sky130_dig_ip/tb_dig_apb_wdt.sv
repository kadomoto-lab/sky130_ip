`timescale 1ns/1ps
module tb_dig_apb_wdt;
  logic clk = 0, rst_n = 0, psel = 0, penable = 0, pwrite = 0;
  logic [11:0] paddr = 0;
  logic [31:0] pwdata = 0, prdata;
  logic pready, pslverr, irq, wdt_rst;
  int errors = 0, nrst = 0;
  always #5 clk = ~clk;
  dig_apb_wdt dut (.*);
  always @(posedge clk) if (wdt_rst) nrst++;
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
    $dumpfile("wave.vcd"); $dumpvars(0, tb_dig_apb_wdt);
    #22 rst_n = 1;
    apb_wr(12'h04, 32'd200); apb_wr(12'h08, 32'd50);
    apb_wr(12'h00, 32'h7);
    apb_wr(12'h18, 32'h0);              // lock
    chk(12'h18, 32'h1);
    apb_wr(12'h00, 32'h0);              // ignored: locked
    chk(12'h00, 32'h7);
    apb_wr(12'h04, 32'd5); chk(12'h04, 32'd200);
    // kick correctly for a while
    for (int i = 0; i < 10; i++) begin repeat (100) @(negedge clk); apb_wr(12'h0C, 32'h5A5A_A5A5); end
    if (nrst != 0 || irq) begin $error("reset/irq while kicked"); errors++; end
    chk(12'h14, 32'h0);
    // bad key: no reload, BADKICK set, then warning irq and reset
    apb_wr(12'h0C, 32'h1234_5678);
    chk(12'h14, 32'h4);
    repeat (180) @(negedge clk);
    if (!irq) begin $error("no warning irq"); errors++; end
    repeat (40) @(negedge clk);
    if (nrst != 16) begin $error("wdt_rst cycles %0d exp 16", nrst); errors++; end
    chk(12'h14, 32'h7);
    apb_wr(12'h14, 32'h7); chk(12'h14, 32'h0);
    // unlock and disable
    apb_wr(12'h18, 32'h1ACC_E551); chk(12'h18, 32'h0);
    apb_wr(12'h00, 32'h0); chk(12'h00, 32'h0);
    chk(12'h10, 32'd200);
    nrst = 0; repeat (400) @(negedge clk);
    if (nrst != 0) begin $error("reset while disabled"); errors++; end
    if (errors == 0) $display("PASS tb_dig_apb_wdt");
    $finish;
  end
endmodule
