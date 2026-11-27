`timescale 1ns/1ps
module tb_dig_apb_gpio;
  logic clk = 0, rst_n = 0, psel = 0, penable = 0, pwrite = 0;
  logic [11:0] paddr = 0;
  logic [31:0] pwdata = 0, prdata, gpio_in = 0, gpio_out, gpio_oe;
  logic pready, pslverr, irq;
  int errors = 0;
  always #5 clk = ~clk;
  dig_apb_gpio dut (.*);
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
    $dumpfile("wave.vcd"); $dumpvars(0, tb_dig_apb_gpio);
    #22 rst_n = 1;
    apb_wr(12'h00, 32'h1234_5678); chk(12'h00, 32'h1234_5678);
    if (gpio_out !== 32'h1234_5678) begin $error("gpio_out"); errors++; end
    apb_wr(12'h04, 32'hFFFF_0000); chk(12'h04, 32'hFFFF_0000);
    if (gpio_oe !== 32'hFFFF_0000) begin $error("gpio_oe"); errors++; end
    apb_wr(12'h18, 32'h0000_0081); chk(12'h00, 32'h1234_56F9);
    apb_wr(12'h1C, 32'h1200_0000); chk(12'h00, 32'h0034_56F9);
    apb_wr(12'h20, 32'hFFFF_FFFF); chk(12'h00, 32'hFFCB_A906);
    chk(12'h18, 32'h0);
    gpio_in = 32'hCAFE_F00D; repeat (3) @(negedge clk);
    chk(12'h08, 32'hCAFE_F00D);
    apb_wr(12'h0C, 32'h0000_00FF); apb_wr(12'h10, 32'hFF00_0000);
    gpio_in = 32'h0000_00FF; repeat (4) @(negedge clk);   // bits 31..24: CA -> 00 falls on 31,30,27,25
    chk(12'h14, 32'hCA00_00F2);                            // rises on 7..0 where 0D -> FF: F2
    if (!irq) begin $error("irq not set"); errors++; end
    apb_wr(12'h14, 32'hCA00_0000); chk(12'h14, 32'h0000_00F2);
    apb_wr(12'h14, 32'hFFFF_FFFF); chk(12'h14, 32'h0);
    @(negedge clk); if (irq) begin $error("irq not cleared"); errors++; end
    if (errors == 0) $display("PASS tb_dig_apb_gpio");
    $finish;
  end
endmodule
