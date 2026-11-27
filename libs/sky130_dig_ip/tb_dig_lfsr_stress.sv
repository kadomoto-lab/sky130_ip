`timescale 1ns/1ps
// tb_dig_lfsr_stress: dig_lfsr generator and checker against the header (verifier vrf-cdc).
// Generator: every bit compared with a recurrence model of x^7+x^6+1 / x^15+x^14+1 / x^31+x^28+1
// (seed all ones), PRBS7 / PRBS15 period and ones count, gen_en hold, gen_init, gen_inv.
// Checker (loopback chk_in = gen_out ^ injected error), for every sel and both inversions:
//   - locks within N + 32 + 2 bits after start / sel change (N = register length)
//   - an isolated channel bit error gives exactly 3 chk_err pulses, lock kept, chk_err_cnt += 3
//   - errors only counted while locked, chk_clr clears the counter
//   - two errors closer than "32 good bits in between" -> lock lost (4th mismatch), then relock
//   - a second single error after a run of >= 32 good bits keeps the lock
//   - wrong chk_inv, wrong sel, constant 0 / 1 input -> never locks
//   - constant 0 / 1 after lock (dead link) -> lock drops, with chk_err pulses
//   - chk_err_cnt saturates at 0xFFFF (PRBS7, 21 900 isolated errors)
//   - chk_en = 0 stalls the checker (random gaps in gen_en = chk_en)
module tb_dig_lfsr_stress;
  logic clk = 0, rst_n = 0;
  always #5 clk = ~clk;
  logic [1:0] sel = 0;
  logic gen_en = 0, gen_init = 0, gen_inv = 0, gen_out;
  logic chk_en = 0, chk_inv = 0, chk_clr = 0, chk_err, chk_lock;
  logic [15:0] chk_err_cnt;
  logic flip = 0;           // error injection
  logic force_val = 0, force_en = 0;   // drive a constant instead of the PRBS
  logic chk_in;
  assign chk_in = force_en ? force_val : (gen_out ^ flip);

  dig_lfsr dut (.clk, .rst_n, .sel, .gen_en, .gen_init, .gen_inv, .gen_out,
                .chk_en, .chk_in, .chk_inv, .chk_clr, .chk_err, .chk_lock, .chk_err_cnt);

  int errors = 0;
  int nerr_pulses = 0;
  always @(posedge clk) if (rst_n && chk_err) nerr_pulses++;

  function automatic int tapa(input logic [1:0] s); return (s == 0) ? 7 : (s == 1) ? 15 : 31; endfunction
  function automatic int tapb(input logic [1:0] s); return (s == 0) ? 6 : (s == 1) ? 14 : 28; endfunction

  // generator reference: history h[0] = newest
  bit h [64];
  task automatic model_seed(); for (int i = 0; i < 64; i++) h[i] = 1; endtask
  function automatic bit model_next(input logic [1:0] s); return h[tapa(s)-1] ^ h[tapb(s)-1]; endfunction
  task automatic model_shift(input bit b); for (int i = 63; i > 0; i--) h[i] = h[i-1]; h[0] = b; endtask

  // one bit time: drive at negedge, the edge then shifts if en
  task automatic step(input bit en, input bit fl = 0);
    @(negedge clk); gen_en = en; chk_en = en; flip = fl;
  endtask
  task automatic restart(input logic [1:0] s, input bit inv);
    @(negedge clk); gen_en = 0; chk_en = 0; flip = 0; sel = s; gen_inv = inv; chk_inv = inv; gen_init = 1;
    @(negedge clk); gen_init = 0;
  endtask

  // generator check with the model, N bits, random gen_en gaps
  task automatic gen_check(input logic [1:0] s, input bit inv, input int n);
    int ones = 0, nb = 0;
    bit first [127];
    restart(s, inv);
    model_seed();
    while (nb < n) begin
      bit en;
      en = ($urandom_range(0, 7) != 0);
      @(negedge clk); gen_en = en; chk_en = 0;
      #1;
      if (gen_out !== (model_next(s) ^ inv)) begin
        $display("ERROR: gen sel %0d bit %0d: %b exp %b", s, nb, gen_out, model_next(s) ^ inv); errors++;
        return;
      end
      @(posedge clk);
      if (en) begin
        if (s != 2'd2 && s != 2'd3) begin
          if (nb < 127 && s == 0) first[nb] = gen_out;
          if (s == 0 && nb >= 127 && gen_out !== first[nb % 127]) begin
            $display("ERROR: PRBS7 period != 127 at bit %0d", nb); errors++; return;
          end
        end
        if (gen_out ^ inv) ones++;
        model_shift(model_next(s));
        nb++;
        if (s == 1 && nb == 32767 && ones != 16384) begin $display("ERROR: PRBS15 ones per period %0d", ones); errors++; end
        if (s == 0 && nb == 127 && ones != 64) begin $display("ERROR: PRBS7 ones per period %0d", ones); errors++; end
      end
    end
    gen_en = 0;
  endtask

  // loopback: run until locked, return bits used (-1 = timeout)
  task automatic run_until_lock(input int maxbits, output int used);
    used = -1;
    for (int i = 0; i < maxbits; i++) begin
      step(1);
      @(posedge clk); #1;
      if (chk_lock) begin used = i + 1; return; end
    end
  endtask
  // n enabled bits, with random disabled (chk_en = gen_en = 0) cycles in between
  task automatic run_bits(input int n, input int gap_prob = 0);
    int i = 0;
    while (i < n) begin
      bit en;
      en = (gap_prob == 0) ? 1'b1 : ($urandom_range(0, 99) >= gap_prob);
      step(en);
      if (en) i++;
    end
  endtask

  task automatic checker_suite(input logic [1:0] s, input bit inv);
    int used, c0, p0, len;
    len = tapa(s);
    restart(s, inv);
    // checker state is whatever the last test left: allow re-sync, then require lock
    run_until_lock(len + 32 + 2 + 64, used);
    if (used < 0) begin $display("ERROR: sel %0d inv %0d: no lock", s, inv); errors++; return; end
    run_bits(200, 30);
    if (!chk_lock) begin $display("ERROR: sel %0d: lock lost with chk_en gaps", s); errors++; end
    @(negedge clk); chk_clr = 1; @(negedge clk); chk_clr = 0;
    if (chk_err_cnt !== 0) begin $display("ERROR: chk_clr did not clear (%0d)", chk_err_cnt); errors++; end
    // isolated single errors
    for (int e = 0; e < 20; e++) begin
      c0 = chk_err_cnt; p0 = nerr_pulses;
      step(1, 1);
      run_bits(len + 40 + $urandom_range(0, 20), 10);
      step(0); step(0);
      if (nerr_pulses - p0 != 3) begin $display("ERROR: sel %0d: single error gave %0d chk_err pulses", s, nerr_pulses - p0); errors++; end
      if (chk_err_cnt - c0 != 3) begin $display("ERROR: sel %0d: single error counted %0d", s, chk_err_cnt - c0); errors++; end
      if (!chk_lock) begin $display("ERROR: sel %0d: lock lost on a single error", s); errors++; end
    end
    // two single errors closer than 32 good bits after the first error's last mismatch -> unlock
    step(1, 1); run_bits(len + 5); step(1, 1);
    run_bits(len + 2);
    if (chk_lock) begin $display("ERROR: sel %0d: still locked after two close errors", s); errors++; end
    c0 = chk_err_cnt;
    run_until_lock(len + 32 + 2 + 8, used);
    if (used < 0) begin $display("ERROR: sel %0d: no relock after burst", s); errors++; end
    // errors while unlocked are not counted: break lock with a burst, count stays
    for (int i = 0; i < 6; i++) step(1, 1);
    if (chk_lock) begin $display("ERROR: sel %0d: still locked after a 6-bit burst", s); errors++; end
    c0 = chk_err_cnt;
    @(negedge clk); gen_en = 0; chk_en = 0;
    for (int i = 0; i < 3; i++) step(1, 1);
    step(0);
    if (chk_err_cnt != c0) begin $display("ERROR: sel %0d: counted while unlocked (%0d -> %0d)", s, c0, chk_err_cnt); errors++; end
    run_until_lock(len + 32 + 2 + 8, used);
    if (used < 0) begin $display("ERROR: sel %0d: no relock after unlocked errors", s); errors++; end
  endtask

  // Directed: the single channel error that turns the checker window all-zero. The stream is a
  // valid PRBS segment computed by the model (backwards and forwards from the state "1 followed by
  // N-1 zeros"), fed through chk_in; the bit after the N-1 zeros (a 1) is flipped. A plain
  // self-synchronizing checker sees exactly 3 mismatches and keeps its lock.
  task automatic directed_critical(input logic [1:0] s);
    localparam int L = 400, P = 250;
    bit b [L];
    int a, bb, p0, c0;
    bit dropped;
    a = tapa(s); bb = tapb(s);
    for (int i = 0; i < L; i++) b[i] = 0;
    b[P - a] = 1;                                  // window b[P-a .. P-1] = 1, 0 ... 0
    for (int i = P - a - 1; i >= 0; i--) b[i] = b[i + a] ^ b[i + a - bb];
    for (int n = P; n < L; n++) b[n] = b[n - a] ^ b[n - bb];
    @(negedge clk); gen_en = 0; chk_en = 0; sel = s; chk_inv = 0; force_en = 1;
    for (int i = 0; i < L; i++) begin
      if (i == P) begin
        if (!chk_lock) begin $display("ERROR: directed sel %0d: not locked before the error", s); errors++; end
        p0 = nerr_pulses; c0 = chk_err_cnt; dropped = 0;
      end
      if (i > P && !chk_lock) dropped = 1;
      force_val = b[i] ^ (i == P);
      chk_en = 1;
      @(negedge clk);
    end
    chk_en = 0; force_en = 0;
    @(negedge clk); @(negedge clk);
    if (nerr_pulses - p0 != 3 || chk_err_cnt - c0 != 3 || dropped)
      begin $display("ERROR: directed sel %0d: one bit error after %0d zeros gave %0d chk_err pulses, counted %0d, lock lost %b (exp 3 / 3 / 0)",
                s, a - 1, nerr_pulses - p0, chk_err_cnt - c0, dropped); errors++; end
  endtask

  task automatic no_lock(input string what, input int n);
    int used;
    run_until_lock(n, used);
    if (used >= 0) begin $display("ERROR: locked on %s after %0d bits", what, used); errors++; end
  endtask

  initial begin
    $dumpfile("wave.vcd"); $dumpvars(0, tb_dig_lfsr_stress);
    #22 rst_n = 1;
    for (int k = 0; k < 3; k++) directed_critical(2'(k));
    gen_check(0, 0, 400);
    gen_check(0, 1, 300);
    gen_check(1, 0, 32767 + 50);
    gen_check(1, 1, 500);
    gen_check(2, 0, 5000);
    gen_check(3, 1, 3000);
    // checker from reset (lock time from a cleared checker)
    for (int s = 0; s < 3; s++) begin
      int used;
      @(negedge clk); rst_n = 0; @(negedge clk); rst_n = 1;
      restart(2'(s), 0);
      run_until_lock(tapa(2'(s)) + 32 + 2, used);
      if (used < 0) begin $display("ERROR: sel %0d: no lock within N+34 bits after reset", s); errors++; end
    end
    for (int s = 0; s < 4; s++) begin
      checker_suite(2'(s), 0);
      checker_suite(2'(s), 1);
    end
    // second single error after >= 32 good bits keeps lock (explicit, PRBS15)
    restart(1, 0); run_bits(200);
    step(1, 1); run_bits(15 + 33); step(1, 1); run_bits(60);
    if (!chk_lock) begin $display("ERROR: lock lost with two errors separated by 32 good bits"); errors++; end
    // never lock: wrong inversion, wrong sel, constants
    for (int s = 0; s < 3; s++) begin
      restart(2'(s), 0); @(negedge clk); chk_inv = 1;
      @(negedge clk); rst_n = 0; @(negedge clk); rst_n = 1;
      no_lock($sformatf("inverted PRBS sel %0d", s), 3000);
    end
    // constant line (dead link) at the checker, after chk_inv: received 0s and 1s, every sel
    for (int iv = 0; iv < 2; iv++)
      for (int v = 0; v < 2; v++)
        for (int s = 0; s < 3; s++) begin
          @(negedge clk); force_en = 1; force_val = 1'(v); chk_inv = 1'(iv); sel = 2'(s);
          rst_n = 0; @(negedge clk); rst_n = 1;
          no_lock($sformatf("constant chk_in=%0d chk_inv=%0d sel %0d", v, iv, s), 500);
        end
    chk_inv = 0;
    force_en = 0;
    // (vrf-cdc-fix) link dies while locked: a constant 0 or 1 must drop the lock within
    // 63 (dead-link zero run) + N + 8 bits, with chk_err pulses
    for (int v = 0; v < 2; v++)
      for (int s = 0; s < 3; s++) begin
        int used, p0, k;
        restart(2'(s), 0);
        run_until_lock(200, used);
        if (used < 0) begin $display("ERROR: dead-link sel %0d: no lock", s); errors++; end
        @(negedge clk); gen_en = 0; chk_en = 0;
        p0 = nerr_pulses; force_en = 1; force_val = 1'(v);
        for (k = 0; k < 63 + tapa(2'(s)) + 8; k++) begin
          @(negedge clk); chk_en = 1; @(posedge clk); #1;
          if (!chk_lock) break;
        end
        @(negedge clk); chk_en = 0; force_en = 0;
        if (chk_lock || nerr_pulses - p0 < 3)
          begin $display("ERROR: dead-link const %0d sel %0d: lock %b after %0d bits, %0d chk_err pulses", v, s, chk_lock, k, nerr_pulses - p0); errors++; end
      end
    // wrong sel: generate PRBS7 bits into a buffer, then feed them to a PRBS15 checker
    begin
      bit buf_ [2000];
      restart(0, 0);
      for (int i = 0; i < 2000; i++) begin @(negedge clk); gen_en = 1; chk_en = 0; #1 buf_[i] = gen_out; end
      @(negedge clk); gen_en = 0; sel = 1; rst_n = 0; @(negedge clk); rst_n = 1;
      force_en = 1;
      for (int i = 0; i < 2000; i++) begin
        @(negedge clk); force_val = buf_[i]; chk_en = 1;
        @(posedge clk); #1;
        if (chk_lock) begin $display("ERROR: PRBS15 checker locked on PRBS7 data"); errors++; break; end
      end
      force_en = 0; chk_en = 0;
    end
    // saturation of chk_err_cnt (PRBS7, isolated errors every 48 bits while locked)
    begin
      int used;
      restart(0, 0);
      run_until_lock(200, used);
      @(negedge clk); chk_clr = 1; @(negedge clk); chk_clr = 0;
      for (int e = 0; e < 21900; e++) begin
        step(1, 1); run_bits(47);
        if (!chk_lock) begin $display("ERROR: lock lost during saturation run at error %0d", e); errors++; break; end
      end
      step(0);
      if (chk_err_cnt !== 16'hFFFF) begin $display("ERROR: chk_err_cnt %h, expected saturation at FFFF", chk_err_cnt); errors++; end
    end
    if (errors == 0) $display("PASS tb_dig_lfsr_stress");
    else $error("FAIL tb_dig_lfsr_stress: %0d errors (see ERROR lines)", errors);
    $finish;
  end
endmodule
