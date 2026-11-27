`timescale 1ns/1ps
// tb_dig_clk_div_stress: independent test of dig_clk_div against its header (verifier vrf-cdc).
// Observes clk_out / tick and checks every complete output period:
//   d = max(div, 2) with div sampled at the clock edge where clk_out rises (period start);
//   high for floor(d/2) cycles, low for ceil(d/2) cycles (50 % for even d, (d-1)/2 high for odd);
//   tick is high exactly in the first clk_out-high cycle of each period, never elsewhere;
//   a div change takes effect at the end of the current period (period length uses the old div);
//   en = 0 -> clk_out low and tick low from the next cycle on, and en = 1 restarts a period on the
//   next edge.
// Stimulus: div = 0, 1, 2, 3, 4, 5, 6, 7, 8, 15, 16, 255 static, then div changes at random
// moments while running, then random en toggles, with DW = 16 and DW = 3 (div up to 7) DUTs.
module tb_dig_clk_div_stress;
  logic clk = 0, rst_n = 0;
  always #5 clk = ~clk;
  logic en = 0;
  logic [15:0] div = 0;
  int errors = 0;
  int periods [2];

  for (genvar g = 0; g < 2; g++) begin : g_dut
    localparam int DW = (g == 0) ? 16 : 3;
    logic clk_out, tick;
    logic [DW-1:0] div_in;
    assign div_in = div[DW-1:0];
    dig_clk_div #(.DW(DW)) dut (.clk, .rst_n, .en, .div(div_in), .clk_out, .tick);

    // observation at negedge: values after the last posedge
    int  d_cur = 0;          // expected period of the running period (0 = none / aborted)
    int  hi = 0, lo = 0;     // counted cycles in the running period
    bit  prev_out = 0;
    bit  en_prev = 0;        // en as sampled at the last posedge
    int  div_at_edge = 0;    // div as sampled at the last posedge
    bit  en_at_edge = 0, en_at_edge_d = 0;
    always @(posedge clk) begin
      div_at_edge = int'(div_in);
      en_at_edge_d = en_at_edge;
      en_at_edge = en;
    end
    always @(negedge clk) if (rst_n) begin
      automatic bit rose = clk_out && !prev_out;
      if (!en_at_edge) begin
        // disabled at the last edge -> output must be low, period aborted
        if (clk_out || tick) begin $error("DW%0d en=0 but clk_out=%b tick=%b", DW, clk_out, tick); errors++; end
        d_cur = 0;
      end else begin
        if (!en_at_edge_d && !rose) begin
          $error("DW%0d no immediate period start after en rose", DW); errors++;
        end
        if (tick !== rose) begin $error("DW%0d tick=%b at clk_out rise=%b", DW, tick, rose); errors++; end
        if (rose) begin
          // close the previous period
          if (d_cur != 0) begin
            if (hi != d_cur / 2 || lo != d_cur - d_cur / 2) begin
              $error("DW%0d period with div %0d: high %0d low %0d (exp %0d / %0d)",
                     DW, d_cur, hi, lo, d_cur / 2, d_cur - d_cur / 2); errors++;
            end
            periods[g]++;
          end
          d_cur = (div_at_edge < 2) ? 2 : div_at_edge;
          hi = 0; lo = 0;
        end
        if (d_cur != 0) begin
          if (clk_out) begin
            hi++;
            if (lo != 0) begin $error("DW%0d clk_out high again inside a period", DW); errors++; end
          end else lo++;
          if (hi + lo > d_cur) begin
            $error("DW%0d period with div %0d too long (hi %0d lo %0d)", DW, d_cur, hi, lo); errors++;
            d_cur = 0;
          end
        end
      end
      prev_out = clk_out;
    end
  end

  task automatic run_static(input int d, input int n);
    @(negedge clk); div = 16'(d);
    repeat (n) @(negedge clk);
  endtask

  int D [12] = '{0, 1, 2, 3, 4, 5, 6, 7, 8, 15, 16, 255};

  initial begin
    $dumpfile("wave.vcd"); $dumpvars(0, tb_dig_clk_div_stress);
    #22 rst_n = 1;
    @(negedge clk); en = 1;
    foreach (D[i]) run_static(D[i], 600);
    // div changes at random moments while running
    repeat (3000) begin
      @(negedge clk);
      if ($urandom_range(0, 6) == 0) div = 16'($urandom_range(0, 12));
    end
    // en toggles at random moments too
    repeat (6000) begin
      @(negedge clk);
      if ($urandom_range(0, 8) == 0) div = 16'($urandom_range(0, 9));
      if ($urandom_range(0, 25) == 0) en = ~en;
    end
    @(negedge clk); en = 1;
    run_static(1000, 3100);
    if (periods[0] < 1500 || periods[1] < 1500) begin $error("too few periods %0d / %0d", periods[0], periods[1]); errors++; end
    if (errors == 0) $display("PASS tb_dig_clk_div_stress (%0d / %0d periods)", periods[0], periods[1]);
    else $display("FAIL tb_dig_clk_div_stress: %0d errors", errors);
    $finish;
  end
endmodule
