`timescale 1ns/1ps
// dig_sar_ctrl: synchronous successive-approximation ADC controller.
//
// Sequence (all on rising clk edges):
//   start = 1 in idle (level or pulse) -> SAMPLE phase: sample = 1 for
//     SAMPLE_CYCLES cycles; dac already shows the first trial code (midscale
//     1000...0) so the CDAC can settle.
//   CONVERT phase: N cycles, one bit per cycle, MSB first. In each cycle dac
//     shows the trial code; at the next rising edge cmp is sampled:
//       cmp = 1 (Vin > Vdac(trial)) keeps the trial bit, cmp = 0 clears it.
//   After the LSB decision dout is loaded, done pulses for one cycle and dac
//   holds the result. If start is still 1, the next conversion starts at once
//   (continuous mode), so one conversion takes SAMPLE_CYCLES + N cycles.
// The comparator (and the CDAC) must settle and resolve within one clk period
// after dac changes; a clocked comparator can be strobed on the falling clk
// edge so that cmp is stable at the rising edge. busy = 1 from start to done.
module dig_sar_ctrl #(
  parameter int N             = 8,
  parameter int SAMPLE_CYCLES = 2
) (
  input  logic         clk,
  input  logic         rst_n,
  input  logic         start,
  input  logic         cmp,
  output logic         sample,
  output logic [N-1:0] dac,
  output logic [N-1:0] dout,
  output logic         done,
  output logic         busy
);
  localparam int SW = (SAMPLE_CYCLES < 2) ? 1 : $clog2(SAMPLE_CYCLES);
  typedef enum logic [1:0] {S_IDLE, S_SAMPLE, S_CONV} state_t;
  state_t        state;
  logic [SW-1:0] scnt;
  logic [N-1:0]  trial, mask, res;

  localparam logic [N-1:0] MID = {1'b1, {(N-1){1'b0}}};
  assign res = cmp ? trial : (trial & ~mask);

  always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
      state  <= S_IDLE;
      scnt   <= '0;
      trial  <= '0;
      mask   <= '0;
      dout   <= '0;
      done   <= 1'b0;
      sample <= 1'b0;
    end else begin
      done <= 1'b0;
      case (state)
        S_IDLE: begin
          if (start) begin
            state  <= S_SAMPLE;
            sample <= 1'b1;
            scnt   <= '0;
            trial  <= MID;
            mask   <= MID;
          end
        end
        S_SAMPLE: begin
          if (scnt == SW'(SAMPLE_CYCLES - 1)) begin
            state  <= S_CONV;
            sample <= 1'b0;
          end else begin
            scnt <= scnt + SW'(1);
          end
        end
        default: begin  // S_CONV
          if (mask[0]) begin
            dout  <= res;
            done  <= 1'b1;
            trial <= res;
            if (start) begin
              state  <= S_SAMPLE;
              sample <= 1'b1;
              scnt   <= '0;
              trial  <= MID;
              mask   <= MID;
            end else begin
              state <= S_IDLE;
            end
          end else begin
            trial <= res | (mask >> 1);
            mask  <= mask >> 1;
          end
        end
      endcase
    end
  end

  assign dac  = trial;
  assign busy = (state != S_IDLE);
endmodule
