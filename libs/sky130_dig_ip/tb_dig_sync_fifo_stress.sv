`timescale 1ns/1ps
// tb_dig_sync_fifo_stress: independent stress test of dig_sync_fifo (verifier vrf-cdc).
// DUTs with DEPTH = 2, 3, 5, 8 and 16 (power-of-two and odd depths) run in lock step against a
// cycle model written from the cell header:
//   do_rd = rd_en & !empty ; do_wr = wr_en & (!full | do_rd)   (a full FIFO accepts read + write)
//   overflow = wr_en & !do_wr, underflow = rd_en & empty (registered, one cycle)
//   clr empties synchronously; FWFT: rdata = oldest entry while empty = 0.
// Directed sequences at the depth boundaries (fill to full, push when full, push+pop when full,
// push+pop when empty, pop when empty, drain, clr while full / with simultaneous push) followed by
// random traffic with several densities and a mid-run asynchronous reset.
module tb_dig_sync_fifo_stress;
  localparam int W = 8;
  localparam int ND = 5;
  localparam int DEPTHS [ND] = '{2, 3, 5, 8, 16};

  logic clk = 0, rst_n = 0;
  always #5 clk = ~clk;
  logic clr = 0, wr_en = 0, rd_en = 0;
  logic [W-1:0] wdata = 0;
  int errors = 0;
  localparam int WPS [6] = '{9, 3, 6, 10, 5, 8};
  localparam int RPS [6] = '{4, 9, 6, 10, 5, 7};
  int n_full_rw [ND];
  int n_empty_rw[ND];
  int n_ovf     [ND];
  int n_pops    [ND];

  for (genvar g = 0; g < ND; g++) begin : g_dut
    localparam int DEPTH = DEPTHS[g];
    localparam int CW = $clog2(DEPTH + 1);
    logic [W-1:0] rdata;
    logic full, empty, overflow, underflow;
    logic [CW-1:0] count;
    dig_sync_fifo #(.WIDTH(W), .DEPTH(DEPTH)) dut (
      .clk, .rst_n, .clr, .wr_en, .wdata, .rd_en, .rdata, .full, .empty, .count, .overflow, .underflow);

    logic [W-1:0] q[$];
    logic exp_ovf = 0, exp_udf = 0;

    always @(posedge clk or negedge rst_n) begin
      if (!rst_n) begin
        q.delete(); exp_ovf = 0; exp_udf = 0;
      end else begin
        automatic bit m_empty = (q.size() == 0);
        automatic bit m_full  = (q.size() == DEPTH);
        automatic bit do_rd   = rd_en && !m_empty;
        automatic bit do_wr   = wr_en && (!m_full || do_rd);
        // compare the DUT outputs of the cycle that ends now
        if (count !== CW'(q.size()))  begin $error("D%0d count %0d exp %0d", DEPTH, count, q.size()); errors++; end
        if (full  !== m_full)         begin $error("D%0d full %b exp %b", DEPTH, full, m_full); errors++; end
        if (empty !== m_empty)        begin $error("D%0d empty %b exp %b", DEPTH, empty, m_empty); errors++; end
        if (!m_empty && rdata !== q[0]) begin $error("D%0d rdata %h exp %h", DEPTH, rdata, q[0]); errors++; end
        if (overflow  !== exp_ovf)    begin $error("D%0d overflow %b exp %b", DEPTH, overflow, exp_ovf); errors++; end
        if (underflow !== exp_udf)    begin $error("D%0d underflow %b exp %b", DEPTH, underflow, exp_udf); errors++; end
        if (clr) begin
          q.delete(); exp_ovf = 0; exp_udf = 0;
        end else begin
          if (m_full && wr_en && rd_en)  n_full_rw[g]++;
          if (m_empty && wr_en && rd_en) n_empty_rw[g]++;
          exp_ovf = wr_en && !do_wr;
          exp_udf = rd_en && m_empty;
          if (exp_ovf) n_ovf[g]++;
          if (do_rd) begin void'(q.pop_front()); n_pops[g]++; end
          if (do_wr) q.push_back(wdata);
        end
      end
    end
  end

  task automatic cyc(input bit w, input bit r, input bit c = 0);
    @(negedge clk);
    wr_en = w; rd_en = r; clr = c; wdata = W'($urandom);
  endtask

  initial begin
    $dumpfile("wave.vcd"); $dumpvars(0, tb_dig_sync_fifo_stress);
    #22 rst_n = 1;
    // pop when empty, push+pop when empty
    cyc(0, 1); cyc(0, 1); cyc(1, 1); cyc(0, 1); cyc(1, 1); cyc(1, 1); cyc(0, 0);
    // fill well past the largest depth (overflow on every DUT), push+pop at full, push when full
    repeat (20) cyc(1, 0);
    repeat (5) cyc(1, 1);
    repeat (3) cyc(1, 0);
    // drain one, refill (full -> full-1 -> full), push+pop at full-1 boundary
    cyc(0, 1); cyc(1, 0); cyc(0, 1); cyc(1, 1); cyc(1, 0);
    // drain completely, keep popping
    repeat (20) cyc(0, 1);
    // clr while full and with simultaneous push / pop
    repeat (18) cyc(1, 0);
    cyc(1, 1, 1); cyc(1, 0); cyc(0, 1); cyc(0, 1);
    repeat (18) cyc(1, 0);
    cyc(0, 0, 1); cyc(1, 1);
    // alternate push+pop at exactly one entry
    cyc(1, 0); repeat (10) cyc(1, 1); repeat (3) cyc(0, 1);
    // random traffic at several densities
    for (int ph = 0; ph < 6; ph++) begin
      repeat (3000) cyc($urandom_range(0, 9) < WPS[ph], $urandom_range(0, 9) < RPS[ph], $urandom_range(0, 499) == 0);
    end
    // asynchronous reset in the middle of traffic
    repeat (7) cyc(1, 0);
    #2.3 rst_n = 0; #11 rst_n = 1;
    repeat (2000) cyc($urandom_range(0, 9) < 7, $urandom_range(0, 9) < 6);
    cyc(0, 0); cyc(0, 0);
    for (int k = 0; k < ND; k++) begin
      if (n_full_rw[k] < 5 || n_empty_rw[k] < 5 || n_ovf[k] < 5 || n_pops[k] < 2000) begin
        $error("depth %0d corner coverage low: full&rw %0d empty&rw %0d ovf %0d pops %0d",
               DEPTHS[k], n_full_rw[k], n_empty_rw[k], n_ovf[k], n_pops[k]); errors++;
      end
    end
    if (errors == 0)
      $display("PASS tb_dig_sync_fifo_stress (depths 2/3/5/8/16, full&rw %0d/%0d/%0d/%0d/%0d)",
               n_full_rw[0], n_full_rw[1], n_full_rw[2], n_full_rw[3], n_full_rw[4]);
    else $display("FAIL tb_dig_sync_fifo_stress: %0d errors", errors);
    $finish;
  end
endmodule
