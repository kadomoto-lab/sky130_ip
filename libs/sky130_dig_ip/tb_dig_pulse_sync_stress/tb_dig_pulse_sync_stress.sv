`timescale 1ns/1ps
// tb_dig_pulse_sync_stress: independent stress test of dig_pulse_sync (verifier vrf-cdc).
// For several unrelated, jittered clock pairs (fast->slow, slow->fast, near-equal, extreme):
//  A. handshake: the sender waits for src_busy = 0 -> no pulse may be lost, src_busy must clear
//     within 3 dst + 3 src cycles, every dst_pulse is exactly one dst cycle wide.
//  B. documented limit: pulses spaced >= 3 dst cycles + 1 src cycle (busy ignored) -> none lost.
//  C. closer than the limit (down to back-to-back src pulses): pulses may be lost, but
//       - never more dst pulses than src pulses (no duplicates / spurious pulses),
//       - lost pulses come in pairs (the toggle level ends up right: counts have equal parity),
//       - src_busy clears after the traffic stops,
//       - in this zero-delay simulation a pulse spaced more than one dst period from the previous
//         one is still delivered (the toggle level is held across a dst edge) -> no loss when
//         every spacing > 1.25 dst periods.
//  D. reset of both domains while a pulse is in flight: no dst pulse after it.
module tb_dig_pulse_sync_stress;
  logic sclk = 0, dclk = 0, rst_n = 0;
  real sper = 10.0, dper = 10.0, jit = 0.0;
  function automatic real halfp(input real per, input real j);
    real r;
    r = (real'($urandom_range(0, 2000)) - 1000.0) / 1000.0;
    halfp = per / 2.0 * (1.0 + j * r);
  endfunction
  always begin #(halfp(sper, jit)); sclk = ~sclk; end
  always begin #(halfp(dper, jit)); dclk = ~dclk; end

  logic src_pulse = 0, src_busy, dst_pulse;
  dig_pulse_sync dut (.src_clk(sclk), .src_rst_n(rst_n), .src_pulse, .src_busy,
                      .dst_clk(dclk), .dst_rst_n(rst_n), .dst_pulse);

  int errors = 0;
  int sent = 0, got = 0;
  bit check_width = 1;
  logic dst_pulse_d = 0;
  always @(posedge dclk) begin
    if (rst_n && dst_pulse) got++;
    if (check_width && dst_pulse && dst_pulse_d) begin
      $error("dst_pulse wider than one dst cycle (sper %0.2f dper %0.2f)", sper, dper); errors++;
    end
    dst_pulse_d <= dst_pulse;
  end
  // src_busy duration bound in handshake mode
  realtime busy_since = 0;
  bit busy_check = 0;
  always @(posedge sclk) begin
    if (!src_busy) busy_since = $realtime;
    else if (busy_check && ($realtime - busy_since) > (3.0 * dper + 3.0 * sper) * (1.0 + jit) + sper) begin
      $error("src_busy high too long (%0t, sper %0.2f dper %0.2f)", $realtime - busy_since, sper, dper); errors++;
      busy_since = $realtime;
    end
  end

  task automatic pulse_once();
    @(negedge sclk); src_pulse = 1; @(negedge sclk); src_pulse = 0; sent++;
  endtask
  task automatic settle();
    src_pulse = 0;
    #(10.0 * (sper + dper) + 50.0);
  endtask
  task automatic start(input real sp, input real dp, input real j);
    settle();
    sper = sp; dper = dp; jit = j;
    settle();
    sent = 0; got = 0;
  endtask

  // A: handshake
  task automatic mode_a(input int n);
    busy_check = 1; check_width = 1;
    for (int i = 0; i < n; i++) begin
      @(negedge sclk); while (src_busy) @(negedge sclk);
      src_pulse = 1; @(negedge sclk); src_pulse = 0; sent++;
      repeat ($urandom_range(0, 2)) @(negedge sclk);
    end
    settle(); busy_check = 0;
    if (got != sent) begin $error("A (%0.2f/%0.2f): sent %0d got %0d", sper, dper, sent, got); errors++; end
  endtask

  // B: fixed spacing at the documented limit (3 dst + 1 src, worst-case jitter included)
  task automatic mode_b(input int n);
    int sp;
    check_width = 1;
    sp = $rtoi($ceil(3.0 * dper * (1.0 + jit) / (sper * (1.0 - jit)))) + 1;
    for (int i = 0; i < n; i++) begin
      pulse_once();
      repeat (sp - 1 + $urandom_range(0, 2)) @(negedge sclk);
    end
    settle();
    if (got != sent) begin $error("B (%0.2f/%0.2f, spacing %0d src): sent %0d got %0d", sper, dper, sp, sent, got); errors++; end
  endtask

  // C: random spacing below the limit; min_sp in src cycles
  task automatic mode_c(input int n, input int min_sp, input int max_sp, input bit expect_all);
    check_width = 0;
    for (int i = 0; i < n; i++) begin
      @(negedge sclk); src_pulse = 1; sent++;
      repeat ($urandom_range(min_sp, max_sp) - 1) begin @(negedge sclk); src_pulse = 0; end
    end
    @(negedge sclk); src_pulse = 0;
    settle();
    if (got > sent) begin $error("C (%0.2f/%0.2f): %0d dst pulses for %0d src pulses (spurious)", sper, dper, got, sent); errors++; end
    if (((sent - got) % 2) != 0) begin $error("C (%0.2f/%0.2f): odd number lost (%0d of %0d)", sper, dper, sent - got, sent); errors++; end
    if (src_busy) begin $error("C (%0.2f/%0.2f): src_busy stuck after traffic", sper, dper); errors++; end
    if (expect_all && got != sent) begin $error("C (%0.2f/%0.2f, spacing >= %0d src): lost %0d of %0d", sper, dper, min_sp, sent - got, sent); errors++; end
  endtask

  // D: reset while a pulse is in flight
  task automatic mode_d();
    for (int i = 0; i < 8; i++) begin
      int seen;
      pulse_once();
      #(real'($urandom_range(0, 1000)) / 1000.0 * 2.0 * dper);
      rst_n = 0;
      #(3.0 * (sper + dper));
      seen = got;
      rst_n = 1;
      settle();
      if (got != seen) begin $error("D (%0.2f/%0.2f): pulse after reset", sper, dper); errors++; end
    end
    sent = 0; got = 0;
  endtask

  real SP [6] = '{2.0, 23.0, 7.0, 10.0, 1.0, 37.0};
  real DP [6] = '{23.0, 2.0, 7.07, 10.0, 37.0, 1.0};
  real JT [6] = '{0.1, 0.1, 0.0, 0.3, 0.05, 0.05};
  int total = 0;

  initial begin
    $dumpfile("wave.vcd"); $dumpvars(0, tb_dig_pulse_sync_stress);
    #31 rst_n = 1;
    for (int c = 0; c < 6; c++) begin
      int lim, ok_sp;
      start(SP[c], DP[c], JT[c]);
      mode_a(200); total += got;
      start(SP[c], DP[c], JT[c]);
      mode_b(200); total += got;
      // closer than the limit
      lim = $rtoi($ceil(3.0 * DP[c] / SP[c])) + 1;
      start(SP[c], DP[c], JT[c]);
      mode_c(300, 1, (lim > 1) ? lim - 1 : 1, 0);
      // > 1.25 dst periods (still below the documented limit) -> all delivered in simulation
      ok_sp = $rtoi($ceil(1.25 * DP[c] * (1.0 + JT[c]) / (SP[c] * (1.0 - JT[c])))) + 1;
      if (ok_sp < lim) begin
        start(SP[c], DP[c], JT[c]);
        mode_c(300, ok_sp, lim, 1);
      end
      start(SP[c], DP[c], JT[c]);
      mode_d();
    end
    if (errors == 0) $display("PASS tb_dig_pulse_sync_stress (%0d pulses checked exactly)", total);
    else $display("FAIL tb_dig_pulse_sync_stress: %0d errors", errors);
    $finish;
  end
endmodule
