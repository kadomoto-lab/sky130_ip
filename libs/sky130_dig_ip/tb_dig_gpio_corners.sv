`timescale 1ns/1ps
// tb_dig_gpio_corners: independent corner-case check of dig_apb_gpio.
//   - writes happen only in the ACCESS phase (not at the SETUP edge, not on a
//     stray penable without psel, not on reads)
//   - back-to-back APB writes (SETUP right after ACCESS) to OUT_SET / OUT_CLR /
//     OUT_TGL compose sequentially, exact cycle of the gpio_out update
//   - edge interrupt racing with the W1C clear (clear one cycle before, in the
//     same cycle as, and one cycle after the edge is latched)
//   - clear of one bit while another bit gets an edge in the same cycle
//   - reads of IRQ do not clear it; 1-cycle input pulse gives both edges
//   - unmapped / aliasing offsets read 0 and ignore writes
module tb_dig_gpio_corners;
  logic clk = 0, rst_n = 0, psel = 0, penable = 0, pwrite = 0;
  logic [11:0] paddr = 0;
  logic [31:0] pwdata = 0, prdata, gpio_in = 0, gpio_out, gpio_oe;
  logic pready, pslverr, irq;
  int errors = 0;
  always #5 clk = ~clk;
  dig_apb_gpio dut (.*);

  // APB master: call right after a posedge (+1); returns 1 ns after the
  // completing edge, so calls can be chained back-to-back.
  task automatic apb(input logic w, input logic [11:0] a, input logic [31:0] d, output logic [31:0] q);
    psel = 1; penable = 0; pwrite = w; paddr = a; pwdata = d;
    @(posedge clk); #1 penable = 1;
    forever begin @(negedge clk); if (pready) break; end
    q = prdata;
    if (pslverr) begin $error("pslverr at %h", a); errors++; end
    @(posedge clk); #1 psel = 0; penable = 0; pwrite = 0;
  endtask
  task automatic wr(input logic [11:0] a, input logic [31:0] d);
    logic [31:0] q; apb(1, a, d, q);
  endtask
  task automatic chk(input logic [11:0] a, input logic [31:0] e, input string what);
    logic [31:0] q; apb(0, a, 0, q);
    if (q !== e) begin $error("%s: read %h = %h exp %h", what, a, q, e); errors++; end
  endtask
  task automatic idle(input int n);
    repeat (n) begin @(posedge clk); #1; end
  endtask
  task automatic expect_out(input logic [31:0] e, input string what);
    if (gpio_out !== e) begin $error("%s: gpio_out %h exp %h", what, gpio_out, e); errors++; end
  endtask

  initial begin
    logic [31:0] q;
    $dumpfile("wave.vcd"); $dumpvars(0, tb_dig_gpio_corners);
    #22 rst_n = 1;
    @(posedge clk); #1;
    chk(12'h000, 0, "reset OUT"); chk(12'h004, 0, "reset OE"); chk(12'h014, 0, "reset IRQ");

    // ---- writes only in ACCESS ----
    psel = 1; penable = 0; pwrite = 1; paddr = 12'h000; pwdata = 32'hFFFF_FFFF;
    @(posedge clk); #1;
    expect_out(32'h0, "after SETUP edge");
    penable = 1;
    @(posedge clk); #1;
    expect_out(32'hFFFF_FFFF, "after ACCESS edge");
    psel = 0; penable = 1; pwrite = 1; paddr = 12'h000; pwdata = 32'h0;   // stray penable, no psel
    @(posedge clk); #1;
    expect_out(32'hFFFF_FFFF, "penable without psel");
    penable = 0; pwrite = 0;
    psel = 1; penable = 0; pwrite = 0; paddr = 12'h000; pwdata = 32'h0;    // read with pwdata = 0
    @(posedge clk); #1 penable = 1; @(posedge clk); #1 psel = 0; penable = 0;
    expect_out(32'hFFFF_FFFF, "read must not write");

    // ---- back-to-back SET / CLR / TGL ----
    wr(12'h000, 32'hF0F0_F0F0); expect_out(32'hF0F0_F0F0, "OUT");
    wr(12'h018, 32'h0000_FFFF); expect_out(32'hF0F0_FFFF, "SET");
    wr(12'h01C, 32'h00FF_00FF); expect_out(32'hF000_FF00, "CLR");
    wr(12'h020, 32'hFFFF_0000); expect_out(32'h0FFF_FF00, "TGL");
    wr(12'h020, 32'hFFFF_0000); expect_out(32'hF000_FF00, "TGL twice");
    wr(12'h018, 32'h0000_0001); wr(12'h01C, 32'h0000_0001); expect_out(32'hF000_FF00, "SET then CLR same bit");
    wr(12'h01C, 32'h0000_0100); wr(12'h018, 32'h0000_0100); expect_out(32'hF000_FF00, "CLR then SET same bit");
    wr(12'h020, 32'h8000_0001); wr(12'h018, 32'h8000_0001); expect_out(32'hF000_FF01, "TGL then SET");
    wr(12'h018, 32'h0); wr(12'h01C, 32'h0); wr(12'h020, 32'h0); expect_out(32'hF000_FF01, "zero masks");
    chk(12'h018, 0, "OUT_SET reads 0"); chk(12'h01C, 0, "OUT_CLR reads 0"); chk(12'h020, 0, "OUT_TGL reads 0");
    chk(12'h000, 32'hF000_FF01, "OUT readback");
    // OUT_SET update timing: gpio_out must change exactly at the access edge
    psel = 1; penable = 0; pwrite = 1; paddr = 12'h018; pwdata = 32'h0F00_0000;
    @(posedge clk); #1 expect_out(32'hF000_FF01, "SET at setup edge"); penable = 1;
    @(posedge clk); #1 expect_out(32'hFF00_FF01, "SET at access edge"); psel = 0; penable = 0;
    // writes to IN (RO) and unmapped / aliased offsets
    wr(12'h008, 32'h1234_5678); chk(12'h008, gpio_in, "IN after write");
    wr(12'h800, 32'h0); wr(12'h818, 32'hFFFF_FFFF); wr(12'h024, 32'hFFFF_FFFF); wr(12'hFFC, 32'h0);
    expect_out(32'hFF00_FF01, "aliased writes");
    chk(12'h800, 0, "alias 0x800"); chk(12'h024, 0, "unmapped 0x24"); chk(12'hFFC, 0, "unmapped 0xFFC");
    chk(12'h002, 32'hFF00_FF01, "paddr[1:0] ignored");

    // ---- edge IRQ vs W1C clear ----
    wr(12'h000, 32'h0); wr(12'h00C, 32'h0000_000F); wr(12'h010, 32'h0000_0000);
    gpio_in = 0; idle(4); wr(12'h014, '1); chk(12'h014, 0, "IRQ clean");
    for (int k = 0; k < 3; k++) begin
      // pend bit0 set by a first rising edge, input back low (no FALL_IE)
      gpio_in[0] = 1; idle(4); gpio_in[0] = 0; idle(4);
      chk(12'h014, 32'h1, "first edge pending");
      chk(12'h014, 32'h1, "read does not clear");
      // second rising edge at P0+1: latched at P3. Clear completes at P(2+k).
      gpio_in[0] = 1;
      idle(k);
      wr(12'h014, 32'h1);
      // k = 0: cleared at P2, set again at P3 -> 1 ; k = 1: same cycle, edge wins -> 1 ; k = 2: set P3, cleared P4 -> 0
      idle(1);
      chk(12'h014, (k == 2) ? 32'h0 : 32'h1, $sformatf("edge vs clear k=%0d", k));
      if (irq !== (k != 2)) begin $error("irq k=%0d: %b", k, irq); errors++; end
      wr(12'h014, '1); gpio_in[0] = 0; idle(4); wr(12'h014, '1);
    end
    // clear bit 0 while bit 1 gets an edge in the same cycle
    gpio_in[0] = 1; idle(4); chk(12'h014, 32'h1, "bit0 pend");
    gpio_in[1] = 1; idle(1); wr(12'h014, 32'h1);             // completes at P3 of bit1's edge
    chk(12'h014, 32'h2, "bit0 cleared, bit1 set same cycle");
    wr(12'h014, 32'h2); chk(12'h014, 32'h0, "all clear"); if (irq) begin $error("irq stuck"); errors++; end
    // 1-cycle pulse on bit 2 with both edges enabled
    wr(12'h010, 32'h0000_0004); gpio_in[2] = 0; idle(4); wr(12'h014, '1);
    @(negedge clk) gpio_in[2] = 1; @(negedge clk) gpio_in[2] = 0;
    idle(5);
    chk(12'h014, 32'h4, "1-cycle pulse: pend bit 2");
    wr(12'h014, 32'h4);
    // enable after the edge: nothing latched
    wr(12'h00C, 32'h0); gpio_in[3] = 1; idle(5); wr(12'h00C, 32'hF); idle(3);
    chk(12'h014, 32'h0, "IE enabled after the edge");
    // falling edge only on bit 3 via FALL_IE
    wr(12'h010, 32'h8); gpio_in[3] = 0; idle(4); chk(12'h014, 32'h8, "falling edge bit 3");
    // disabled IE does not clear a pending bit
    wr(12'h010, 32'h0); chk(12'h014, 32'h8, "pending survives IE clear");
    if (!irq) begin $error("irq should be 1"); errors++; end
    wr(12'h014, 32'h8);
    @(negedge clk); if (irq) begin $error("irq should be 0"); errors++; end

    if (errors == 0) $display("PASS tb_dig_gpio_corners");
    else $display("FAIL tb_dig_gpio_corners: %0d errors", errors);
    $finish;
  end
endmodule
