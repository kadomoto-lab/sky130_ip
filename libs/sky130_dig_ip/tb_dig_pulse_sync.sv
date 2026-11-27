`timescale 1ns/1ps
// Pulses from a 100 MHz domain to a 37 MHz domain and back the other way.
module tb_dig_pulse_sync;
  logic fclk = 0, sclk = 0, rst_n = 0;
  always #5    fclk = ~fclk;
  always #13.5 sclk = ~sclk;
  logic f2s_in = 0, f2s_busy, f2s_out;
  logic s2f_in = 0, s2f_busy, s2f_out;
  int sent_f = 0, got_s = 0, sent_s = 0, got_f = 0, errors = 0;
  dig_pulse_sync u_f2s (.src_clk(fclk), .src_rst_n(rst_n), .src_pulse(f2s_in), .src_busy(f2s_busy),
                        .dst_clk(sclk), .dst_rst_n(rst_n), .dst_pulse(f2s_out));
  dig_pulse_sync u_s2f (.src_clk(sclk), .src_rst_n(rst_n), .src_pulse(s2f_in), .src_busy(s2f_busy),
                        .dst_clk(fclk), .dst_rst_n(rst_n), .dst_pulse(s2f_out));
  always @(posedge sclk) if (f2s_out) got_s++;
  always @(posedge fclk) if (s2f_out) got_f++;
  // destination pulses must be exactly one destination cycle wide
  logic f2s_out_d = 0, s2f_out_d = 0;
  always @(posedge sclk) begin f2s_out_d <= f2s_out; if (f2s_out && f2s_out_d) begin $error("f2s pulse wider than 1 cycle"); errors++; end end
  always @(posedge fclk) begin s2f_out_d <= s2f_out; if (s2f_out && s2f_out_d) begin $error("s2f pulse wider than 1 cycle"); errors++; end end
  initial begin
    $dumpfile("wave.vcd"); $dumpvars(0, tb_dig_pulse_sync);
    #40 rst_n = 1;
    fork
      begin
        for (int i = 0; i < 20; i++) begin
          @(posedge fclk); while (f2s_busy) @(posedge fclk);
          #1 f2s_in = 1; @(posedge fclk); #1 f2s_in = 0; sent_f++;
          repeat ($urandom_range(0, 5)) @(posedge fclk);
        end
      end
      begin
        for (int i = 0; i < 15; i++) begin
          @(posedge sclk); while (s2f_busy) @(posedge sclk);
          #1 s2f_in = 1; @(posedge sclk); #1 s2f_in = 0; sent_s++;
          repeat ($urandom_range(0, 3)) @(posedge sclk);
        end
      end
    join
    #500;
    if (got_s != sent_f) begin $error("fast->slow: sent %0d got %0d", sent_f, got_s); errors++; end
    if (got_f != sent_s) begin $error("slow->fast: sent %0d got %0d", sent_s, got_f); errors++; end
    if (errors == 0) $display("PASS tb_dig_pulse_sync (%0d + %0d pulses)", sent_f, sent_s);
    $finish;
  end
endmodule
