`timescale 1ns/1ps
module tb_dig_async_fifo;
  localparam int W = 16, AW = 3;
  logic wclk = 0, rclk = 0, rst_n = 0;
  logic winc = 0, rinc = 0, wfull, rempty;
  logic [W-1:0] wdata = 0, rdata;
  logic [AW:0] wlevel, rlevel;
  int errors = 0, nw = 0, nr = 0;
  real wper = 5.0, rper = 7.3;
  always #(wper) wclk = ~wclk;
  always #(rper) rclk = ~rclk;
  dig_async_fifo #(.WIDTH(W), .AW(AW)) dut (.wclk, .wrst_n(rst_n), .winc, .wdata, .wfull, .wlevel,
                                           .rclk, .rrst_n(rst_n), .rinc, .rdata, .rempty, .rlevel);
  logic [W-1:0] q[$];
  int wprob = 7, rprob = 7;
  always @(posedge wclk) if (rst_n) begin
    if (wlevel > (1 << AW)) begin $error("wlevel %0d", wlevel); errors++; end
    if (winc && !wfull) begin q.push_back(wdata); nw++; end
  end
  always @(posedge rclk) if (rst_n) begin
    if (rinc && !rempty) begin
      if (q.size() == 0) begin $error("read from empty model"); errors++; end
      else begin
        automatic logic [W-1:0] e = q.pop_front();
        if (rdata !== e) begin $error("data %h exp %h", rdata, e); errors++; end
      end
      nr++;
    end
  end
  always @(negedge wclk) begin winc = ($urandom_range(0, 9) < wprob); wdata = W'($urandom); end
  always @(negedge rclk) rinc = ($urandom_range(0, 9) < rprob);
  initial begin
    $dumpfile("wave.vcd"); $dumpvars(0, tb_dig_async_fifo);
    #50 rst_n = 1;
    wprob = 9; rprob = 3; #20000;     // fills: exercises wfull
    wprob = 2; rprob = 9; #20000;     // drains: exercises rempty
    wprob = 6; rprob = 6; #20000;
    wper = 11.1; rper = 3.3;          // swap the speed ratio
    wprob = 9; rprob = 4; #20000;
    wprob = 0; #2000;
    if (q.size() != 0 || !rempty) begin $error("not drained: %0d left", q.size()); errors++; end
    if (nr < 1000) begin $error("too few transfers %0d", nr); errors++; end
    if (errors == 0) $display("PASS tb_dig_async_fifo (%0d words)", nr);
    $finish;
  end
endmodule
