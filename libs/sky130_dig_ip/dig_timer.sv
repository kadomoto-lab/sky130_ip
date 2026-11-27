`timescale 1ns/1ps
// dig_timer: 32-bit timer with prescaler and compare, plus NPWM PWM channels.
//
// Prescaler: while en = 1, a tick occurs every (prescale + 1) clk cycles.
// Timer: count increments on every tick. On a tick with count == cmp, match
//   pulses for one clk cycle and count goes to 0 if auto_reload = 1 (period =
//   cmp + 1 ticks), else it keeps counting (wraps at 2^32). With
//   auto_reload = 1 the compare is count >= cmp, so lowering cmp below the
//   running count gives a match / reload on the next tick (no 2^32 run).
//   With auto_reload = 0 there is no one-shot mode: the timer keeps running
//   and matches again after 2^32 ticks; clear en in the match handler.
//   clr (one cycle) clears count and the prescaler. en = 0 holds count.
// PWM: a shared 16-bit counter pcnt counts 0 .. period on ticks (period + 1
//   ticks per PWM period). Channel i output is high while pcnt < duty[i]:
//   duty = 0 -> always low, duty > period -> always high (so 100 % duty needs
//   period <= 0xFFFE; with period = 0xFFFF the maximum is 65535/65536). period and duty are
//   taken into shadow registers at the end of each PWM period (glitch free
//   updates) and continuously while en = 0. pwm_out is registered; a disabled
//   channel (pwm_en[i] = 0) or en = 0 drives 0.
module dig_timer #(
  parameter int NPWM = 4
) (
  input  logic             clk,
  input  logic             rst_n,
  input  logic             en,
  input  logic             clr,
  input  logic [15:0]      prescale,
  input  logic [31:0]      cmp,
  input  logic             auto_reload,
  output logic [31:0]      count,
  output logic             match,
  input  logic [NPWM-1:0]  pwm_en,
  input  logic [15:0]      pwm_period,
  input  logic [NPWM*16-1:0] pwm_duty,
  output logic [NPWM-1:0]  pwm_out
);
  logic [15:0]        pre;
  logic               tick;
  logic [15:0]        pcnt, per_sh;
  logic [NPWM*16-1:0] duty_sh;
  logic               pwrap;

  assign tick  = en && (pre >= prescale);
  assign pwrap = tick && (pcnt >= per_sh);

  always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
      pre   <= '0;
      count <= '0;
      match <= 1'b0;
    end else begin
      match <= 1'b0;
      if (clr) begin
        pre   <= '0;
        count <= '0;
      end else if (en) begin
        pre <= tick ? 16'd0 : pre + 16'd1;
        if (tick) begin
          if (auto_reload ? (count >= cmp) : (count == cmp)) begin
            match <= 1'b1;
            count <= auto_reload ? 32'd0 : count + 32'd1;
          end else begin
            count <= count + 32'd1;
          end
        end
      end
    end
  end

  always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
      pcnt    <= '0;
      per_sh  <= '0;
      duty_sh <= '0;
      pwm_out <= '0;
    end else begin
      if (!en || clr) begin
        pcnt    <= '0;
        per_sh  <= pwm_period;
        duty_sh <= pwm_duty;
      end else if (tick) begin
        if (pwrap) begin
          pcnt    <= '0;
          per_sh  <= pwm_period;
          duty_sh <= pwm_duty;
        end else begin
          pcnt <= pcnt + 16'd1;
        end
      end
      for (int i = 0; i < NPWM; i++)
        pwm_out[i] <= en && pwm_en[i] && (pcnt < duty_sh[16*i +: 16]);
    end
  end
endmodule
