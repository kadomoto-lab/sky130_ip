`timescale 1ns/1ps
// dig_apb_wdt: watchdog with APB3 slave, key-protected kick and lock.
// Register map (zero wait states, pslverr = 0):
//   0x00 CTRL   R/W* [0] EN, [1] WARN_IRQ_EN, [2] RST_EN
//   0x04 LOAD   R/W* [31:0] timeout in clk cycles (expires LOAD+1 cycles after a kick)
//   0x08 WARN   R/W* [31:0] early-warning count (STATUS.WARN set when COUNT passes it)
//   0x0C KICK   WO   write 0x5A5A_A5A5 to reload the counter; any other value is
//                    ignored and sets STATUS.BADKICK (reads 0)
//   0x10 COUNT  RO   current count
//   0x14 STATUS R/W1C [0] WARN, [1] TIMEOUT (watchdog expired), [2] BADKICK
//   0x18 LOCK   R/W  write 0x1ACC_E551 to unlock, any other value locks;
//                    reads [0] = 1 when locked
// * CTRL / LOAD / WARN writes are ignored while locked. After reset the
//   watchdog is disabled and unlocked: configure, enable, then lock.
// irq = STATUS.WARN & CTRL.WARN_IRQ_EN. wdt_rst (active high, RST_CYCLES long)
// on expiry when RST_EN = 1. Reset this cell with the power-on reset only, so
// STATUS.TIMEOUT tells software that the last reset came from the watchdog.
module dig_apb_wdt #(
  parameter int RST_CYCLES = 16
) (
  input  logic        clk,
  input  logic        rst_n,
  input  logic        psel,
  input  logic        penable,
  input  logic        pwrite,
  input  logic [11:0] paddr,
  input  logic [31:0] pwdata,
  output logic [31:0] prdata,
  output logic        pready,
  output logic        pslverr,
  output logic        irq,
  output logic        wdt_rst
);
  localparam logic [31:0] KICK_KEY   = 32'h5A5A_A5A5;
  localparam logic [31:0] UNLOCK_KEY = 32'h1ACC_E551;
  logic        wr, kick, locked, warn_p, tmo;
  logic [9:0]  wa;
  logic [2:0]  ctrl, st;
  logic [31:0] load, warn, count;
  logic        unused;
  assign unused = ^{paddr[1:0]};
  assign wa   = paddr[11:2];
  assign wr   = psel & penable & pwrite;
  assign kick = wr && wa == 10'h3 && pwdata == KICK_KEY;

  always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
      ctrl <= '0; load <= '1; warn <= '0; st <= '0; locked <= 1'b0;
    end else begin
      if (wr && !locked) begin
        case (wa)
          10'h0: ctrl <= pwdata[2:0];
          10'h1: load <= pwdata;
          10'h2: warn <= pwdata;
          default: ;
        endcase
      end
      if (wr && wa == 10'h6) locked <= (pwdata != UNLOCK_KEY);
      if (wr && wa == 10'h5) st <= st & ~pwdata[2:0];
      if (warn_p) st[0] <= 1'b1;
      if (tmo)    st[1] <= 1'b1;
      if (wr && wa == 10'h3 && pwdata != KICK_KEY) st[2] <= 1'b1;
    end
  end

  dig_wdt #(.RST_CYCLES(RST_CYCLES)) u_wdt (.clk(clk), .rst_n(rst_n), .en(ctrl[0]), .rst_en(ctrl[2]), .load(load),
    .warn(warn), .kick(kick), .count(count), .warn_pulse(warn_p), .timeout(tmo), .wdt_rst(wdt_rst));

  always_comb begin
    case (wa)
      10'h0:   prdata = {29'h0, ctrl};
      10'h1:   prdata = load;
      10'h2:   prdata = warn;
      10'h4:   prdata = count;
      10'h5:   prdata = {29'h0, st};
      10'h6:   prdata = {31'h0, locked};
      default: prdata = 32'h0;
    endcase
  end
  assign irq     = st[0] & ctrl[1];
  assign pready  = 1'b1;
  assign pslverr = 1'b0;
endmodule
