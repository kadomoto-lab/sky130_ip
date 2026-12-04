`timescale 1ns/1ps
// tb_dig_timer_corners: independent corner-case check of dig_apb_timer.
//   - exact prescaler tick timing after EN, prescale change while running
//   - compare / auto-reload period, match every cycle with CMP = 0
//   - free-run (AR = 0, "one-shot" use): exactly one match, count continues
//   - STATUS W1C racing with a match in the same cycle (match wins)
//   - writes only in ACCESS (SETUP edge must not change CTRL)
//   - PWM 0 %, 100 % (duty = period + 1 and duty >> period), duty = period,
//     period 0, prescaled PWM, channel / timer disable
//   - glitch-free period and duty changes (new values only at the PWM period
//     boundary: run lengths of the output never take intermediate values)
module tb_dig_timer_corners;
  logic clk = 0, rst_n = 0, psel = 0, penable = 0, pwrite = 0;
  logic [11:0] paddr = 0;
  logic [31:0] pwdata = 0, prdata;
  logic pready, pslverr, irq;
  logic [3:0] pwm_out;
  int errors = 0, cyc = 0;
  always #5 clk = ~clk;
  always @(posedge clk) cyc <= cyc + 1;
  dig_apb_timer #(.NPWM(4)) dut (.*);

  task automatic apb(input logic w, input logic [11:0] a, input logic [31:0] d, output logic [31:0] q);
    psel = 1; penable = 0; pwrite = w; paddr = a; pwdata = d;
    @(posedge clk); #1 penable = 1;
    forever begin @(negedge clk); if (pready) break; end
    q = prdata;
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

  // run-length recorder for pwm_out[ch] (sampled at negedge)
  int runs_v [$]; int runs_l [$];
  int rl_ch = 2; logic rl_on = 0; logic rl_prev; int rl_len;
  always @(negedge clk) if (rl_on) begin
    if (pwm_out[rl_ch] === rl_prev) rl_len++;
    else begin runs_v.push_back(int'(rl_prev)); runs_l.push_back(rl_len); rl_prev = pwm_out[rl_ch]; rl_len = 1; end
  end
  task automatic rl_start(input int ch);
    runs_v.delete(); runs_l.delete(); rl_ch = ch; rl_prev = pwm_out[ch]; rl_len = 0; rl_on = 1;
  endtask

  task automatic measure(input int n, output int hi [4]);
    for (int i = 0; i < 4; i++) hi[i] = 0;
    repeat (n) begin @(negedge clk); for (int i = 0; i < 4; i++) if (pwm_out[i]) hi[i]++; end
  endtask

  initial begin
    logic [31:0] q; int t0, hi [4], m0, n_match;
    $dumpfile("wave.vcd"); $dumpvars(0, tb_dig_timer_corners);
    #22 rst_n = 1;
    @(posedge clk); #1;

    // ---- writes only in ACCESS ----
    psel = 1; penable = 0; pwrite = 1; paddr = 12'h000; pwdata = 32'h1;
    @(posedge clk); #1;
    if (dut.ctrl[0] !== 1'b0) begin $error("CTRL written at SETUP edge"); errors++; end
    penable = 1; pwdata = 32'h1;
    @(posedge clk); #1 psel = 0; penable = 0;
    if (dut.ctrl[0] !== 1'b1) begin $error("CTRL not written at ACCESS edge"); errors++; end
    wr(12'h000, 32'h8);                       // CLR (and EN = 0)
    chk(12'h00C, 0, "count after CLR");

    // ---- prescaler: exact tick timing ----
    wr(12'h004, 32'd3); wr(12'h008, 32'hFFFF_FFFF);
    wr(12'h000, 32'h1);                       // EN completes at edge E0; now E0 + 1 ns
    t0 = cyc;                                  // cyc already counted E0
    for (int n = 1; n <= 40; n++) begin
      @(posedge clk); #1;
      if (dut.count !== 32'((cyc - t0) / 4)) begin
        $error("prescale 3: count %0d at +%0d exp %0d", dut.count, cyc - t0, (cyc - t0) / 4); errors++;
      end
    end
    // prescale lowered below the running prescaler value: must tick next cycle, then every 2
    wr(12'h004, 32'd1);
    wr(12'h000, 32'h0); wr(12'h000, 32'h8); wr(12'h000, 32'h1); t0 = cyc;
    for (int n = 1; n <= 20; n++) begin
      @(posedge clk); #1;
      if (dut.count !== 32'((cyc - t0) / 2)) begin $error("prescale 1: count %0d exp %0d", dut.count, (cyc - t0) / 2); errors++; end
    end

    // ---- compare / auto reload, exact match period ----
    wr(12'h000, 32'h8); wr(12'h004, 32'd0); wr(12'h008, 32'd4); wr(12'h010, 32'h1);
    wr(12'h000, 32'h7); t0 = cyc;              // EN | AR | IRQ_EN
    n_match = 0; m0 = -1;
    for (int n = 1; n <= 51; n++) begin
      @(negedge clk);
      if (dut.match) begin
        if (m0 >= 0 && (cyc - m0) != 5) begin $error("AR: match spacing %0d exp 5", cyc - m0); errors++; end
        if (m0 < 0 && (cyc - t0) != 5) begin $error("AR: first match at +%0d exp +5", cyc - t0); errors++; end
        m0 = cyc; n_match++;
      end
      if (dut.count > 4) begin $error("AR: count %0d > cmp", dut.count); errors++; end
    end
    if (n_match != 10) begin $error("AR: %0d matches in 50 cycles exp 10", n_match); errors++; end
    if (!irq) begin $error("irq missing"); errors++; end
    // W1C in the same cycle as a match: match must win
    forever begin @(negedge clk); if (dut.match) break; end   // in match cycle M
    @(posedge clk); #1; idle(3);               // now in cycle M+4: setup, access M+5 (next match)
    wr(12'h010, 32'h1);
    if (dut.st_match !== 1'b1) begin $error("W1C same cycle as match: STATUS cleared (match lost)"); errors++; end
    // W1C one cycle after a match: cleared until the next match
    forever begin @(negedge clk); if (dut.match) break; end
    wr(12'h010, 32'h1);                        // setup M+1, access M+2
    chk(12'h010, 32'h0, "STATUS after W1C");    // read in M+3..M+4
    if (irq) begin $error("irq after W1C"); errors++; end
    wr(12'h010, 32'h0); chk(12'h010, 32'h1, "STATUS set again; W1C with 0 no effect");
    // CMP = 0 with AR: match every tick, count stays 0
    wr(12'h008, 32'd0); wr(12'h000, 32'hF); idle(3);
    n_match = 0;
    repeat (20) begin @(negedge clk); if (dut.match) n_match++; if (dut.count != 0) begin $error("cmp 0: count %0d", dut.count); errors++; end end
    if (n_match != 20) begin $error("cmp 0: %0d matches in 20 exp 20", n_match); errors++; end

    // ---- free run / one-shot use: AR = 0 ----
    wr(12'h000, 32'h0); wr(12'h008, 32'd6); wr(12'h000, 32'h8); wr(12'h010, 32'h1);
    wr(12'h000, 32'h5);                        // EN | IRQ_EN, no AR
    n_match = 0;
    repeat (60) begin @(negedge clk); if (dut.match) n_match++; end
    if (n_match != 1) begin $error("AR=0: %0d matches exp 1", n_match); errors++; end
    if (dut.count < 32'd50) begin $error("AR=0: count %0d should keep running", dut.count); errors++; end
    if (!irq) begin $error("AR=0: irq missing"); errors++; end
    wr(12'h010, 32'h1);
    if (irq) begin $error("AR=0: irq after W1C"); errors++; end
    wr(12'h000, 32'h0);

    // ---- PWM duty corners, prescale 0, period 9 (10 ticks) ----
    wr(12'h004, 32'd0); wr(12'h018, 32'd9);
    wr(12'h020, 32'd0); wr(12'h024, 32'd10); wr(12'h028, 32'd9); wr(12'h02C, 32'hFFFF);
    wr(12'h014, 32'hF); wr(12'h000, 32'h1);
    idle(25);
    measure(100, hi);
    if (hi[0] != 0)   begin $error("PWM 0%%: high %0d / 100", hi[0]); errors++; end
    if (hi[1] != 100) begin $error("PWM duty = period + 1: high %0d / 100 exp 100", hi[1]); errors++; end
    if (hi[2] != 90)  begin $error("PWM duty = period: high %0d / 100 exp 90", hi[2]); errors++; end
    if (hi[3] != 100) begin $error("PWM duty >> period: high %0d / 100 exp 100", hi[3]); errors++; end
    // channel disable: output 0 from the next cycle
    wr(12'h014, 32'hD); @(posedge clk); @(negedge clk);
    if (pwm_out[1] !== 1'b0) begin $error("disabled channel still high"); errors++; end
    wr(12'h014, 32'hF);
    // period 0: duty 0 -> low, duty >= 1 -> high
    wr(12'h018, 32'd0); idle(25); measure(30, hi);
    if (hi[0] != 0 || hi[1] != 30 || hi[2] != 30 || hi[3] != 30) begin
      $error("period 0: highs %0d %0d %0d %0d exp 0 30 30 30", hi[0], hi[1], hi[2], hi[3]); errors++;
    end

    // ---- glitch-free period change: ch2 duty 3, period 9 -> 4 ----
    wr(12'h028, 32'd3); wr(12'h018, 32'd9); idle(40);
    rl_start(2); idle(45);
    wr(12'h018, 32'd4);
    idle(60); rl_on = 0;
    begin
      automatic int phase = 0; // 0: old period lows (7), 1: new (2)
      for (int i = 1; i < runs_l.size(); i++) begin
        if (runs_v[i] == 1 && runs_l[i] != 3) begin $error("period change: high run %0d exp 3", runs_l[i]); errors++; end
        if (runs_v[i] == 0) begin
          if (phase == 0 && runs_l[i] == 2) phase = 1;
          else if (!((phase == 0 && runs_l[i] == 7) || (phase == 1 && runs_l[i] == 2))) begin
            $error("period change: low run %0d (phase %0d) - glitch", runs_l[i], phase); errors++;
          end
        end
      end
      if (phase != 1) begin $error("period change never took effect"); errors++; end
    end
    // ---- glitch-free duty change: ch2 duty 3 -> 1 at period 4 ----
    rl_start(2); idle(23);
    wr(12'h028, 32'd1);
    idle(40); rl_on = 0;
    begin
      automatic int phase = 0;
      for (int i = 1; i < runs_l.size(); i++) begin
        if (runs_v[i] == 1) begin
          if (phase == 0 && runs_l[i] == 1) phase = 1;
          else if (!((phase == 0 && runs_l[i] == 3) || (phase == 1 && runs_l[i] == 1))) begin
            $error("duty change: high run %0d - glitch", runs_l[i]); errors++;
          end
        end else begin
          if (!((phase == 0 && runs_l[i] == 2) || (phase == 1 && runs_l[i] == 4))) begin
            $error("duty change: low run %0d - glitch", runs_l[i]); errors++;
          end
        end
      end
      if (phase != 1) begin $error("duty change never took effect"); errors++; end
    end
    // ---- duty > new period after a period decrease -> 100 % ----
    wr(12'h028, 32'd8); wr(12'h018, 32'd9); idle(30);
    wr(12'h018, 32'd5); idle(30); measure(60, hi);
    if (hi[2] != 60) begin $error("duty 8 > period 5: high %0d / 60", hi[2]); errors++; end
    // ---- prescaled PWM: presc 2, period 3, duty 1 -> 3 of 12 cycles ----
    wr(12'h004, 32'd2); wr(12'h018, 32'd3); wr(12'h028, 32'd1); wr(12'h000, 32'h9); idle(30); measure(120, hi);
    if (hi[2] != 30) begin $error("prescaled PWM: high %0d / 120 exp 30", hi[2]); errors++; end
    // ---- timer disable: all PWM low ----
    wr(12'h000, 32'h0); @(posedge clk); @(negedge clk);
    if (pwm_out !== 4'h0) begin $error("PWM not low with EN = 0: %b", pwm_out); errors++; end

    // ---- CMP lowered below COUNT with auto reload: reload on the next tick (count >= cmp) ----
    wr(12'h004, 32'd0); wr(12'h008, 32'd1000); wr(12'h000, 32'hB); idle(50);
    if (dut.count < 32'd40) begin $error("COUNT %0d before CMP lowering, exp > 40", dut.count); errors++; end
    wr(12'h010, 32'h1);                          // clear STATUS.MATCH
    wr(12'h008, 32'd10); @(posedge clk); @(negedge clk);
    if (dut.count > 32'd10) begin $error("CMP lowered below COUNT (AR=1): COUNT %0d did not reload", dut.count); errors++; end
    idle(20);
    if (dut.count > 32'd10) begin $error("AR=1 after CMP lowering: COUNT %0d > CMP", dut.count); errors++; end
    apb(0, 12'h010, 0, q);
    if (!q[0]) begin $error("no STATUS.MATCH after CMP lowered below COUNT (AR=1)"); errors++; end
    wr(12'h000, 32'h0);

    if (errors == 0) $display("PASS tb_dig_timer_corners");
    else $display("FAIL tb_dig_timer_corners: %0d errors", errors);
    $finish;
  end
endmodule
