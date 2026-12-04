`timescale 1ns/1ps
// dig_async_fifo: dual-clock FIFO with gray-coded pointers (Cummings style).
// Depth = 2**AW. First-word-fall-through: rdata shows the oldest entry while
// rempty = 0; rinc pops it. winc while wfull and rinc while rempty are
// ignored. Each side has its own asynchronous reset; reset both sides together
// (e.g. from one source through a dig_reset_sync per domain).
// wfull / rempty are exact in their own domain and pessimistic (they release
// two to three cycles late) with respect to the other side. AW >= 2. wlevel / rlevel
// give the fill level as seen from each side (pessimistic in the same way).
module dig_async_fifo #(
  parameter int WIDTH = 8,
  parameter int AW    = 4
) (
  input  logic             wclk,
  input  logic             wrst_n,
  input  logic             winc,
  input  logic [WIDTH-1:0] wdata,
  output logic             wfull,
  output logic [AW:0]      wlevel,
  input  logic             rclk,
  input  logic             rrst_n,
  input  logic             rinc,
  output logic [WIDTH-1:0] rdata,
  output logic             rempty,
  output logic [AW:0]      rlevel
);
  localparam int DEPTH = 1 << AW;
  logic [WIDTH-1:0] mem [DEPTH];

  logic [AW:0] wbin, wgray, wbin_n, wgray_n, rgray_w, rbin_w;
  logic [AW:0] rbin, rgray, rbin_n, rgray_n, wgray_r, wbin_r;

  function automatic logic [AW:0] g2b(input logic [AW:0] g);
    logic [AW:0] b;
    b[AW] = g[AW];
    for (int i = AW - 1; i >= 0; i--) b[i] = b[i+1] ^ g[i];
    g2b = b;
  endfunction

  // write side
  assign wbin_n  = wbin + (AW+1)'(winc && !wfull);
  assign wgray_n = (wbin_n >> 1) ^ wbin_n;
  always_ff @(posedge wclk or negedge wrst_n) begin
    if (!wrst_n) begin wbin <= '0; wgray <= '0; end
    else         begin wbin <= wbin_n; wgray <= wgray_n; end
  end
  always_ff @(posedge wclk) begin
    if (winc && !wfull) mem[wbin[AW-1:0]] <= wdata;
  end
  dig_sync2 #(.WIDTH(AW+1)) u_r2w (.clk(wclk), .rst_n(wrst_n), .d(rgray), .q(rgray_w));
  assign rbin_w = g2b(rgray_w);
  assign wfull  = (wgray == {~rgray_w[AW:AW-1], rgray_w[AW-2:0]});
  assign wlevel = wbin - rbin_w;

  // read side
  assign rbin_n  = rbin + (AW+1)'(rinc && !rempty);
  assign rgray_n = (rbin_n >> 1) ^ rbin_n;
  always_ff @(posedge rclk or negedge rrst_n) begin
    if (!rrst_n) begin rbin <= '0; rgray <= '0; end
    else         begin rbin <= rbin_n; rgray <= rgray_n; end
  end
  dig_sync2 #(.WIDTH(AW+1)) u_w2r (.clk(rclk), .rst_n(rrst_n), .d(wgray), .q(wgray_r));
  assign wbin_r = g2b(wgray_r);
  assign rempty = (rgray == wgray_r);
  assign rlevel = wbin_r - rbin;
  assign rdata  = mem[rbin[AW-1:0]];
endmodule
