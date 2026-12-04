`timescale 1ns/1ps
// dig_ram_sp: behavioural single-port RAM with byte enables, synchronous read.
//
// SIMULATION / SMALL-MEMORY MODEL ONLY. Synthesized as is it becomes WORDS x DW
// flip-flops plus a large read mux (very large in area). For a real chip
// replace this cell with a hard macro with the same behaviour, e.g. an
// OpenRAM macro from sky130_sram_macros (sky130_sram_1kbyte_1rw1r_32x256_8,
// sky130_sram_2kbyte_1rw1r_32x512_8: csb0 = ~cs, web0 = ~we, wmask0 = be,
// addr0, din0, dout0) or a DFFRAM macro (EN0 = cs, WE0 = be & {NB{we}},
// A0, Di0, Do0).
//
// Interface (one access per clock):
//   cs = 1, we = 1: write wdata to word addr for each byte lane with be[i] = 1.
//   cs = 1, we = 0: read; rdata shows mem[addr] after the next rising edge
//                   (one cycle latency) and holds until the next read.
// There is no reset: contents and rdata are undefined after power-up.
module dig_ram_sp #(
  parameter int WORDS = 256,
  parameter int DW    = 32,              // multiple of 8
  localparam int AW   = $clog2(WORDS),
  localparam int NB   = DW / 8
) (
  input  logic          clk,
  input  logic          cs,
  input  logic          we,
  input  logic [NB-1:0] be,
  input  logic [AW-1:0] addr,
  input  logic [DW-1:0] wdata,
  output logic [DW-1:0] rdata
);
  logic [DW-1:0] mem [WORDS];

  always_ff @(posedge clk) begin
    if (cs) begin
      if (we) begin
        for (int i = 0; i < NB; i++)
          if (be[i]) mem[addr][8*i +: 8] <= wdata[8*i +: 8];
      end else begin
        rdata <= mem[addr];
      end
    end
  end
endmodule
