`timescale 1ns/1ps
// dig_crc: byte-serial CRC engine (one byte per clock), parameterizable.
// Presets (parameter sets):
//   CRC-8         WIDTH=8,  POLY=8'h07,        INIT=0,           REFIN=0, REFOUT=0, XOROUT=0      check 0xF4
//   CRC-16-CCITT  WIDTH=16, POLY=16'h1021,     INIT=16'hFFFF,    REFIN=0, REFOUT=0, XOROUT=0      check 0x29B1 (CCITT-FALSE)
//   CRC-32        WIDTH=32, POLY=32'h04C11DB7, INIT=32'hFFFFFFFF,REFIN=1, REFOUT=1, XOROUT=32'hFFFFFFFF  check 0xCBF43926
// ("check" = CRC of the ASCII string "123456789").
// init = 1 loads INIT (takes priority over din_valid). din_valid = 1 adds
// din to the CRC at the clock edge. crc is the final value (reflection and
// XOROUT applied), valid the cycle after the last byte.
module dig_crc #(
  parameter int          WIDTH  = 32,
  parameter logic [31:0] POLY   = 32'h04C11DB7,
  parameter logic [31:0] INIT   = 32'hFFFFFFFF,
  parameter bit          REFIN  = 1'b1,
  parameter bit          REFOUT = 1'b1,
  parameter logic [31:0] XOROUT = 32'hFFFFFFFF
) (
  input  logic             clk,
  input  logic             rst_n,
  input  logic             init,
  input  logic             din_valid,
  input  logic [7:0]       din,
  output logic [WIDTH-1:0] crc
);
  logic [WIDTH-1:0] state, next;
  logic [7:0]       b;
  logic [WIDTH-1:0] poly_w, init_w, xor_w, rout;

  assign poly_w = POLY[WIDTH-1:0];
  assign init_w = INIT[WIDTH-1:0];
  assign xor_w  = XOROUT[WIDTH-1:0];

  always_comb begin
    for (int i = 0; i < 8; i++) b[i] = REFIN ? din[7-i] : din[i];
    next = state;
    for (int i = 7; i >= 0; i--) begin
      if (next[WIDTH-1] ^ b[i]) next = {next[WIDTH-2:0], 1'b0} ^ poly_w;
      else                      next = {next[WIDTH-2:0], 1'b0};
    end
  end

  always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n)         state <= init_w;
    else if (init)      state <= init_w;
    else if (din_valid) state <= next;
  end

  always_comb begin
    for (int i = 0; i < WIDTH; i++) rout[i] = REFOUT ? state[WIDTH-1-i] : state[i];
  end
  assign crc = rout ^ xor_w;
endmodule
