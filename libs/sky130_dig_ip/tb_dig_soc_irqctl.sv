`timescale 1ns/1ps
// tb_dig_soc_irqctl: self-checking test of dig_soc_irqctl (register map,
// reset values, mask, PENDING, SWI, irq output).
module tb_dig_soc_irqctl;
  logic clk = 0, rst_n = 0;
  always #5 clk = ~clk;

  logic        psel = 0, penable = 0, pwrite = 0;
  logic [11:0] paddr = '0;
  logic [31:0] pwdata = '0, prdata;
  logic        pready, pslverr, irq;
  logic [7:0]  irq_in = '0;
  int errors = 0;

  dig_soc_irqctl #(.NIRQ(8)) dut (.clk, .rst_n, .psel, .penable, .pwrite, .paddr, .pwdata,
    .prdata, .pready, .pslverr, .irq_in, .irq);

  task automatic apb_write(input logic [11:0] a, input logic [31:0] d);
    @(posedge clk); psel <= 1; pwrite <= 1; paddr <= a; pwdata <= d; penable <= 0;
    @(posedge clk); penable <= 1;
    @(posedge clk); psel <= 0; penable <= 0; pwrite <= 0;
  endtask

  task automatic apb_check(input logic [11:0] a, input logic [31:0] exp);
    @(posedge clk); psel <= 1; pwrite <= 0; paddr <= a; penable <= 0;
    @(posedge clk); penable <= 1;
    @(negedge clk);
    if (!pready || pslverr) begin $display("ERROR: pready %b pslverr %b", pready, pslverr); errors++; end
    if (prdata !== exp) begin $display("ERROR: read %h = %h, expected %h", a, prdata, exp); errors++; end
    @(posedge clk); psel <= 0; penable <= 0;
  endtask

  task automatic irq_check(input logic exp);
    @(negedge clk);
    if (irq !== exp) begin $display("ERROR: irq = %b, expected %b (irq_in %h)", irq, exp, irq_in); errors++; end
  endtask

  initial begin
    $dumpfile("wave.vcd"); $dumpvars(0, tb_dig_soc_irqctl);
    #23 rst_n = 1;
    apb_check(12'h000, 32'h0);
    apb_check(12'h004, 32'hFF);       // ENABLE resets to all ones
    apb_check(12'h008, 32'h0);
    apb_check(12'h00C, 32'h0);
    apb_check(12'h010, 32'h0);        // unmapped
    irq_check(0);
    // each input alone raises irq
    for (int i = 0; i < 8; i++) begin
      irq_in = 8'(1 << i);
      irq_check(1);
      apb_check(12'h000, 32'(1 << i));
      apb_check(12'h008, 32'(1 << i));
    end
    irq_in = 8'h0; irq_check(0);
    // mask
    apb_write(12'h004, 32'hFFFF_FF0F);
    apb_check(12'h004, 32'h0F);
    irq_in = 8'hF0; irq_check(0);
    apb_check(12'h000, 32'hF0);
    apb_check(12'h008, 32'h00);
    irq_in = 8'h12; irq_check(1);
    apb_check(12'h008, 32'h02);
    irq_in = 8'h00; irq_check(0);
    // software interrupt
    apb_write(12'h00C, 32'h1);
    irq_check(1);
    apb_check(12'h00C, 32'h1);
    apb_check(12'h008, 32'h0);
    apb_write(12'h00C, 32'h0);
    irq_check(0);
    // writes to RO registers ignored
    apb_write(12'h000, 32'hFF);
    apb_write(12'h008, 32'hFF);
    apb_check(12'h004, 32'h0F);
    // reset restores ENABLE / SWI
    apb_write(12'h00C, 32'h1);
    rst_n = 0; #12 rst_n = 1;
    apb_check(12'h004, 32'hFF);
    apb_check(12'h00C, 32'h0);
    irq_check(0);
    if (errors == 0) $display("PASS tb_dig_soc_irqctl");
    else $error("FAIL tb_dig_soc_irqctl: %0d errors", errors);
    $finish;
  end
endmodule
