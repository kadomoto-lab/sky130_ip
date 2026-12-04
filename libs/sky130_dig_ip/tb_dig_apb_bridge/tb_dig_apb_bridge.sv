`timescale 1ns/1ps
// Bridge with 4 slaves: 0 = dig_apb_gpio, 1 = dig_apb_timer, 2 = tb memory
// slave with random wait states and an error address, 3 = unconnected (error).
module tb_dig_apb_bridge;
  logic clk = 0, rst_n = 0;
  logic req = 0, we = 0, ready, err;
  logic [31:0] addr = 0, wdata = 0, rdata;
  logic [3:0] be = 0;
  logic [3:0] psel; logic penable, pwrite; logic [11:0] paddr; logic [31:0] pwdata; logic [3:0] pstrb;
  logic [4*32-1:0] prdata; logic [3:0] pready, pslverr;
  logic irq0, irq1; logic [31:0] gpio_out, gpio_oe; logic [3:0] pwm;
  int errors = 0;
  always #5 clk = ~clk;

  dig_apb_bridge #(.NSLV(4), .BASE(32'h4000_0000)) dut (.clk, .rst_n, .req, .we, .addr, .wdata, .be, .rdata, .ready, .err,
      .psel, .penable, .pwrite, .paddr, .pwdata, .pstrb, .prdata, .pready, .pslverr);
  dig_apb_gpio u_gpio (.clk, .rst_n, .psel(psel[0]), .penable, .pwrite, .paddr, .pwdata, .prdata(prdata[31:0]),
      .pready(pready[0]), .pslverr(pslverr[0]), .irq(irq0), .gpio_in(gpio_out), .gpio_out, .gpio_oe);
  dig_apb_timer u_tmr (.clk, .rst_n, .psel(psel[1]), .penable, .pwrite, .paddr, .pwdata, .prdata(prdata[63:32]),
      .pready(pready[1]), .pslverr(pslverr[1]), .irq(irq1), .pwm_out(pwm));
  // slave 2: 1 KiB memory with byte strobes, 0..3 wait states, error at 0xFFC
  logic [31:0] smem [1024];
  int wait_cnt = 0;
  always @(posedge clk) begin
    if (psel[2] && penable && pready[2] && pwrite && paddr != 12'hFFC)
      for (int b = 0; b < 4; b++) if (pstrb[b]) smem[paddr[11:2]][8*b +: 8] <= pwdata[8*b +: 8];
    if (psel[2] && !penable) wait_cnt <= $urandom_range(0, 3);
    else if (psel[2] && wait_cnt > 0) wait_cnt <= wait_cnt - 1;
    // APB protocol checks: signals stable during ACCESS
  end
  assign pready[2]  = psel[2] && penable && (wait_cnt == 0);
  assign pslverr[2] = pready[2] && (paddr == 12'hFFC);
  assign prdata[95:64] = (psel[2] && penable) ? smem[paddr[11:2]] : 32'hX;
  assign prdata[127:96] = 32'h0; assign pready[3] = 1'b1; assign pslverr[3] = 1'b1;

  // APB protocol monitor
  logic [11:0] paddr_q; logic [3:0] psel_q; logic pwrite_q;
  always @(posedge clk) if (rst_n) begin
    if ($countones(psel) > 1) begin $error("more than one psel"); errors++; end
    if (penable && psel == 0) begin $error("penable without psel"); errors++; end
    if (penable && (paddr != paddr_q || psel != psel_q || pwrite != pwrite_q)) begin $error("APB signals changed in ACCESS"); errors++; end
    paddr_q <= paddr; psel_q <= psel; pwrite_q <= pwrite;
  end

  task automatic bus(input logic w, input logic [31:0] a, input logic [31:0] d, input logic [3:0] b,
                     output logic [31:0] q, output logic e);
    int n = 0;
    @(negedge clk) req = 1; we = w; addr = a; wdata = d; be = b;
    @(posedge clk); while (!ready) begin @(posedge clk); n++; if (n > 50) begin $error("timeout"); errors++; break; end end
    q = rdata; e = err;
    #1 req = 0; we = 0;
  endtask
  task automatic wr(input logic [31:0] a, input logic [31:0] d, input logic [3:0] b = 4'hF, input logic exp_err = 0);
    logic [31:0] q; logic e;
    bus(1, a, d, b, q, e);
    if (e !== exp_err) begin $error("write %h: err=%b exp %b", a, e, exp_err); errors++; end
  endtask
  task automatic rd(input logic [31:0] a, input logic [31:0] exp, input logic exp_err = 0);
    logic [31:0] q; logic e;
    bus(0, a, 0, 4'hF, q, e);
    if (e !== exp_err || (!exp_err && q !== exp)) begin $error("read %h: %h err=%b exp %h/%b", a, q, e, exp, exp_err); errors++; end
  endtask

  initial begin
    $dumpfile("wave.vcd"); $dumpvars(0, tb_dig_apb_bridge);
    #22 rst_n = 1;
    wr(32'h4000_0000, 32'hA5A5_0F0F); rd(32'h4000_0000, 32'hA5A5_0F0F);
    if (gpio_out !== 32'hA5A5_0F0F) begin $error("gpio_out"); errors++; end
    rd(32'h4000_0008, 32'hA5A5_0F0F);                    // IN reads back OUT through loopback
    wr(32'h4000_1008, 32'd1234); rd(32'h4000_1008, 32'd1234);
    rd(32'h4000_1000, 32'h0);
    for (int i = 0; i < 64; i++) wr(32'h4000_2000 + 4 * i, 32'h1111_1111 * (i % 15));
    wr(32'h4000_2004, 32'hDEAD_BEEF, 4'b0101);           // byte strobes
    rd(32'h4000_2004, 32'h11AD_11EF);
    for (int i = 2; i < 64; i++) rd(32'h4000_2000 + 4 * i, 32'h1111_1111 * (i % 15));
    rd(32'h4000_2FFC, 0, 1);                             // pslverr from slave
    wr(32'h4000_2FFC, 0, 4'hF, 1);
    rd(32'h4000_3000, 0, 1);                             // slave 3 always errors
    rd(32'h4000_4000, 0, 1);                             // beyond NSLV: decoder error
    rd(32'h5000_0000, 0, 1);                             // outside the bridge window
    rd(32'h4000_1008, 32'd1234);                         // still works after errors
    if (errors == 0) $display("PASS tb_dig_apb_bridge");
    $finish;
  end
endmodule
