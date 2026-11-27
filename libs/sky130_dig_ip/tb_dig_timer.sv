`timescale 1ns/1ps
module tb_dig_timer;
  logic clk = 0, rst_n = 0, en = 0, clr = 0, ar = 0;
  logic [15:0] prescale = 0, period = 0;
  logic [31:0] cmp = 0, count;
  logic match;
  logic [2:0] pwm_en = 0, pwm_out;
  logic [47:0] duty = 0;
  int errors = 0;
  always #5 clk = ~clk;
  dig_timer #(.NPWM(3)) dut (.clk, .rst_n, .en, .clr, .prescale, .cmp, .auto_reload(ar), .count, .match,
                             .pwm_en, .pwm_period(period), .pwm_duty(duty), .pwm_out);

  // measure match interval in clk cycles
  task automatic match_period(input int presc, input int c, input int exp_cycles);
    int n;
    prescale = 16'(presc); cmp = 32'(c); ar = 1;
    @(negedge clk) clr = 1; @(negedge clk) clr = 0; en = 1;
    do @(negedge clk); while (!match);
    n = 0;
    do begin @(negedge clk); n++; end while (!match);
    if (n != exp_cycles) begin $error("presc=%0d cmp=%0d: match period %0d exp %0d", presc, c, n, exp_cycles); errors++; end
    en = 0;
  endtask

  // measure high count of each pwm channel over one PWM period (in clk)
  task automatic pwm_check(input int presc, input int per, input int d0, input int d1, input int d2);
    int hi [3]; int tot, eh;
    int dd [3];
    dd[0] = d0; dd[1] = d1; dd[2] = d2;
    prescale = 16'(presc); period = 16'(per); duty = {16'(d2), 16'(d1), 16'(d0)}; pwm_en = 3'b111;
    en = 0; @(negedge clk); en = 1;
    repeat (3 * (per + 1) * (presc + 1) + 5) @(negedge clk);
    tot = (per + 1) * (presc + 1);
    hi[0] = 0; hi[1] = 0; hi[2] = 0;
    for (int k = 0; k < tot; k++) begin
      @(negedge clk);
      for (int i = 0; i < 3; i++) if (pwm_out[i]) hi[i]++;
    end
    for (int i = 0; i < 3; i++) begin
      eh = ((dd[i] > per + 1) ? per + 1 : dd[i]) * (presc + 1);
      if (hi[i] != eh) begin $error("pwm ch%0d per=%0d duty=%0d presc=%0d: high %0d exp %0d", i, per, dd[i], presc, hi[i], eh); errors++; end
    end
    en = 0;
  endtask

  initial begin
    $dumpfile("wave.vcd"); $dumpvars(0, tb_dig_timer);
    #22 rst_n = 1;
    match_period(0, 9, 10);
    match_period(3, 4, 20);
    match_period(9, 0, 10);
    // free running (no auto reload): count passes cmp and continues
    prescale = 0; cmp = 5; ar = 0; @(negedge clk) clr = 1; @(negedge clk) clr = 0; en = 1;
    repeat (20) @(negedge clk); en = 0;
    if (count != 20) begin $error("free-run count %0d exp 20", count); errors++; end
    // hold while disabled
    repeat (5) @(negedge clk);
    if (count != 20) begin $error("count changed while disabled"); errors++; end
    pwm_check(0, 9, 3, 0, 10);
    pwm_check(1, 4, 5, 2, 100);
    pwm_check(0, 0, 1, 0, 1);
    // equal duties on all channels with prescaler
    pwm_check(2, 7, 4, 4, 4);
    if (errors == 0) $display("PASS tb_dig_timer");
    $finish;
  end
endmodule
