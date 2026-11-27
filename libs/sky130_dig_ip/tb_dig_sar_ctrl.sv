`timescale 1ns/1ps
// Ideal ADC model: vin in LSB units (real); comparator cmp = vin > dac.
module tb_dig_sar_ctrl;
  logic clk = 0, rst_n = 0, start = 0;
  logic s8, d8, b8, s10, d10, b10;
  logic [7:0] dac8, dout8;
  logic [9:0] dac10, dout10;
  real vin8 = 0.0, vin10 = 0.0;
  int errors = 0, nconv = 0;
  always #5 clk = ~clk;
  dig_sar_ctrl #(.N(8)) u8 (.clk, .rst_n, .start, .cmp(vin8 > real'(dac8)), .sample(s8), .dac(dac8), .dout(dout8), .done(d8), .busy(b8));
  dig_sar_ctrl #(.N(10), .SAMPLE_CYCLES(3)) u10 (.clk, .rst_n, .start, .cmp(vin10 > real'(dac10)), .sample(s10), .dac(dac10),
                                                 .dout(dout10), .done(d10), .busy(b10));
  // vin may only change while sampling (track and hold): latch at end of sample
  real h8, h10;
  task automatic conv(input real v8, input real v10);
    int t;
    int e8, e10;
    vin8 = v8; vin10 = v10;
    @(negedge clk) start = 1; @(negedge clk) start = 0;
    t = 0;
    while (!d8) begin @(negedge clk); t++; end
    if (t != 2 + 8) begin $error("8-bit conversion took %0d cycles after start", t); errors++; end
    while (!d10) @(negedge clk);
    e8 = (v8 >= 255.0) ? 255 : int'($floor(v8)); e10 = (v10 >= 1023.0) ? 1023 : int'($floor(v10));
    if (v8 <= 0.0) e8 = 0; if (v10 <= 0.0) e10 = 0;
    if (dout8 != 8'(e8))   begin $error("8b vin=%f dout=%0d exp %0d", v8, dout8, e8); errors++; end
    if (dout10 != 10'(e10)) begin $error("10b vin=%f dout=%0d exp %0d", v10, dout10, e10); errors++; end
    nconv++;
  endtask
  initial begin
    $dumpfile("wave.vcd"); $dumpvars(0, tb_dig_sar_ctrl);
    #22 rst_n = 1;
    conv(0.0, 0.0); conv(255.5, 1023.5); conv(300.0, 2000.0); conv(127.5, 511.5); conv(128.2, 512.7);
    conv(0.5, 1.5); conv(1.01, 0.99);
    for (int i = 0; i < 256; i++) conv(real'(i) + 0.5, real'(i * 4) + 2.25);
    for (int i = 0; i < 200; i++) conv(real'($urandom_range(0, 25599)) / 100.0 + 0.005, real'($urandom_range(0, 102299)) / 100.0 + 0.005);
    // continuous mode: start held high, one result every SAMPLE_CYCLES + N cycles
    vin8 = 77.3; start = 1;
    begin
      int t1, t2;
      @(posedge d8); t1 = $time; @(posedge d8); t2 = $time;
      if ((t2 - t1) / 10 != 10) begin $error("continuous period %0d", (t2 - t1) / 10); errors++; end
      if (dout8 != 77) begin $error("continuous dout %0d", dout8); errors++; end
    end
    start = 0;
    if (errors == 0) $display("PASS tb_dig_sar_ctrl (%0d conversions)", nconv);
    $finish;
  end
endmodule
