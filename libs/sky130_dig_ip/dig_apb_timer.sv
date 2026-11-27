`timescale 1ns/1ps
// dig_apb_timer: dig_timer with APB3 slave (zero wait states, pslverr = 0).
// Register map:
//   0x00 CTRL       R/W [0] EN, [1] AUTO_RELOAD, [2] IRQ_EN; [3] CLR (write 1:
//                       clears COUNT / prescaler / PWM counter, reads 0)
//   0x04 PRESCALE   R/W [15:0] tick every PRESCALE+1 clk cycles
//   0x08 CMP        R/W [31:0] compare value (period - 1 with AUTO_RELOAD)
//   0x0C COUNT      RO  [31:0]
//   0x10 STATUS     R/W1C [0] MATCH (set on compare match)
//   0x14 PWM_EN     R/W [NPWM-1:0] channel enables
//   0x18 PWM_PERIOD R/W [15:0] PWM period - 1 (in ticks)
//   0x20 + 4*i PWM_DUTY[i] R/W [15:0] high time in ticks
// irq = STATUS.MATCH & CTRL.IRQ_EN.
module dig_apb_timer #(
  parameter int NPWM = 4
) (
  input  logic            clk,
  input  logic            rst_n,
  input  logic            psel,
  input  logic            penable,
  input  logic            pwrite,
  input  logic [11:0]     paddr,
  input  logic [31:0]     pwdata,
  output logic [31:0]     prdata,
  output logic            pready,
  output logic            pslverr,
  output logic            irq,
  output logic [NPWM-1:0] pwm_out
);
  logic        wr, clr, match, st_match;
  logic [9:0]  wa;
  logic [2:0]  ctrl;
  logic [15:0] presc, period;
  logic [31:0] cmp, count;
  logic [NPWM-1:0]    pen;
  logic [NPWM*16-1:0] duty;
  logic        unused;
  assign unused = ^{paddr[1:0]};
  assign wa  = paddr[11:2];
  assign wr  = psel & penable & pwrite;
  assign clr = wr && (wa == 10'h0) && pwdata[3];

  always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
      ctrl <= '0; presc <= '0; cmp <= '1; pen <= '0; period <= '0; duty <= '0; st_match <= 1'b0;
    end else begin
      if (match) st_match <= 1'b1;
      else if (wr && wa == 10'h4 && pwdata[0]) st_match <= 1'b0;
      if (wr) begin
        case (wa)
          10'h0: ctrl   <= pwdata[2:0];
          10'h1: presc  <= pwdata[15:0];
          10'h2: cmp    <= pwdata;
          10'h5: pen    <= pwdata[NPWM-1:0];
          10'h6: period <= pwdata[15:0];
          default: ;
        endcase
        for (int i = 0; i < NPWM; i++)
          if (wa == 10'(8 + i)) duty[16*i +: 16] <= pwdata[15:0];
      end
    end
  end

  dig_timer #(.NPWM(NPWM)) u_tmr (.clk(clk), .rst_n(rst_n), .en(ctrl[0]), .clr(clr), .prescale(presc), .cmp(cmp),
    .auto_reload(ctrl[1]), .count(count), .match(match), .pwm_en(pen), .pwm_period(period), .pwm_duty(duty),
    .pwm_out(pwm_out));

  always_comb begin
    prdata = 32'h0;
    case (wa)
      10'h0: prdata = {29'h0, ctrl};
      10'h1: prdata = {16'h0, presc};
      10'h2: prdata = cmp;
      10'h3: prdata = count;
      10'h4: prdata = {31'h0, st_match};
      10'h5: prdata[NPWM-1:0] = pen;
      10'h6: prdata = {16'h0, period};
      default: ;
    endcase
    for (int i = 0; i < NPWM; i++)
      if (wa == 10'(8 + i)) prdata = {16'h0, duty[16*i +: 16]};
  end
  assign irq     = st_match & ctrl[2];
  assign pready  = 1'b1;
  assign pslverr = 1'b0;
endmodule
