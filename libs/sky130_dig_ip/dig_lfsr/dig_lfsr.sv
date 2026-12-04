`timescale 1ns/1ps
// dig_lfsr: PRBS generator and checker, PRBS7 / PRBS15 / PRBS31 selectable.
//   sel = 0: PRBS7  x^7  + x^6  + 1
//   sel = 1: PRBS15 x^15 + x^14 + 1
//   sel = 2/3: PRBS31 x^31 + x^28 + 1
// Generator: one bit per clock while gen_en = 1 on gen_out (Fibonacci LFSR,
// seed all ones; gen_init reloads the seed). gen_inv inverts the output (ITU
// convention for PRBS15/31 is inverted).
// Checker: self-synchronizing. Received bits chk_in (qualified by chk_en) are
// shifted into a local LFSR and compared with the bit predicted from it.
// The checker predicts with the plain tap XOR (no all-zero escape), so one
// channel bit error always gives exactly 3 mismatches (the bit itself and the
// two taps that use it later), also when it turns the window all zero.
// chk_lock rises after 32 consecutive correct bits; it drops when 4 errors are
// seen without a run of 32 correct bits in between. Bits received while the
// checker window (last N bits) is all zero are not counted as correct, so a
// constant line never locks. Dead link: after 63 consecutive received zeros
// (more than any valid PRBS run plus one bit error, 2N-1 <= 61) the checker
// predicts 1, so every further zero is an error and the lock drops.
// chk_err pulses for every mismatching bit; chk_err_cnt counts them while
// locked (saturating), cleared by chk_clr.
// chk_inv must match the transmitter's inversion.
module dig_lfsr (
  input  logic        clk,
  input  logic        rst_n,
  input  logic [1:0]  sel,
  // generator
  input  logic        gen_en,
  input  logic        gen_init,
  input  logic        gen_inv,
  output logic        gen_out,
  // checker
  input  logic        chk_en,
  input  logic        chk_in,
  input  logic        chk_inv,
  input  logic        chk_clr,
  output logic        chk_err,
  output logic        chk_lock,
  output logic [15:0] chk_err_cnt
);
  // tap XOR and all-zero window of a 31-bit history register (bit 0 = newest)
  function automatic logic taps(input logic [30:0] s, input logic [1:0] m);
    case (m)
      2'd0:    taps = s[6]  ^ s[5];
      2'd1:    taps = s[14] ^ s[13];
      default: taps = s[30] ^ s[27];
    endcase
  endfunction
  function automatic logic zwin(input logic [30:0] s, input logic [1:0] m);
    case (m)
      2'd0:    zwin = (s[6:0]  == '0);
      2'd1:    zwin = (s[14:0] == '0);
      default: zwin = (s[30:0] == '0);
    endcase
  endfunction

  logic [30:0] gstate;
  logic        gbit;
  // all-zero state can only happen after switching sel: the generator escapes it
  assign gbit    = taps(gstate, sel) | zwin(gstate, sel);
  assign gen_out = gbit ^ gen_inv;

  always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n)        gstate <= '1;
    else if (gen_init) gstate <= '1;
    else if (gen_en)   gstate <= {gstate[29:0], gbit};
  end

  // checker
  logic [30:0] cstate;
  logic        cbit, pred, mismatch, czero, dead;
  logic [5:0]  run;     // consecutive good bits (saturates at 32)
  logic [2:0]  bad;     // errors while not in a good run
  logic [5:0]  zrun;    // consecutive received zeros (saturates at 63)
  assign cbit     = chk_in ^ chk_inv;
  assign czero    = zwin(cstate, sel);
  assign dead     = (zrun == 6'd63);
  assign pred     = taps(cstate, sel) | dead;
  assign mismatch = cbit ^ pred;

  always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
      cstate      <= '0;
      zrun        <= '0;
      run         <= '0;
      bad         <= '0;
      chk_lock    <= 1'b0;
      chk_err     <= 1'b0;
      chk_err_cnt <= '0;
    end else begin
      chk_err <= 1'b0;
      if (chk_clr) chk_err_cnt <= '0;
      if (chk_en) begin
        cstate  <= {cstate[29:0], cbit};
        chk_err <= mismatch;
        if (cbit)       zrun <= '0;
        else if (!dead) zrun <= zrun + 6'd1;
        if (mismatch) begin
          run <= '0;
          if (chk_lock && !chk_clr && chk_err_cnt != 16'hFFFF) chk_err_cnt <= chk_err_cnt + 16'd1;
          if (bad == 3'd3) begin
            chk_lock <= 1'b0;
            bad      <= '0;
          end else begin
            bad <= bad + 3'd1;
          end
        end else if (czero) begin
          run <= '0;            // no information in an all-zero window
        end else begin
          if (run != 6'd32) run <= run + 6'd1;
          if (run == 6'd31) begin
            chk_lock <= 1'b1;
            bad      <= '0;
          end
        end
      end
    end
  end
endmodule
