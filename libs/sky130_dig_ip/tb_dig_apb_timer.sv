`timescale 1ns/1ps
module tb_dig_apb_timer;
  logic clk = 0, rst_n = 0, psel = 0, penable = 0, pwrite = 0;
  logic [11:0] paddr = 0;
  logic [31:0] pwdata = 0, prdata;
  logic pready, pslverr, irq;
  logic [3:0] pwm_out;
  int errors = 0;
  always #5 clk = ~clk;
  dig_apb_timer dut (.*);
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
  int hi [4];
  initial begin
    $dumpfile("wave.vcd"); $dumpvars(0, tb_dig_apb_timer);
    #22 rst_n = 1;
    chk(12'h08, 32'hFFFF_FFFF);
    apb_wr(12'h04, 32'h1);       // tick every 2 clk
    apb_wr(12'h08, 32'd49);      // match every 100 clk
    for (int i = 0; i < 4; i++) apb_wr(12'(12'h20 + 4 * i), 32'(5 * i));
    chk(12'h2C, 32'd15);
    apb_wr(12'h18, 32'd19);      // PWM period 20 ticks = 40 clk
    apb_wr(12'h14, 32'hF);
    chk(12'h14, 32'hF);
    apb_wr(12'h00, 32'h7);       // en, auto reload, irq en
    chk(12'h00, 32'h7);
    if (irq) begin $error("early irq"); errors++; end
    repeat (110) @(negedge clk);
    if (!irq) begin $error("no irq after 110 clk"); errors++; end
    chk(12'h10, 32'h1);
    apb_wr(12'h10, 32'h1);
    @(negedge clk); if (irq) begin $error("irq not cleared"); errors++; end
    // pwm duty over 40 clk
    hi[0] = 0; hi[1] = 0; hi[2] = 0; hi[3] = 0;
    for (int k = 0; k < 40; k++) begin @(negedge clk); for (int i = 0; i < 4; i++) if (pwm_out[i]) hi[i]++; end
    for (int i = 0; i < 4; i++) if (hi[i] != 10 * i) begin $error("pwm%0d high %0d exp %0d", i, hi[i], 10 * i); errors++; end
    // clear: count restarts
    apb_wr(12'h00, 32'hF);
    chk(12'h0C, 32'd0);
    apb_wr(12'h00, 32'h0);
    if (errors == 0) $display("PASS tb_dig_apb_timer");
    $finish;
  end
endmodule
