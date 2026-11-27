`timescale 1ns/1ps
// tb_dig_wdt_corners: independent corner-case check of dig_apb_wdt (and the
// dig_wdt core with RST_CYCLES = 1 / 3).
//   - reset values, writes only in ACCESS
//   - exact expiry LOAD + 1 cycles after a kick, exact warning time, warning
//     irq gating with WARN_IRQ_EN, STATUS W1C per bit, reads without side effect
//   - wdt_rst pulse width = RST_CYCLES exactly, repeated expiry, RST_EN = 0
//   - bad kick key: BADKICK, no reload; kick key written to other registers
//   - kick in the very cycle the counter would expire
//   - lock: CTRL / LOAD / WARN ignored, KICK / STATUS still work, wrong
//     unlock key keeps it locked, right key unlocks
module tb_dig_wdt_corners;
  logic clk = 0, rst_n = 0, psel = 0, penable = 0, pwrite = 0;
  logic [11:0] paddr = 0;
  logic [31:0] pwdata = 0, prdata;
  logic pready, pslverr, irq, wdt_rst;
  int errors = 0, cyc = 0;
  always #5 clk = ~clk;
  always @(posedge clk) cyc <= cyc + 1;
  dig_apb_wdt #(.RST_CYCLES(16)) dut (.*);

  localparam logic [31:0] KEY = 32'h5A5A_A5A5, UNLOCK = 32'h1ACC_E551;

  // reset pulse monitor
  int rst_rise [$]; int rst_width [$]; int rlen = 0; logic rprev = 0;
  int irq_rise = -1; logic iprev = 0;
  always @(negedge clk) begin
    if (wdt_rst && !rprev) rst_rise.push_back(cyc);
    if (wdt_rst) rlen++;
    if (!wdt_rst && rprev) begin rst_width.push_back(rlen); rlen = 0; end
    rprev = wdt_rst;
    if (irq && !iprev) irq_rise = cyc;
    iprev = irq;
  end

  task automatic apb(input logic w, input logic [11:0] a, input logic [31:0] d, output logic [31:0] q);
    psel = 1; penable = 0; pwrite = w; paddr = a; pwdata = d;
    @(posedge clk); #1 penable = 1;
    forever begin @(negedge clk); if (pready) break; end
    q = prdata;
    if (pslverr) begin $error("pslverr %h", a); errors++; end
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

  // ---- core with short reset pulses ----
  logic c_en = 0, c_kick = 0; logic [31:0] c_count1, c_count3; logic c_w1, c_t1, c_r1, c_w3, c_t3, c_r3;
  dig_wdt #(.RST_CYCLES(1)) u_c1 (.clk, .rst_n, .en(c_en), .rst_en(1'b1), .load(32'd5), .warn(32'd2), .kick(c_kick),
      .count(c_count1), .warn_pulse(c_w1), .timeout(c_t1), .wdt_rst(c_r1));
  dig_wdt #(.RST_CYCLES(3)) u_c3 (.clk, .rst_n, .en(c_en), .rst_en(1'b1), .load(32'd5), .warn(32'd2), .kick(c_kick),
      .count(c_count3), .warn_pulse(c_w3), .timeout(c_t3), .wdt_rst(c_r3));
  int w1 = 0, w3 = 0, n1 = 0, n3 = 0, nt = 0, nw = 0; logic p1 = 0, p3 = 0;
  logic c_mon = 0;
  always @(negedge clk) if (c_mon) begin
    if (c_r1) w1++; if (c_r3) w3++;
    if (c_r1 && !p1) n1++; if (c_r3 && !p3) n3++;
    if (c_t1) nt++; if (c_w1) nw++;
    p1 = c_r1; p3 = c_r3;
  end

  initial begin
    int tk;
    $dumpfile("wave.vcd"); $dumpvars(0, tb_dig_wdt_corners);
    #22 rst_n = 1;
    @(posedge clk); #1;
    chk(12'h000, 0, "reset CTRL"); chk(12'h004, 32'hFFFF_FFFF, "reset LOAD"); chk(12'h008, 0, "reset WARN");
    chk(12'h010, 32'hFFFF_FFFF, "reset COUNT"); chk(12'h014, 0, "reset STATUS"); chk(12'h018, 0, "reset LOCK");

    // ---- writes only in ACCESS ----
    psel = 1; penable = 0; pwrite = 1; paddr = 12'h004; pwdata = 32'd20;
    @(posedge clk); #1;
    if (dut.load !== 32'hFFFF_FFFF) begin $error("LOAD written at SETUP edge"); errors++; end
    penable = 1; @(posedge clk); #1 psel = 0; penable = 0;
    if (dut.load !== 32'd20) begin $error("LOAD not written at ACCESS edge"); errors++; end
    // KICK / STATUS / COUNT read back
    chk(12'h00C, 0, "KICK reads 0");
    wr(12'h010, 32'h0); chk(12'h010, 32'd20, "COUNT is RO, = LOAD while disabled");

    // ---- exact expiry / warning timing, RST pulse width ----
    wr(12'h008, 32'd5);
    wr(12'h000, 32'h7);                        // EN | WARN_IRQ_EN | RST_EN
    wr(12'h00C, KEY); tk = cyc;                // kick completes at edge tk
    irq_rise = -1; rst_rise.delete(); rst_width.delete();
    idle(60);                                  // 2 expiries (every 21 cycles)
    if (irq_rise != tk + 20 - 5 + 2) begin $error("warn irq at +%0d exp +17", irq_rise - tk); errors++; end
    if (rst_rise.size() < 2) begin $error("expected 2 expiries, got %0d", rst_rise.size()); errors++; end
    else begin
      if (rst_rise[0] != tk + 21) begin $error("1st expiry at +%0d exp +21 (LOAD+1)", rst_rise[0] - tk); errors++; end
      if (rst_rise[1] - rst_rise[0] != 21) begin $error("expiry period %0d exp 21", rst_rise[1] - rst_rise[0]); errors++; end
    end
    foreach (rst_width[i]) if (rst_width[i] != 16) begin $error("wdt_rst width %0d exp 16", rst_width[i]); errors++; end
    if (rst_width.size() < 2) begin $error("only %0d complete reset pulses", rst_width.size()); errors++; end
    chk(12'h014, 32'h3, "STATUS WARN|TIMEOUT");
    chk(12'h014, 32'h3, "STATUS read has no side effect");
    // keep kicking -> no expiry
    wr(12'h014, 32'h3); idle(20);
    while (wdt_rst) idle(1);
    wr(12'h00C, KEY); wr(12'h00C, KEY);
    rst_rise.delete();
    wr(12'h014, 32'h3);
    for (int i = 0; i < 12; i++) begin idle(8); wr(12'h00C, KEY); end
    if (rst_rise.size() != 0) begin $error("expired while kicked"); errors++; end
    chk(12'h014, 32'h0, "no WARN/TIMEOUT while kicked");
    // W1C single bits
    wr(12'h00C, 32'h0);                        // bad kick -> BADKICK
    chk(12'h014, 32'h4, "BADKICK");
    wr(12'h014, 32'h3); chk(12'h014, 32'h4, "W1C of other bits leaves BADKICK");
    wr(12'h014, 32'h4); chk(12'h014, 32'h0, "W1C BADKICK");
    // ---- bad kick does not reload ----
    wr(12'h00C, KEY); tk = cyc; rst_rise.delete();
    idle(6);
    wr(12'h00C, KEY ^ 32'h1);                  // near miss
    wr(12'h00C, KEY << 1);
    idle(20);
    if (rst_rise.size() == 0 || rst_rise[0] != tk + 21) begin
      $error("bad kicks reloaded the counter (expiry %0d, exp +21)", rst_rise.size() ? rst_rise[0] - tk : -1); errors++;
    end
    chk(12'h014, 32'h7, "STATUS after bad kicks");
    wr(12'h014, 32'h7);
    while (wdt_rst) idle(1);
    // ---- warning irq gating ----
    wr(12'h000, 32'h5); wr(12'h00C, KEY); idle(25);
    if (irq) begin $error("irq with WARN_IRQ_EN = 0"); errors++; end
    chk(12'h014, 32'h3, "WARN status set even with irq disabled");
    wr(12'h000, 32'h7);
    if (!irq) begin $error("irq after enabling WARN_IRQ_EN with pending WARN"); errors++; end
    wr(12'h014, 32'h1); if (irq) begin $error("irq after W1C WARN"); errors++; end
    wr(12'h014, 32'h7);
    while (wdt_rst) idle(1);
    // ---- kick in the cycle the counter is 0 ----
    wr(12'h00C, KEY); tk = cyc;                 // count = 20 at tk, 0 at tk+20, expiry at edge tk+21
    rst_rise.delete();
    idle(19);                                   // now in cycle tk+19 .. tk+20: setup
    wr(12'h00C, KEY);                           // access in cycle with count 0, completes at edge tk+21
    if (cyc != tk + 21) begin $error("tb: kick alignment %0d", cyc - tk); errors++; end
    idle(5);
    if (rst_rise.size() != 0) begin $error("expired despite kick in the count = 0 cycle"); errors++; end
    chk(12'h014, 32'h1, "only WARN after last-moment kick");
    wr(12'h014, 32'h7);
    // ---- RST_EN = 0: TIMEOUT status, no reset ----
    wr(12'h000, 32'h1); wr(12'h00C, KEY); rst_rise.delete(); idle(30);
    if (rst_rise.size() != 0) begin $error("wdt_rst with RST_EN = 0"); errors++; end
    chk(12'h014, 32'h3, "TIMEOUT without RST_EN");
    wr(12'h014, 32'h7);

    // ---- lock ----
    wr(12'h000, 32'h7); wr(12'h004, 32'd40); wr(12'h008, 32'd10);
    wr(12'h018, 32'h0);                         // lock
    chk(12'h018, 32'h1, "locked");
    wr(12'h000, 32'h0); wr(12'h004, 32'd3); wr(12'h008, 32'd1);
    chk(12'h000, 32'h7, "CTRL locked"); chk(12'h004, 32'd40, "LOAD locked"); chk(12'h008, 32'd10, "WARN locked");
    wr(12'h018, UNLOCK ^ 32'h8000_0000);        // wrong unlock key
    chk(12'h018, 32'h1, "still locked after wrong key");
    wr(12'h000, 32'h0); chk(12'h000, 32'h7, "CTRL still locked");
    wr(12'h004, UNLOCK); chk(12'h004, 32'd40, "unlock key to LOAD while locked");
    chk(12'h018, 32'h1, "unlock key to LOAD does not unlock");
    // KICK and STATUS work while locked
    wr(12'h00C, KEY); rst_rise.delete();
    for (int i = 0; i < 8; i++) begin idle(20); wr(12'h00C, KEY); end
    if (rst_rise.size() != 0) begin $error("expired while kicked (locked)"); errors++; end
    wr(12'h014, 32'h7); chk(12'h014, 32'h0, "W1C while locked");
    wr(12'h00C, 32'h1); chk(12'h014, 32'h4, "BADKICK while locked");
    // the kick key written to LOCK must lock, not unlock
    wr(12'h018, KEY); chk(12'h018, 32'h1, "KICK key to LOCK");
    // unlock
    wr(12'h018, UNLOCK); chk(12'h018, 32'h0, "unlocked");
    wr(12'h000, 32'h0); chk(12'h000, 32'h0, "CTRL writable after unlock");
    chk(12'h010, 32'd40, "COUNT = LOAD after disable");
    rst_rise.delete(); idle(100);
    if (rst_rise.size() != 0) begin $error("expiry while disabled"); errors++; end
    // kick key written to the CTRL address while unlocked is a CTRL write (bits 2:0 = 5)
    wr(12'h000, KEY); chk(12'h000, KEY & 32'h7, "CTRL = key[2:0]");
    wr(12'h000, 32'h0);

    // ---- core pulse width for RST_CYCLES = 1 / 3 (load 5: expiry every 6) ----
    @(negedge clk) begin c_en = 1; c_mon = 1; end
    repeat (62) @(negedge clk);
    c_en = 0;
    repeat (10) @(negedge clk);
    c_mon = 0;
    if (n1 != 10 || w1 != 10) begin $error("RST_CYCLES=1: %0d pulses, %0d high cycles (exp 10 / 10)", n1, w1); errors++; end
    if (n3 != 10 || w3 != 30) begin $error("RST_CYCLES=3: %0d pulses, %0d high cycles (exp 10 / 30)", n3, w3); errors++; end
    if (nt != 10 || nw != 10) begin $error("core: %0d timeouts %0d warns (exp 10 / 10)", nt, nw); errors++; end

    if (errors == 0) $display("PASS tb_dig_wdt_corners");
    else $display("FAIL tb_dig_wdt_corners: %0d errors", errors);
    $finish;
  end
endmodule
