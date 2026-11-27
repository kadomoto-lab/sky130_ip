`timescale 1ns/1ps
// tb_dig_apb_periph_sys: independent system check of dig_apb_bridge with
// several APB slaves at once, driven by a randomized memory-bus master.
//   slave 0 = dig_apb_gpio (gpio_in = gpio_out loopback)
//   slave 1 = dig_apb_timer (kept disabled: registers are deterministic)
//   slave 2 = dig_apb_wdt   (kept disabled; key / lock / BADKICK modelled)
//   slave 3 = tb probe slave: 0..3 random wait states, 64-word RAM, read
//             counter at 0x100 (+1 per completed read: checks one read per
//             request), pslverr at 0xFF0
//   slave 4 = tb zero-wait slave returning {20'h0, paddr}
//   idx 5..7 and addresses outside BASE[31:15] must give err without APB.
// Master: like dig_cpu_rv32i (req held until ready, ready sampled
// combinationally, req dropped for >= 1 cycle) mixed with back-to-back
// requests (next request presented right at the completing edge).
// Monitors: APB3 phase rules (setup exactly 1 cycle then access, psel one-hot,
// signals held until pready, penable low after the last access cycle),
// one APB transfer per mapped request with the right fields, no APB cycle for
// unmapped, ready only while req, err == pslverr, read data vs. model.
module tb_dig_apb_periph_sys;
  localparam int NS = 5;
  logic clk = 0, rst_n = 0;
  logic req = 0, we = 0, ready, err;
  logic [31:0] addr = 0, wdata = 0, rdata;
  logic [3:0] be = 4'hF;
  logic [NS-1:0] psel; logic penable, pwrite; logic [11:0] paddr; logic [31:0] pwdata; logic [3:0] pstrb;
  logic [NS*32-1:0] prdata; logic [NS-1:0] pready, pslverr;
  logic irq_g, irq_t, irq_w, wdt_rst; logic [31:0] gpio_out, gpio_oe; logic [3:0] pwm;
  int errors = 0, cyc = 0;
  always #5 clk = ~clk;
  always @(posedge clk) cyc <= cyc + 1;

  dig_apb_bridge #(.NSLV(NS), .BASE(32'h4000_0000)) dut (.clk, .rst_n, .req, .we, .addr, .wdata, .be, .rdata, .ready,
      .err, .psel, .penable, .pwrite, .paddr, .pwdata, .pstrb, .prdata, .pready, .pslverr);
  dig_apb_gpio u_gpio (.clk, .rst_n, .psel(psel[0]), .penable, .pwrite, .paddr, .pwdata, .prdata(prdata[31:0]),
      .pready(pready[0]), .pslverr(pslverr[0]), .irq(irq_g), .gpio_in(gpio_out), .gpio_out, .gpio_oe);
  dig_apb_timer u_tmr (.clk, .rst_n, .psel(psel[1]), .penable, .pwrite, .paddr, .pwdata, .prdata(prdata[63:32]),
      .pready(pready[1]), .pslverr(pslverr[1]), .irq(irq_t), .pwm_out(pwm));
  dig_apb_wdt #(.RST_CYCLES(4)) u_wdt (.clk, .rst_n, .psel(psel[2]), .penable, .pwrite, .paddr, .pwdata,
      .prdata(prdata[95:64]), .pready(pready[2]), .pslverr(pslverr[2]), .irq(irq_w), .wdt_rst);

  // ---------------- probe slave 3 ----------------
  logic [31:0] pmem [64];
  int p_wait = 0, p_rdcnt = 0;
  logic p_inacc = 0;
  always @(posedge clk) begin
    if (psel[3] && !penable) p_wait <= $urandom_range(0, 3);
    else if (psel[3] && penable && p_wait > 0) p_wait <= p_wait - 1;
    if (psel[3] && penable && pready[3]) begin
      if (pwrite && paddr != 12'hFF0 && paddr[11:8] == 4'h0)
        for (int b = 0; b < 4; b++) if (pstrb[b]) pmem[paddr[7:2]][8*b +: 8] <= pwdata[8*b +: 8];
      if (!pwrite && paddr == 12'h100) p_rdcnt <= p_rdcnt + 1;
    end
  end
  assign pready[3]  = psel[3] && penable && (p_wait == 0);
  assign pslverr[3] = psel[3] && penable && (paddr == 12'hFF0);
  assign prdata[127:96] = !(psel[3] && penable) ? 32'hXXXX_XXXX :
                          (paddr == 12'h100) ? p_rdcnt : (paddr[11:8] == 4'h0) ? pmem[paddr[7:2]] : 32'h0;
  // ---------------- slave 4 ----------------
  assign pready[4] = 1'b1; assign pslverr[4] = 1'b0; assign prdata[159:128] = {20'h0, paddr};

  // ---------------- APB monitor ----------------
  typedef struct packed { logic [2:0] sel; logic w; logic [11:0] a; logic [31:0] d; logic [3:0] s; } apb_t;
  apb_t apb_q [$];
  logic in_setup = 0, in_access = 0, ended = 0;
  logic [NS-1:0] psel_q; logic [11:0] paddr_q; logic pwrite_q; logic [31:0] pwdata_q; logic [3:0] pstrb_q;
  function automatic int sel_idx(input logic [NS-1:0] s);
    for (int i = 0; i < NS; i++) if (s[i]) return i;
    return -1;
  endfunction
  always @(posedge clk) if (rst_n) begin
    if ($countones(psel) > 1) begin $error("psel not one-hot: %b", psel); errors++; end
    if (penable && psel == '0) begin $error("penable without psel"); errors++; end
    if (ready && !req) begin $error("ready while req = 0 (cyc %0d)", cyc); errors++; end
    if (err && !ready) begin $error("err without ready (cyc %0d)", cyc); errors++; end
    // phase checks against the previous cycle
    if (in_setup) begin
      if (!(penable && psel == psel_q)) begin $error("SETUP not followed by ACCESS on same psel"); errors++; end
    end
    if (in_access && !ended) begin
      if (!(penable && psel == psel_q)) begin $error("ACCESS dropped before pready"); errors++; end
    end
    if (in_setup || (in_access && !ended)) begin
      if (paddr != paddr_q || pwrite != pwrite_q || pwdata != pwdata_q || pstrb != pstrb_q) begin
        $error("APB address/control/data changed during transfer"); errors++;
      end
    end
    if (ended && penable) begin $error("penable still high after completed access"); errors++; end
    if (psel != '0 && !penable && !(ended || !in_access)) begin $error("SETUP while ACCESS pending"); errors++; end
    if (psel != '0 && penable && !(in_setup || (in_access && !ended))) begin
      $error("ACCESS without preceding SETUP"); errors++;
    end
    in_setup  = (psel != '0) && !penable;
    in_access = (psel != '0) && penable;
    ended     = in_access && pready[sel_idx(psel)];
    if (ended) apb_q.push_back('{sel: 3'(sel_idx(psel)), w: pwrite, a: paddr, d: pwdata, s: pstrb});
    psel_q <= psel; paddr_q <= paddr; pwrite_q <= pwrite; pwdata_q <= pwdata; pstrb_q <= pstrb;
  end

  // ---------------- register model ----------------
  logic [31:0] m_out = 0, m_oe = 0, m_rie = 0, m_fie = 0;
  logic [2:0]  t_ctrl = 0; logic [15:0] t_pre = 0, t_per = 0; logic [31:0] t_cmp = '1; logic [3:0] t_pen = 0;
  logic [15:0] t_duty [4] = '{0, 0, 0, 0};
  logic [2:0]  w_ctrl = 0, w_st = 0; logic [31:0] w_load = '1, w_warn = 0; logic w_lock = 0;
  logic [31:0] m_pmem [64];
  int m_rdcnt = 0;

  // expected read value; returns 0 in known = 0 if not modelled
  function automatic logic [31:0] model_read(input logic [31:0] a, output logic known);
    logic [11:0] o = {a[11:2], 2'b00};
    known = 1;
    case (a[14:12])
      3'd0: case (o)
          12'h000: return m_out;  12'h004: return m_oe; 12'h008: return m_out;
          12'h00C: return m_rie;  12'h010: return m_fie;
          12'h014: begin known = 0; return 0; end
          default: return 0;
        endcase
      3'd1: begin
          if (o >= 12'h020 && o < 12'h030) return {16'h0, t_duty[o[3:2]]};
          case (o)
            12'h000: return {29'h0, t_ctrl}; 12'h004: return {16'h0, t_pre}; 12'h008: return t_cmp;
            12'h00C: return 0;                12'h010: return 0;             12'h014: return {28'h0, t_pen};
            12'h018: return {16'h0, t_per};
            default: return 0;
          endcase
        end
      3'd2: case (o)
          12'h000: return {29'h0, w_ctrl}; 12'h004: return w_load; 12'h008: return w_warn;
          12'h010: return w_load;          12'h014: return {29'h0, w_st}; 12'h018: return {31'h0, w_lock};
          default: return 0;
        endcase
      3'd3: begin
          if (o == 12'h100) return m_rdcnt;
          if (o[11:8] == 4'h0) return m_pmem[o[7:2]];
          return 0;
        end
      default: return {20'h0, o};
    endcase
  endfunction

  task automatic model_write(input logic [31:0] a, input logic [31:0] d, input logic [3:0] b);
    logic [11:0] o = {a[11:2], 2'b00};
    case (a[14:12])
      3'd0: case (o)
          12'h000: m_out = d; 12'h004: m_oe = d; 12'h00C: m_rie = d; 12'h010: m_fie = d;
          12'h018: m_out = m_out | d; 12'h01C: m_out = m_out & ~d; 12'h020: m_out = m_out ^ d;
          default: ;
        endcase
      3'd1: begin
          if (o >= 12'h020 && o < 12'h030) t_duty[o[3:2]] = d[15:0];
          case (o)
            12'h000: t_ctrl = d[2:0]; 12'h004: t_pre = d[15:0]; 12'h008: t_cmp = d;
            12'h014: t_pen = d[3:0];  12'h018: t_per = d[15:0];
            default: ;
          endcase
        end
      3'd2: begin
          if (!w_lock) case (o)
            12'h000: w_ctrl = d[2:0]; 12'h004: w_load = d; 12'h008: w_warn = d;
            default: ;
          endcase
          if (o == 12'h018) w_lock = (d != 32'h1ACC_E551);
          if (o == 12'h014) w_st = w_st & ~d[2:0];
          if (o == 12'h00C && d != 32'h5A5A_A5A5) w_st[2] = 1'b1;
        end
      3'd3: if (o != 12'hFF0 && o[11:8] == 4'h0)
          for (int i = 0; i < 4; i++) if (b[i]) m_pmem[o[7:2]][8*i +: 8] = d[8*i +: 8];
      default: ;
    endcase
  endtask

  // ---------------- master ----------------
  int n_xfer = 0, n_err = 0, n_b2b = 0;
  // one transfer; gap = cycles with req = 0 before it (0 = back-to-back:
  // presented right after the previous completing edge)
  task automatic xfer(input logic w, input logic [31:0] a, input logic [31:0] d, input logic [3:0] b, input int gap);
    logic [31:0] q; logic e, known, mapped, exp_err; logic [31:0] exp;
    int n = 0;
    apb_t t;
    mapped  = (a[31:15] == 17'h8000) && (a[14:12] < NS);
    exp_err = !mapped || (a[14:12] == 3'd3 && a[11:0] == 12'hFF0);
    if (gap == 0) n_b2b++;
    for (int i = 0; i < gap; i++) begin req = 0; @(posedge clk); #1; end
    req = 1; we = w; addr = a; wdata = d; be = b;
    // like the CPU: ready used combinationally in the same cycle
    forever begin
      @(negedge clk);
      if (ready) break;
      if (++n > 40) begin $error("timeout addr %h", a); errors++; break; end
    end
    q = rdata; e = err;
    exp = model_read(a, known);
    @(posedge clk); #1;
    // the APB transfer of this request ended at this edge (or none if unmapped)
    if (mapped) begin
      if (apb_q.size() != 1) begin $error("addr %h: %0d APB transfers, exp 1", a, apb_q.size()); errors++; end
      else begin
        t = apb_q.pop_front();
        if (t.sel != a[14:12] || t.w != w || t.a != {a[11:2], 2'b00} || (w && (t.d != d || t.s != b)) || (!w && t.s != 0)) begin
          $error("addr %h: wrong APB transfer sel %0d w %b a %h d %h s %h", a, t.sel, t.w, t.a, t.d, t.s); errors++;
        end
      end
    end else if (apb_q.size() != 0) begin
      $error("unmapped addr %h produced an APB transfer", a); errors++;
    end
    apb_q.delete();
    if (e !== exp_err) begin $error("addr %h we %b: err %b exp %b", a, w, e, exp_err); errors++; end
    if (!w && !exp_err && known && q !== exp) begin
      $error("read %h = %h exp %h (cyc %0d)", a, q, exp, cyc); errors++;
    end
    if (!w && !mapped && q !== 0) begin $error("unmapped read %h returned %h", a, q); errors++; end
    if (!w && mapped && a[14:12] == 3'd3 && a[11:0] == 12'h100) m_rdcnt++;
    if (w && !exp_err) model_write(a, d, b);
    n_xfer++; if (e) n_err++;
  endtask

  function automatic logic [31:0] rnd_addr();
    int k = $urandom_range(0, 99);
    logic [11:0] gofs [12] = '{12'h000, 12'h004, 12'h008, 12'h00C, 12'h010, 12'h014, 12'h018, 12'h01C, 12'h020, 12'h024, 12'h800, 12'hFFC};
    logic [11:0] tofs [14] = '{12'h000, 12'h004, 12'h008, 12'h00C, 12'h010, 12'h014, 12'h018, 12'h01C, 12'h020, 12'h024, 12'h028, 12'h02C, 12'h030, 12'h420};
    logic [11:0] wofs [9]  = '{12'h000, 12'h004, 12'h008, 12'h00C, 12'h010, 12'h014, 12'h018, 12'h01C, 12'h418};
    if (k < 20) return 32'h4000_0000 | gofs[$urandom_range(0, 11)] | 32'($urandom_range(0, 3) == 0 ? 2'b10 : 2'b00);
    if (k < 38) return 32'h4000_1000 | tofs[$urandom_range(0, 13)];
    if (k < 56) return 32'h4000_2000 | wofs[$urandom_range(0, 8)];
    if (k < 80) begin
      int r = $urandom_range(0, 9);
      if (r == 0) return 32'h4000_3FF0;
      if (r < 3) return 32'h4000_3100;
      return 32'h4000_3000 | {$urandom_range(0, 63), 2'b00};
    end
    if (k < 88) return 32'h4000_4000 | {$urandom_range(0, 1023), 2'b00};
    case ($urandom_range(0, 5))
      0: return 32'h4000_5000; 1: return 32'h4000_6004; 2: return 32'h4000_7FFC;
      3: return 32'h4000_8000; 4: return 32'h3FFF_F000; default: return 32'hC000_0000;
    endcase
  endfunction

  function automatic logic [31:0] rnd_wdata(input logic [31:0] a);
    if (a[14:12] == 3'd1 && a[11:0] == 12'h000) return {$urandom} & 32'hFFFF_FFFE; // timer stays disabled
    if (a[14:12] == 3'd2 && a[11:0] == 12'h000) return {$urandom} & 32'hFFFF_FFFE; // wdt stays disabled
    if (a[14:12] == 3'd2 && a[11:0] == 12'h00C) return ($urandom_range(0, 1)) ? 32'h5A5A_A5A5 : {$urandom};
    if (a[14:12] == 3'd2 && a[11:0] == 12'h018) return ($urandom_range(0, 1)) ? 32'h1ACC_E551 : {$urandom};
    return {$urandom};
  endfunction

  initial begin
    for (int i = 0; i < 64; i++) begin pmem[i] = 0; m_pmem[i] = 0; end
    $dumpfile("wave.vcd"); $dumpvars(0, tb_dig_apb_periph_sys);
    #22 rst_n = 1;
    @(posedge clk); #1;
    // directed: reset values through the bridge
    xfer(0, 32'h4000_1008, 0, 4'hF, 1);           // CMP resets to all ones
    xfer(0, 32'h4000_2004, 0, 4'hF, 0);           // LOAD resets to all ones
    xfer(0, 32'h4000_2010, 0, 4'hF, 0);           // COUNT = LOAD while disabled
    // directed: back-to-back across slaves, write then immediate read
    xfer(1, 32'h4000_0000, 32'h1234_5678, 4'hF, 0);
    xfer(0, 32'h4000_0008, 0, 4'hF, 0);           // IN via loopback, b2b
    xfer(1, 32'h4000_1004, 32'h0000_BEEF, 4'hF, 0);
    xfer(0, 32'h4000_1004, 0, 4'hF, 0);
    xfer(0, 32'h4000_7000, 0, 4'hF, 0);           // unmapped b2b
    xfer(0, 32'h4000_0000, 0, 4'hF, 0);           // mapped right after err
    xfer(1, 32'h4000_3FF0, 32'hFFFF_FFFF, 4'hF, 0); // slave error write, b2b
    xfer(0, 32'h4000_3FF0, 0, 4'hF, 0);
    xfer(0, 32'h4000_3100, 0, 4'hF, 0);           // read counter = 0
    xfer(0, 32'h4000_3100, 0, 4'hF, 0);           // = 1
    // random
    for (int i = 0; i < 3000; i++) begin
      logic [31:0] a; logic w; int gap; logic [3:0] b;
      a = rnd_addr();
      w = $urandom_range(0, 1);
      gap = ($urandom_range(0, 2) == 0) ? 0 : $urandom_range(1, 3);
      b = (a[14:12] == 3'd3 && $urandom_range(0, 3) == 0) ? 4'($urandom_range(1, 15)) : 4'hF;
      xfer(w, a, rnd_wdata(a), b, gap);
    end
    req = 0;
    repeat (5) @(posedge clk);
    if (irq_t || irq_w || wdt_rst) begin $error("timer / wdt irq or reset while disabled"); errors++; end
    if (errors == 0) $display("PASS tb_dig_apb_periph_sys (%0d transfers, %0d err, %0d back-to-back, %0d cycles)",
                              n_xfer, n_err, n_b2b, cyc);
    else $display("FAIL tb_dig_apb_periph_sys: %0d errors", errors);
    $finish;
  end
  initial begin #5000000; $error("FAIL: global timeout"); $finish; end
endmodule
