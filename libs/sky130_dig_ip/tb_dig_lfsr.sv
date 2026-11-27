`timescale 1ns/1ps
// Generator period check against a software LFSR, then loopback into the
// checker (lock, injected errors, error count).
module tb_dig_lfsr;
  logic clk = 0, rst_n = 0;
  logic [1:0] sel = 0;
  logic gen_en = 0, gen_init = 0, gen_out;
  logic chk_en = 0, chk_clr = 0, flip = 0, chk_err, chk_lock;
  logic [15:0] chk_err_cnt;
  int errors = 0;
  always #5 clk = ~clk;
  dig_lfsr dut (.clk(clk), .rst_n(rst_n), .sel(sel), .gen_en(gen_en), .gen_init(gen_init), .gen_inv(1'b0),
                .gen_out(gen_out), .chk_en(chk_en), .chk_in(gen_out ^ flip), .chk_inv(1'b0), .chk_clr(chk_clr),
                .chk_err(chk_err), .chk_lock(chk_lock), .chk_err_cnt(chk_err_cnt));

  task automatic run_mode(input logic [1:0] m, input int n, input int t1, input int t2, input int period);
    logic [30:0] s;
    logic b;
    int first_ones;
    sel = m;
    @(negedge clk) gen_init = 1; @(negedge clk) gen_init = 0;
    s = '1; gen_en = 1;
    for (int i = 0; i < 3000; i++) begin
      b = s[t1-1] ^ s[t2-1];
      if (gen_out !== b) begin $error("mode %0d bit %0d: got %b exp %b", m, i, gen_out, b); errors++; break; end
      s = {s[29:0], b};
      @(negedge clk);
    end
    // period check for PRBS7 / PRBS15: state must return to all ones after 2^n-1
    if (period > 0) begin
      @(negedge clk) gen_init = 1; @(negedge clk) gen_init = 0;
      first_ones = -1;
      for (int i = 1; i <= period + 1; i++) begin
        @(negedge clk);
        if ((dut.gstate & ((31'd1 << n) - 1)) == ((31'd1 << n) - 1)) begin first_ones = i; break; end
      end
      if (first_ones != period) begin $error("mode %0d period %0d exp %0d", m, first_ones, period); errors++; end
    end
    gen_en = 0;
  endtask

  task automatic loopback(input logic [1:0] m);
    sel = m; gen_en = 1; chk_en = 1;
    @(negedge clk) chk_clr = 1; @(negedge clk) chk_clr = 0;
    repeat (100) @(negedge clk);
    if (!chk_lock) begin $error("mode %0d: checker not locked", m); errors++; end
    if (chk_err_cnt != 0) begin $error("mode %0d: errors while clean %0d", m, chk_err_cnt); errors++; end
    flip = 1; @(negedge clk); flip = 0;       // one bit error
    repeat (100) @(negedge clk);
    if (chk_err_cnt != 3) begin $error("mode %0d: one bit error counted %0d (exp 3)", m, chk_err_cnt); errors++; end
    if (!chk_lock) begin $error("mode %0d: lost lock after one error", m); errors++; end
    // garbage: lock must drop
    for (int i = 0; i < 64; i++) begin flip = 1'($urandom); @(negedge clk); end
    flip = 0;
    if (chk_lock && chk_err_cnt < 10) begin $error("mode %0d: no reaction to garbage", m); errors++; end
    repeat (100) @(negedge clk);
    if (!chk_lock) begin $error("mode %0d: no relock", m); errors++; end
    gen_en = 0; chk_en = 0;
  endtask

  initial begin
    $dumpfile("wave.vcd"); $dumpvars(0, tb_dig_lfsr);
    #22 rst_n = 1;
    run_mode(0, 7, 7, 6, 127);
    run_mode(1, 15, 15, 14, 32767);
    run_mode(2, 31, 31, 28, 0);
    loopback(0); loopback(1); loopback(2);
    // switch from PRBS31 to PRBS7 many times: generator must never get stuck
    for (int k = 0; k < 50; k++) begin
      sel = 2; gen_en = 1; repeat ($urandom_range(1, 200)) @(negedge clk);
      sel = 0; repeat (20) @(negedge clk);
      if ((dut.gstate & 31'h7F) == 0) begin $error("stuck at zero"); errors++; end
    end
    if (errors == 0) $display("PASS tb_dig_lfsr");
    $finish;
  end
endmodule
