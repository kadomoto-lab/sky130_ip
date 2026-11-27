`timescale 1ns/1ps
// dig_pulse_sync: single-cycle pulse clock-domain crossing (toggle based).
// A one-cycle pulse on src_pulse toggles a flag in the source domain; the flag
// is synchronized with two flops into the destination domain and an edge on it
// gives a one-cycle dst_pulse. Pulses must be spaced by at least
// ~3 destination clock cycles + 1 source cycle; src_busy is high while a
// pulse is still in flight (back-to-back pulses while busy are lost only if
// they come closer than that; src_busy lets the sender check).
// Reset both domains together (src_rst_n and dst_rst_n asserted at the same
// time, e.g. one reset through a dig_reset_sync per domain): resetting only the
// source while its toggle flag is 1 gives a spurious dst_pulse, resetting only
// the destination can lose or add one pulse.
module dig_pulse_sync (
  input  logic src_clk,
  input  logic src_rst_n,
  input  logic src_pulse,
  output logic src_busy,
  input  logic dst_clk,
  input  logic dst_rst_n,
  output logic dst_pulse
);
  logic src_tgl;
  logic [2:0] dst_sr;     // [1:0] synchronizer, [2] edge-detect history
  logic [1:0] ack_sr;     // destination toggle back into source domain

  always_ff @(posedge src_clk or negedge src_rst_n) begin
    if (!src_rst_n) src_tgl <= 1'b0;
    else if (src_pulse) src_tgl <= ~src_tgl;
  end

  always_ff @(posedge dst_clk or negedge dst_rst_n) begin
    if (!dst_rst_n) dst_sr <= '0;
    else            dst_sr <= {dst_sr[1:0], src_tgl};
  end
  assign dst_pulse = dst_sr[2] ^ dst_sr[1];

  always_ff @(posedge src_clk or negedge src_rst_n) begin
    if (!src_rst_n) ack_sr <= '0;
    else            ack_sr <= {ack_sr[0], dst_sr[2]};
  end
  assign src_busy = src_tgl ^ ack_sr[1];
endmodule
