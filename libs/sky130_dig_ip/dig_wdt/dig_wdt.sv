`timescale 1ns/1ps
// dig_wdt: watchdog timer core (count-down, one clk per count).
// While en = 0 the counter is held at load. While en = 1 it counts down by one
// per clk; kick reloads it with load. When it reaches 0 (load + 1 cycles after
// the last kick / enable) timeout pulses for one cycle, the counter reloads,
// and if rst_en = 1 wdt_rst is asserted (active high) for RST_CYCLES cycles.
// warn pulses for one cycle when the count passes the warn value (early
// warning interrupt, e.g. warn = load / 4): exactly, warn_pulse comes in the
// cycle after count == warn while counting down. Valid range 0 < warn < load:
// warn = 0 never fires (count 0 is the timeout step), warn = load fires one
// cycle after every kick, warn > load never fires.
// Connect rst_n to the power-on reset, not to the reset that wdt_rst drives.
module dig_wdt #(
  parameter int RST_CYCLES = 16
) (
  input  logic        clk,
  input  logic        rst_n,
  input  logic        en,
  input  logic        rst_en,
  input  logic [31:0] load,
  input  logic [31:0] warn,
  input  logic        kick,
  output logic [31:0] count,
  output logic        warn_pulse,
  output logic        timeout,
  output logic        wdt_rst
);
  localparam int RW = $clog2(RST_CYCLES + 1);
  logic [RW-1:0] rcnt;

  always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
      count      <= '1;
      warn_pulse <= 1'b0;
      timeout    <= 1'b0;
      rcnt       <= '0;
    end else begin
      warn_pulse <= 1'b0;
      timeout    <= 1'b0;
      if (rcnt != '0) rcnt <= rcnt - RW'(1);
      if (!en || kick) begin
        count <= load;
      end else if (count == 32'd0) begin
        count   <= load;
        timeout <= 1'b1;
        if (rst_en) rcnt <= RW'(RST_CYCLES);
      end else begin
        count <= count - 32'd1;
        if (count == warn) warn_pulse <= 1'b1;
      end
    end
  end
  assign wdt_rst = (rcnt != '0);
endmodule
