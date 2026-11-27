`timescale 1ns/1ps
// tb_dig_async_fifo_stress: independent stress test of dig_async_fifo (verifier vrf-cdc).
// Two DUTs (AW=2 / depth 4 and AW=4 / depth 16) share jittered, unrelated write / read clocks.
// Phases: fast->slow, slow->fast, near-equal (slow phase drift), equal frequency with offset,
// extreme ratios, each with random push / pop densities, plus asynchronous resets in the middle of
// traffic (one reset source, released through a dig_reset_sync per domain as the cell header asks).
// Checks per DUT:
//   - scoreboard: every popped word is the oldest pushed word (never lost, duplicated, reordered)
//   - wfull = 0 -> true occupancy < depth ; rempty = 0 -> true occupancy > 0
//   - wlevel >= occupancy, wlevel <= depth, wfull == (wlevel == depth)
//   - rlevel <= occupancy, rempty == (rlevel == 0)
//   - flags not stuck: wfull = 1 with occupancy < depth only within a few wclk after the last pop;
//     rempty = 1 with occupancy > 0 only within a few rclk after the last push
//   - in reset: wfull = 0, rempty = 1, levels 0; after reset the FIFO is empty
module tb_dig_async_fifo_stress;
  localparam int W = 16;
  localparam int NDUT = 2;

  logic wclk = 0, rclk = 0;
  logic arst_n = 0;            // asynchronous reset source
  logic wrst_n, rrst_n;        // per-domain, synchronously released
  real  wper = 10.0, rper = 10.0;   // nominal periods (ns)
  real  jit  = 0.0;                 // +/- fraction of a half period
  int   errors = 0;

  function automatic real halfp(input real per, input real j);
    real r;
    r = (real'($urandom_range(0, 2000)) - 1000.0) / 1000.0;
    halfp = per / 2.0 * (1.0 + j * r);
  endfunction
  always begin #(halfp(wper, jit)); wclk = ~wclk; end
  always begin #(halfp(rper, jit)); rclk = ~rclk; end

  dig_reset_sync u_wrs (.clk(wclk), .rst_n(arst_n), .rst_n_out(wrst_n));
  dig_reset_sync u_rrs (.clk(rclk), .rst_n(arst_n), .rst_n_out(rrst_n));

  int wprob = 5, rprob = 5;    // out of 10
  logic winc = 0, rinc = 0;
  logic [W-1:0] wdata = 0;
  always @(negedge wclk) begin winc = ($urandom_range(0, 9) < wprob); wdata = W'($urandom); end
  always @(negedge rclk) rinc = ($urandom_range(0, 9) < rprob);

  int total_pops [NDUT];
  int total_full [NDUT];
  int total_empty[NDUT];

  for (genvar g = 0; g < NDUT; g++) begin : g_dut
    localparam int AW = (g == 0) ? 2 : 4;
    localparam int DEPTH = 1 << AW;
    logic wfull, rempty;
    logic [W-1:0] rdata;
    logic [AW:0] wlevel, rlevel;
    dig_async_fifo #(.WIDTH(W), .AW(AW)) dut (
      .wclk, .wrst_n, .winc, .wdata, .wfull, .wlevel,
      .rclk, .rrst_n, .rinc, .rdata, .rempty, .rlevel);

    logic [W-1:0] q[$];
    realtime last_pop = 0, last_push = 0;

    // write domain
    always @(posedge wclk) begin
      if (!wrst_n) begin
        if (wfull !== 1'b0 || wlevel !== '0) begin
          $error("AW=%0d in wreset: wfull=%b wlevel=%0d", AW, wfull, wlevel); errors++;
        end
      end else begin
        if (wfull) total_full[g]++;
        if (wlevel > (AW+1)'(DEPTH)) begin $error("AW=%0d wlevel %0d > depth", AW, wlevel); errors++; end
        if (wfull != (wlevel == (AW+1)'(DEPTH))) begin
          $error("AW=%0d wfull=%b but wlevel=%0d", AW, wfull, wlevel); errors++;
        end
        if (!wfull && q.size() >= DEPTH) begin
          $error("AW=%0d wfull=0 with occupancy %0d (overflow possible)", AW, q.size()); errors++;
        end
        if (int'(wlevel) < q.size()) begin
          $error("AW=%0d wlevel %0d < occupancy %0d (optimistic)", AW, wlevel, q.size()); errors++;
        end
        if (wfull && q.size() < DEPTH && ($realtime - last_pop) > 4.0 * wper * (1.0 + jit) + rper) begin
          $error("AW=%0d wfull stuck: occupancy %0d, last pop %0t", AW, q.size(), last_pop); errors++;
        end
        if (winc && !wfull) begin q.push_back(wdata); last_push = $realtime; end
      end
    end

    // read domain
    always @(posedge rclk) begin
      if (!rrst_n) begin
        if (rempty !== 1'b1 || rlevel !== '0) begin
          $error("AW=%0d in rreset: rempty=%b rlevel=%0d", AW, rempty, rlevel); errors++;
        end
      end else begin
        if (rempty) total_empty[g]++;
        if (rempty != (rlevel == '0)) begin
          $error("AW=%0d rempty=%b but rlevel=%0d", AW, rempty, rlevel); errors++;
        end
        if (int'(rlevel) > q.size()) begin
          $error("AW=%0d rlevel %0d > occupancy %0d (optimistic)", AW, rlevel, q.size()); errors++;
        end
        if (rempty && q.size() > 0 && ($realtime - last_push) > 4.0 * rper * (1.0 + jit) + wper) begin
          $error("AW=%0d rempty stuck: occupancy %0d, last push %0t", AW, q.size(), last_push); errors++;
        end
        if (rinc && !rempty) begin
          if (q.size() == 0) begin
            $error("AW=%0d pop while true occupancy 0 (rdata %h)", AW, rdata); errors++;
          end else begin
            automatic logic [W-1:0] e = q.pop_front();
            if (rdata !== e) begin $error("AW=%0d data %h exp %h", AW, rdata, e); errors++; end
          end
          total_pops[g]++;
          last_pop = $realtime;
        end
      end
    end

    // reset: the model empties together with the asynchronous reset assertion
    always @(negedge arst_n) q.delete();
  end

  task automatic phase(input real wp, input real rp, input real j, input int wpr, input int rpr,
                       input real dur);
    wper = wp; rper = rp; jit = j; wprob = wpr; rprob = rpr;
    #(dur);
  endtask

  task automatic mid_reset();
    // assert at an arbitrary instant (not aligned to either clock), hold a few cycles
    #($urandom_range(0, 9999) / 1000.0);
    arst_n = 0;
    #(3.0 * (wper > rper ? wper : rper) + real'($urandom_range(0, 999)) / 100.0);
    arst_n = 1;
  endtask

  task automatic drain_check(input string tag);
    int wp, rp;
    wp = wprob; rp = rprob;
    wprob = 0; rprob = 10;
    #(30.0 * (wper > rper ? wper : rper) + 200.0);
    for (int k = 0; k < NDUT; k++) begin
      // queue sizes checked through hierarchical access below
    end
    if (g_dut[0].q.size() != 0 || g_dut[0].rempty !== 1'b1) begin
      $error("%s: AW=2 not drained (%0d left, rempty=%b)", tag, g_dut[0].q.size(), g_dut[0].rempty); errors++;
    end
    if (g_dut[1].q.size() != 0 || g_dut[1].rempty !== 1'b1) begin
      $error("%s: AW=4 not drained (%0d left, rempty=%b)", tag, g_dut[1].q.size(), g_dut[1].rempty); errors++;
    end
    wprob = wp; rprob = rp;
  endtask

  initial begin
    $dumpfile("wave.vcd"); $dumpvars(0, tb_dig_async_fifo_stress);
    #37 arst_n = 1;
    // fast -> slow
    phase(2.0, 13.7, 0.10, 9, 8, 20000); phase(2.0, 13.7, 0.10, 3, 9, 10000); drain_check("fast->slow");
    // slow -> fast
    phase(17.3, 2.9, 0.10, 9, 2, 20000); phase(17.3, 2.9, 0.10, 6, 6, 20000); drain_check("slow->fast");
    // near-equal (phase drifts slowly through all alignments)
    phase(5.0, 5.013, 0.0, 7, 7, 30000); phase(5.0, 5.013, 0.0, 10, 10, 20000); drain_check("near-equal");
    // equal nominal frequency, heavy jitter
    phase(6.0, 6.0, 0.30, 8, 8, 20000); drain_check("equal+jitter");
    // extreme ratios
    phase(1.0, 41.0, 0.05, 10, 10, 30000); drain_check("1:41");
    phase(41.0, 1.0, 0.05, 10, 10, 30000); drain_check("41:1");
    // random ratios with resets in the middle of traffic
    for (int i = 0; i < 12; i++) begin
      real a, b;
      a = 1.5 + real'($urandom_range(0, 2000)) / 100.0;
      b = 1.5 + real'($urandom_range(0, 2000)) / 100.0;
      phase(a, b, 0.25, $urandom_range(2, 10), $urandom_range(2, 10), 3000.0 + real'($urandom_range(0, 5000)));
      mid_reset();
    end
    phase(4.4, 7.7, 0.2, 7, 7, 10000); drain_check("after resets");
    for (int k = 0; k < NDUT; k++) begin
      if (total_pops[k] < 3000) begin $error("DUT %0d: too few pops %0d", k, total_pops[k]); errors++; end
      if (total_full[k] < 100 || total_empty[k] < 100) begin
        $error("DUT %0d: flags not exercised (full %0d empty %0d)", k, total_full[k], total_empty[k]); errors++;
      end
    end
    if (errors == 0)
      $display("PASS tb_dig_async_fifo_stress (pops %0d / %0d, full-cycles %0d / %0d, empty-cycles %0d / %0d)",
               total_pops[0], total_pops[1], total_full[0], total_full[1], total_empty[0], total_empty[1]);
    else $display("FAIL tb_dig_async_fifo_stress: %0d errors", errors);
    $finish;
  end
endmodule
