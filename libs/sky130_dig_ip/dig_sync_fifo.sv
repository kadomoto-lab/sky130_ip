`timescale 1ns/1ps
// dig_sync_fifo: synchronous FIFO, flop based, first-word-fall-through.
// rdata shows the oldest entry whenever empty = 0; rd_en pops it.
// A write when full and a read when empty are ignored (overflow / underflow
// pulse for one cycle). With rd_en and wr_en together on a full FIFO the read
// happens and the write is ignored only if the FIFO was full before (a full
// FIFO accepts a simultaneous read + write). clr empties it synchronously.
// DEPTH may be any value >= 2.
module dig_sync_fifo #(
  parameter int WIDTH = 8,
  parameter int DEPTH = 16,
  localparam int AW   = $clog2(DEPTH),
  localparam int CW   = $clog2(DEPTH + 1)
) (
  input  logic             clk,
  input  logic             rst_n,
  input  logic             clr,
  input  logic             wr_en,
  input  logic [WIDTH-1:0] wdata,
  input  logic             rd_en,
  output logic [WIDTH-1:0] rdata,
  output logic             full,
  output logic             empty,
  output logic [CW-1:0]    count,
  output logic             overflow,
  output logic             underflow
);
  logic [WIDTH-1:0] mem [DEPTH];
  logic [AW-1:0]    wptr, rptr;
  logic             do_wr, do_rd;

  assign full  = (count == CW'(DEPTH));
  assign empty = (count == '0);
  assign do_rd = rd_en && !empty;
  assign do_wr = wr_en && (!full || do_rd);
  assign rdata = mem[rptr];

  function automatic logic [AW-1:0] inc(input logic [AW-1:0] p);
    inc = (p == AW'(DEPTH - 1)) ? '0 : p + AW'(1);
  endfunction

  always_ff @(posedge clk) begin
    if (do_wr) mem[wptr] <= wdata;
  end

  always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
      wptr <= '0; rptr <= '0; count <= '0;
      overflow <= 1'b0; underflow <= 1'b0;
    end else if (clr) begin
      wptr <= '0; rptr <= '0; count <= '0;
      overflow <= 1'b0; underflow <= 1'b0;
    end else begin
      overflow  <= wr_en && !do_wr;
      underflow <= rd_en && empty;
      if (do_wr) wptr <= inc(wptr);
      if (do_rd) rptr <= inc(rptr);
      if (do_wr && !do_rd)      count <= count + CW'(1);
      else if (do_rd && !do_wr) count <= count - CW'(1);
    end
  end
endmodule
