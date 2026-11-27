`timescale 1ns/1ps
// tb_dig_cdc_misc_stress: independent checks of the small CDC / conditioning cells (verifier vrf-cdc).
//  dig_sync2      WIDTH=4, RESET_VAL=4'hA: reset value, q = d delayed by exactly 2 clk edges.
//  dig_reset_sync STAGES=2/3/4: assertion is asynchronous (output low within 0.1 ns, between
//                 clock edges), release exactly STAGES rising edges after rst_n rises, a re-assertion
//                 during the release sequence restarts it.
//  dig_debounce   COUNT=1/4/9, tick = 1 and tick gated (1 in 3): random bouncing input against a
//                 sample model (2-FF sync, dout follows after COUNT consecutive differing samples),
//                 glitches of COUNT-1 samples never pass, rise / fall one-cycle pulses.
//  dig_edge_detect WIDTH=3, SYNC=0 and SYNC=1: random input against delayed-history model.
module tb_dig_cdc_misc_stress;
  logic clk = 0, rst_n = 0;
  always #5 clk = ~clk;
  int errors = 0;

  // ---------------- dig_sync2 ----------------
  logic [3:0] s2_d = 0, s2_q;
  dig_sync2 #(.WIDTH(4), .RESET_VAL(4'hA)) u_s2 (.clk, .rst_n, .d(s2_d), .q(s2_q));
  logic [3:0] s2_h1 = 4'hA, s2_h2 = 4'hA;
  always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin s2_h1 <= 4'hA; s2_h2 <= 4'hA; end
    else begin
      if (s2_q !== s2_h2) begin $error("sync2 q %h exp %h", s2_q, s2_h2); errors++; end
      s2_h1 <= s2_d; s2_h2 <= s2_h1;
    end
  end
  always @(negedge clk) s2_d = 4'($urandom);

  // ---------------- dig_reset_sync ----------------
  logic rs_in = 0;
  logic [2:0] rs_out;
  dig_reset_sync #(.STAGES(2)) u_rs2 (.clk, .rst_n(rs_in), .rst_n_out(rs_out[0]));
  dig_reset_sync #(.STAGES(3)) u_rs3 (.clk, .rst_n(rs_in), .rst_n_out(rs_out[1]));
  dig_reset_sync #(.STAGES(4)) u_rs4 (.clk, .rst_n(rs_in), .rst_n_out(rs_out[2]));
  int rs_edges = 0;    // rising clk edges since rs_in rose
  always @(posedge clk) begin
    if (rs_in) begin
      // value before this edge: high iff at least STAGES edges have been seen
      for (int k = 0; k < 3; k++)
        if (rs_out[k] !== (rs_edges >= k + 2)) begin
          $error("reset_sync STAGES=%0d out %b after %0d edges", k + 2, rs_out[k], rs_edges); errors++;
        end
      rs_edges++;
    end
  end
  task automatic rs_assert();
    // assert between clock edges, check immediately
    #(1.0 + real'($urandom_range(0, 700)) / 100.0);
    rs_in = 0; rs_edges = 0;
    #0.1;
    if (rs_out !== 3'b000) begin $error("reset_sync assertion not asynchronous: %b", rs_out); errors++; end
  endtask

  // ---------------- dig_debounce ----------------
  localparam int NDB = 6;
  localparam int DBC [NDB] = '{1, 4, 9, 1, 4, 9};
  localparam bit DBG [NDB] = '{0, 0, 0, 1, 1, 1};    // tick gated 1 in 3
  logic db_din = 0;
  logic tick3 = 0;
  int   tick_ph = 0;
  always @(negedge clk) begin tick_ph = (tick_ph + 1) % 3; tick3 = (tick_ph == 0); end
  int db_changes [NDB];
  for (genvar g = 0; g < NDB; g++) begin : g_db
    logic dout, rise, fall, tk;
    assign tk = DBG[g] ? tick3 : 1'b1;
    dig_debounce #(.COUNT(DBC[g]), .RESET_VAL(1'b0)) u_db (.clk, .rst_n, .tick(tk), .din(db_din), .dout, .rise, .fall);
    bit m1 = 0, m2 = 0, mout = 0, mrise = 0, mfall = 0;
    int mcnt = 0;
    always @(posedge clk or negedge rst_n) begin
      if (!rst_n) begin m1 = 0; m2 = 0; mout = 0; mrise = 0; mfall = 0; mcnt = 0; end
      else begin
        if (dout !== mout || rise !== mrise || fall !== mfall) begin
          $error("debounce COUNT=%0d gated=%0d: dout/rise/fall %b%b%b exp %b%b%b", DBC[g], DBG[g],
                 dout, rise, fall, mout, mrise, mfall); errors++;
        end
        mrise = 0; mfall = 0;
        if (m2 == mout) mcnt = 0;
        else if (tk) begin
          mcnt++;
          if (mcnt == DBC[g]) begin mout = m2; mrise = m2; mfall = !m2; mcnt = 0; db_changes[g]++; end
        end
        m2 = m1; m1 = db_din;
      end
    end
  end

  // ---------------- dig_edge_detect ----------------
  logic [2:0] ed_din = 0;
  logic [2:0] r0, f0, a0, r1, f1, a1;
  dig_edge_detect #(.WIDTH(3), .SYNC(1'b0)) u_ed0 (.clk, .rst_n, .din(ed_din), .rise(r0), .fall(f0), .any(a0));
  dig_edge_detect #(.WIDTH(3), .SYNC(1'b1)) u_ed1 (.clk, .rst_n, .din(ed_din), .rise(r1), .fall(f1), .any(a1));
  logic [2:0] eh [5];   // eh[0] = din sampled at the last edge, eh[1] the one before, ...
  int ed_n = 0;
  always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin for (int i = 0; i < 5; i++) eh[i] = 0; end
    else begin
      // SYNC=0: s at edge n-1 = eh[0], prev = eh[1]  (outputs registered at the last edge)
      if (r0 !== (eh[0] & ~eh[1]) || f0 !== (~eh[0] & eh[1]) || a0 !== (eh[0] ^ eh[1])) begin
        $error("edge_detect SYNC=0 r/f/a %b %b %b exp %b %b %b", r0, f0, a0, eh[0] & ~eh[1], ~eh[0] & eh[1], eh[0] ^ eh[1]); errors++;
      end
      // SYNC=1: two more edges of delay
      if (r1 !== (eh[2] & ~eh[3]) || f1 !== (~eh[2] & eh[3]) || a1 !== (eh[2] ^ eh[3])) begin
        $error("edge_detect SYNC=1 r/f/a %b %b %b exp %b %b %b", r1, f1, a1, eh[2] & ~eh[3], ~eh[2] & eh[3], eh[2] ^ eh[3]); errors++;
      end
      for (int i = 4; i > 0; i--) eh[i] = eh[i-1];
      eh[0] = ed_din;
      ed_n++;
    end
  end

  initial begin
    $dumpfile("wave.vcd"); $dumpvars(0, tb_dig_cdc_misc_stress);
    #22 rst_n = 1;
    #13 rs_in = 1;
    fork
      // reset_sync: releases with varying hold, re-assertions mid-release
      begin
        repeat (60) begin
          #(10.0 * $urandom_range(0, 7) + real'($urandom_range(0, 900)) / 100.0);
          rs_assert();
          #(real'($urandom_range(10, 3000)) / 100.0);
          rs_in = 1;
        end
      end
      // debounce: phases of random bouncing and stable levels; directed glitches
      begin
        repeat (300) begin
          int mode;
          mode = $urandom_range(0, 3);
          if (mode == 0) begin
            repeat ($urandom_range(5, 40)) begin @(negedge clk); db_din = $urandom_range(0, 1); end
          end else if (mode == 1) begin
            // glitch of 1..8 clk cycles away from the current level
            @(negedge clk); db_din = ~db_din;
            repeat ($urandom_range(0, 7)) @(negedge clk);
            db_din = ~db_din;
            repeat (40) @(negedge clk);
          end else begin
            @(negedge clk); db_din = ~db_din;
            repeat ($urandom_range(30, 60)) @(negedge clk);
          end
        end
      end
      // edge detect: random input
      begin
        repeat (8000) begin @(negedge clk); ed_din = 3'($urandom); end
      end
    join
    // directed: a glitch of COUNT-1 samples with tick = 1 must not pass the COUNT=4 / 9 debouncers
    @(negedge clk); db_din = 0; repeat (40) @(negedge clk);
    begin
      int c1, c2;
      c1 = db_changes[1]; c2 = db_changes[2];
      db_din = 1; repeat (3) @(negedge clk); db_din = 0; repeat (30) @(negedge clk);
      db_din = 1; repeat (8) @(negedge clk); db_din = 0; repeat (30) @(negedge clk);
      if (g_db[1].dout !== 0 || g_db[2].dout !== 0) begin $error("glitch passed the debouncer"); errors++; end
      if (db_changes[1] != c1 + 2 || db_changes[2] != c2) begin
        $error("debounce glitch handling: COUNT=4 changes %0d (exp 2), COUNT=9 changes %0d (exp 0)",
               db_changes[1] - c1, db_changes[2] - c2); errors++;
      end
    end
    for (int k = 0; k < NDB; k++) if (db_changes[k] < 50) begin $error("debounce %0d: few changes %0d", k, db_changes[k]); errors++; end
    if (errors == 0) $display("PASS tb_dig_cdc_misc_stress (edge cycles %0d, debounce changes %0d/%0d/%0d/%0d/%0d/%0d)",
                              ed_n, db_changes[0], db_changes[1], db_changes[2], db_changes[3], db_changes[4], db_changes[5]);
    else $display("FAIL tb_dig_cdc_misc_stress: %0d errors", errors);
    $finish;
  end
endmodule
