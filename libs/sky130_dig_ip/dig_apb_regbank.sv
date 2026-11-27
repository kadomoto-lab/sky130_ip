`timescale 1ns/1ps
// dig_apb_regbank: APB3 slave wrapper around dig_regbank.
// Each 8-bit register sits in bits [7:0] of a 32-bit word (upper bits read 0,
// writes to them ignored): APB offset = 4 x reg-bus address.
//   0x000 + 4*i : CFG[i]  (i < NREG)   R/W
//   0x100 + 4*j : STAT[j] (j < NSTAT)  RO   (STAT_BASE 0x40 x 4)
//   any other offset in the 4 KiB slot (incl. 0x200..0xFFF): reads 0, writes
//   ignored, no stat_rd. paddr[1:0] is ignored (byte offsets alias the word).
// The regbank runs with RD_REG = 0 (combinational rdata, needed at zero wait).
// Zero wait states (pready = 1), pslverr = 0.
module dig_apb_regbank #(
  parameter int                NREG      = 16,
  parameter int                NSTAT     = 4,
  parameter logic [NREG*8-1:0] RST_VAL   = '0,
  parameter bit                STAT_SYNC = 1'b1
) (
  input  logic               clk,
  input  logic               rst_n,
  input  logic               psel,
  input  logic               penable,
  input  logic               pwrite,
  input  logic [11:0]        paddr,
  input  logic [31:0]        pwdata,
  output logic [31:0]        prdata,
  output logic               pready,
  output logic               pslverr,
  output logic [NREG*8-1:0]  cfg,
  output logic [NREG-1:0]    cfg_wr,
  input  logic [NSTAT*8-1:0] stat,
  output logic [NSTAT-1:0]   stat_rd
);
  logic [7:0] rdata;
  logic       unused;
  logic       hit;                // offset inside the 512-byte register map
  assign unused = ^{paddr[1:0], pwdata[31:8]};
  assign hit    = (paddr[11:9] == 3'b000);

  dig_regbank #(.AW(7), .NREG(NREG), .NSTAT(NSTAT), .STAT_BASE(7'h40), .RST_VAL(RST_VAL), .STAT_SYNC(STAT_SYNC), .RD_REG(1'b0)) u_rb (
    .clk(clk), .rst_n(rst_n),
    .addr(paddr[8:2]), .wdata(pwdata[7:0]),
    .we(psel & penable & pwrite & hit), .re(psel & penable & ~pwrite & hit),
    .rdata(rdata), .cfg(cfg), .cfg_wr(cfg_wr), .stat(stat), .stat_rd(stat_rd));

  assign prdata  = {24'h0, hit ? rdata : 8'h00};
  assign pready  = 1'b1;
  assign pslverr = 1'b0;
endmodule
