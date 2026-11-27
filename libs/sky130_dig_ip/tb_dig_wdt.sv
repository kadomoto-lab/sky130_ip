`timescale 1ns/1ps
module tb_dig_wdt;
  logic clk = 0, rst_n = 0, en = 0, rst_en = 1, kick = 0;
  logic [31:0] load = 50, warn = 10, count;
  logic warn_pulse, timeout, wdt_rst;
  int errors = 0, nwarn = 0, ntmo = 0, rst_len = 0;
  always #5 clk = ~clk;
  dig_wdt #(.RST_CYCLES(8)) dut (.*);
  always @(posedge clk) begin if (warn_pulse) nwarn++; if (timeout) ntmo++; if (wdt_rst) rst_len++; end
  initial begin
    $dumpfile("wave.vcd"); $dumpvars(0, tb_dig_wdt);
    #22 rst_n = 1;
    repeat (100) @(negedge clk);
    if (ntmo != 0) begin $error("timeout while disabled"); errors++; end
    en = 1;
    // kick every 40 cycles: no timeout
    for (int i = 0; i < 10; i++) begin repeat (44) @(negedge clk); kick = 1; @(negedge clk); kick = 0; end
    if (ntmo != 0 || nwarn != 10) begin $error("kicked: tmo=%0d warn=%0d", ntmo, nwarn); errors++; end
    // stop kicking: timeout exactly load+1 cycles after the last kick
    for (int i = 0; i < 50; i++) begin @(negedge clk); if (timeout) begin $error("timeout too early %0d", i); errors++; end end
    @(negedge clk);
    if (!timeout) begin $error("no timeout at load+1"); errors++; end
    repeat (20) @(negedge clk);
    if (rst_len != 8) begin $error("wdt_rst length %0d exp 8", rst_len); errors++; end
    if (nwarn != 11) begin $error("warn count %0d", nwarn); errors++; end
    rst_en = 0; rst_len = 0; repeat (60) @(negedge clk);
    if (rst_len != 0 || ntmo != 2) begin $error("rst_en=0: rst=%0d tmo=%0d", rst_len, ntmo); errors++; end
    if (errors == 0) $display("PASS tb_dig_wdt");
    $finish;
  end
endmodule
