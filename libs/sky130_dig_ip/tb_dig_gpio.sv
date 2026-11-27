`timescale 1ns/1ps
module tb_dig_gpio;
  localparam int W = 8;
  logic clk = 0, rst_n = 0;
  logic [W-1:0] gpio_in = 0, gpio_out, gpio_oe, dout = 0, doe = 0, rise_ie = 0, fall_ie = 0, irq_clr = 0, din, irq_pend;
  logic irq;
  int errors = 0;
  always #5 clk = ~clk;
  dig_gpio #(.W(W)) dut (.*);
  initial begin
    $dumpfile("wave.vcd"); $dumpvars(0, tb_dig_gpio);
    #22 rst_n = 1;
    dout = 8'hA5; doe = 8'h0F; #1;
    if (gpio_out !== 8'hA5 || gpio_oe !== 8'h0F) begin $error("pass-through"); errors++; end
    rise_ie = 8'h03; fall_ie = 8'h06;
    @(negedge clk) gpio_in = 8'hFF;
    repeat (2) @(negedge clk);
    if (din !== 8'hFF) begin $error("din %h after 2 cycles", din); errors++; end
    @(negedge clk);
    if (irq_pend !== 8'h03 || !irq) begin $error("rise irq_pend %h", irq_pend); errors++; end
    @(negedge clk) gpio_in = 8'h00;
    repeat (3) @(negedge clk);
    if (irq_pend !== 8'h07) begin $error("fall irq_pend %h", irq_pend); errors++; end
    irq_clr = 8'h05; @(negedge clk) irq_clr = 0;
    if (irq_pend !== 8'h02) begin $error("clear irq_pend %h", irq_pend); errors++; end
    irq_clr = 8'h02; @(negedge clk) irq_clr = 0;
    if (irq_pend !== 0 || irq) begin $error("not cleared"); errors++; end
    // pulse of 1 clk on bit 7 (no ie): nothing
    gpio_in = 8'h80; @(negedge clk) gpio_in = 0; repeat (4) @(negedge clk);
    if (irq_pend !== 0) begin $error("irq_pend without enable"); errors++; end
    if (errors == 0) $display("PASS tb_dig_gpio");
    $finish;
  end
endmodule
