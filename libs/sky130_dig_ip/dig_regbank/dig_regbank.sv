`timescale 1ns/1ps
// dig_regbank: bank of NREG x 8-bit configuration / trim registers plus NSTAT
// x 8-bit read-only status inputs, on the simple register bus that the
// dig_spi_slave / dig_i2c_slave cells drive (addr, wdata, we, re, rdata).
//
// Register map (byte addresses on the reg bus):
//   0x00 .. NREG-1               : CFG[i]   read / write, reset value RST_VAL[8i+7:8i]
//   STAT_BASE .. STAT_BASE+NSTAT-1: STAT[j]  read only (writes ignored)
//   anything else                : reads 0, writes ignored
// Timing: we is a one-cycle strobe; the register updates at that clock edge.
// RD_REG selects the read path:
//   RD_REG = 0: rdata is combinational from addr (and the registers); valid in
//     the re cycle only for as long as addr is held. Use for zero-wait buses
//     (dig_apb_regbank) and slaves that sample rdata while addr is still valid.
//   RD_REG = 1: rdata is registered on re (rdata <= reg[addr] at the edge that
//     ends the re cycle) and held until the next re. REQUIRED behind
//     dig_spi_slave: it samples reg_rdata two edges after raising reg_re and
//     moves reg_addr in between (back-to-back candidate reads). Also correct
//     behind dig_i2c_slave (which holds reg_addr). One read-latency cycle.
// cfg_wr[i] pulses for one cycle when CFG[i] is written (for "apply" actions).
// stat_rd[j] pulses when STAT[j] is read (re with addr = STAT_BASE+j). Behind
// dig_spi_slave it is NOT usable for clear-on-read status: the slave's
// read-ahead also reads the unused candidate register, re-reads A+1 for even
// A, and fetches up to two registers past the last byte (N+3 reads for an
// N-byte read). Behind dig_i2c_slave (one read per byte sent) and APB (one
// read per access) it pulses exactly once per register read.
// STAT_SYNC = 1 passes stat through a 2-flop synchronizer (status coming from
// analog blocks or other clock domains); 0 if stat is already synchronous.
module dig_regbank #(
  parameter int                   AW        = 7,
  parameter int                   NREG      = 16,
  parameter int                   NSTAT     = 4,
  parameter logic [AW-1:0]        STAT_BASE = 7'h40,
  parameter logic [NREG*8-1:0]    RST_VAL   = '0,
  parameter bit                   STAT_SYNC = 1'b1,
  parameter bit                   RD_REG    = 1'b0
) (
  input  logic               clk,
  input  logic               rst_n,
  // register bus
  input  logic [AW-1:0]      addr,
  input  logic [7:0]         wdata,
  input  logic               we,
  input  logic               re,
  output logic [7:0]         rdata,
  // fabric side
  output logic [NREG*8-1:0]  cfg,
  output logic [NREG-1:0]    cfg_wr,
  input  logic [NSTAT*8-1:0] stat,
  output logic [NSTAT-1:0]   stat_rd
);
  logic [NSTAT*8-1:0] stat_s;

  generate
    if (STAT_SYNC) begin : g_sync
      dig_sync2 #(.WIDTH(NSTAT*8)) u_sync (.clk(clk), .rst_n(rst_n), .d(stat), .q(stat_s));
    end else begin : g_nosync
      assign stat_s = stat;
    end
  endgenerate

  always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
      cfg     <= RST_VAL;
      cfg_wr  <= '0;
      stat_rd <= '0;
    end else begin
      cfg_wr  <= '0;
      stat_rd <= '0;
      for (int i = 0; i < NREG; i++) begin
        if (we && addr == AW'(i)) begin
          cfg[8*i +: 8] <= wdata;
          cfg_wr[i]     <= 1'b1;
        end
      end
      for (int j = 0; j < NSTAT; j++) begin
        if (re && addr == STAT_BASE + AW'(j)) stat_rd[j] <= 1'b1;
      end
    end
  end

  logic [7:0] rmux;
  always_comb begin
    rmux = 8'h00;
    for (int i = 0; i < NREG; i++)
      if (addr == AW'(i)) rmux = cfg[8*i +: 8];
    for (int j = 0; j < NSTAT; j++)
      if (addr == STAT_BASE + AW'(j)) rmux = stat_s[8*j +: 8];
  end

  generate
    if (RD_REG) begin : g_rdreg
      logic [7:0] rdata_q;
      always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n)  rdata_q <= 8'h00;
        else if (re) rdata_q <= rmux;
      end
      assign rdata = rdata_q;
    end else begin : g_rdcomb
      assign rdata = rmux;
    end
  endgenerate
endmodule
