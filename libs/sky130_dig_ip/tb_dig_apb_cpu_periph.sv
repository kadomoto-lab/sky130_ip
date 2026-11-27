`timescale 1ns/1ps
// tb_dig_apb_cpu_periph: dig_cpu_rv32i as the real bus master of
// dig_apb_bridge with dig_apb_gpio (slave 0, gpio_in = gpio_out loopback),
// dig_apb_timer (1), dig_apb_wdt (2) and a tb probe slave (3: random APB wait
// states, RAM at 0x000-0x0FC, read counter 0x100, write counter 0x104).
// Program (C, -O2, RV32I): GPIO OUT / SET / CLR / TGL / byte store, one APB
// access per load / store (probe counters), unmapped reads, timer and GPIO
// edge interrupts through the CPU irq, WDT enable / lock / kick / bad kick /
// unlock. tb memory: 16 KiB RAM at 0 with random 0..2 wait states (some
// combinational zero-wait), TOHOST at 0x10000000 (1 = PASS, else code + 1).
// Generated from a C program (361 words); the source is described in the
// header above; program as inline initial assignments.
module tb_dig_apb_cpu_periph;
  logic clk = 0, rst_n = 0;
  logic mem_req, mem_we, mem_ready, irq;
  logic [31:0] mem_addr, mem_wdata, mem_rdata;
  logic [3:0] mem_be;
  logic [31:0] mem [4096];
  int errors = 0, cycles = 0, napb = 0;
  always #5 clk = ~clk;

  dig_cpu_rv32i cpu (.clk, .rst_n, .mem_req, .mem_we, .mem_addr, .mem_wdata, .mem_be, .mem_rdata, .mem_ready, .irq);

  // ---- decode ----
  logic sel_apb, sel_ram, sel_dev;
  assign sel_apb = mem_addr[31:28] == 4'h4;
  assign sel_ram = mem_addr < 32'h4000;
  assign sel_dev = !sel_apb && !sel_ram;
  logic b_req, b_ready, b_err; logic [31:0] b_rdata;
  assign b_req = mem_req && sel_apb;

  // ---- bridge + slaves ----
  logic [3:0] psel, pready, pslverr; logic penable, pwrite; logic [11:0] paddr; logic [31:0] pwdata; logic [3:0] pstrb;
  logic [127:0] prdata; logic irq_g, irq_t, irq_w, wdt_rst; logic [31:0] gpio_out, gpio_oe; logic [3:0] pwm;
  dig_apb_bridge #(.NSLV(4), .BASE(32'h4000_0000)) u_br (.clk, .rst_n, .req(b_req), .we(mem_we), .addr(mem_addr),
      .wdata(mem_wdata), .be(mem_be), .rdata(b_rdata), .ready(b_ready), .err(b_err), .psel, .penable, .pwrite, .paddr,
      .pwdata, .pstrb, .prdata, .pready, .pslverr);
  dig_apb_gpio u_gpio (.clk, .rst_n, .psel(psel[0]), .penable, .pwrite, .paddr, .pwdata, .prdata(prdata[31:0]),
      .pready(pready[0]), .pslverr(pslverr[0]), .irq(irq_g), .gpio_in(gpio_out), .gpio_out, .gpio_oe);
  dig_apb_timer u_tmr (.clk, .rst_n, .psel(psel[1]), .penable, .pwrite, .paddr, .pwdata, .prdata(prdata[63:32]),
      .pready(pready[1]), .pslverr(pslverr[1]), .irq(irq_t), .pwm_out(pwm));
  dig_apb_wdt u_wdt (.clk, .rst_n, .psel(psel[2]), .penable, .pwrite, .paddr, .pwdata, .prdata(prdata[95:64]),
      .pready(pready[2]), .pslverr(pslverr[2]), .irq(irq_w), .wdt_rst);
  assign irq = irq_g | irq_t | irq_w;
  // probe slave
  logic [31:0] pmem [64]; int p_wait = 0, p_rd = 0, p_wr = 0;
  always @(posedge clk) begin
    if (psel[3] && !penable) p_wait <= $urandom_range(0, 3);
    else if (psel[3] && penable && p_wait > 0) p_wait <= p_wait - 1;
    if (psel[3] && penable && pready[3]) begin
      if (pwrite) begin
        p_wr <= p_wr + 1;
        if (paddr[11:8] == 4'h0) for (int b = 0; b < 4; b++) if (pstrb[b]) pmem[paddr[7:2]][8*b +: 8] <= pwdata[8*b +: 8];
      end else if (paddr == 12'h100) p_rd <= p_rd + 1;
    end
  end
  assign pready[3] = psel[3] && penable && (p_wait == 0);
  assign pslverr[3] = 1'b0;
  assign prdata[127:96] = !(psel[3] && penable) ? 32'hXXXX_XXXX : (paddr == 12'h100) ? p_rd :
                          (paddr == 12'h104) ? p_wr : (paddr[11:8] == 4'h0) ? pmem[paddr[7:2]] : 32'h0;

  // ---- APB monitor ----
  logic [3:0] psel_q = 0; logic pen_q = 0, rdy_q = 0; logic [11:0] paddr_q; logic pwrite_q; logic [31:0] pwdata_q;
  always @(posedge clk) if (rst_n) begin
    if ($countones(psel) > 1) begin $error("psel not one-hot"); errors++; end
    if (penable && psel == 0) begin $error("penable without psel"); errors++; end
    if (psel != 0 && penable && !(psel_q == psel && (!pen_q || !rdy_q))) begin $error("ACCESS without SETUP"); errors++; end
    if (psel_q != 0 && !(pen_q && rdy_q) && (psel != psel_q || !penable || paddr != paddr_q || pwrite != pwrite_q || pwdata != pwdata_q)) begin
      $error("APB transfer not held until pready"); errors++;
    end
    if (pen_q && rdy_q && penable) begin $error("penable high after last ACCESS cycle"); errors++; end
    if (b_ready && !b_req) begin $error("bridge ready without req"); errors++; end
    if (psel != 0 && penable && |(pready & psel)) napb++;
    psel_q <= psel; pen_q <= penable; rdy_q <= |(pready & psel); paddr_q <= paddr; pwrite_q <= pwrite; pwdata_q <= pwdata;
    if (wdt_rst) begin $error("unexpected wdt_rst"); errors++; end
  end

  // ---- RAM / tb devices with random wait states ----
  int wait_cnt = 0; logic busy = 0, zero_wait = 0;
  logic [31:0] rd_word;
  logic m_ready;
  always_comb begin
    rd_word = 32'h0;
    if (sel_ram) rd_word = mem[mem_addr[13:2]];
  end
  assign m_ready = mem_req && !sel_apb && (wait_cnt == 0) && (busy || zero_wait);
  assign mem_ready = sel_apb ? b_ready : m_ready;
  assign mem_rdata = sel_apb ? (b_ready ? b_rdata : 32'hDEADBEEF) : (m_ready ? rd_word : 32'hDEADBEEF);
  always @(posedge clk) begin
    cycles <= cycles + 1;
    if (mem_req && !sel_apb && !m_ready) begin
      if (!busy) begin busy <= 1; wait_cnt <= $urandom_range(0, 2); end
      else if (wait_cnt > 0) wait_cnt <= wait_cnt - 1;
    end
    if (mem_req && mem_ready && !sel_apb) begin
      busy <= 0; wait_cnt <= 0; zero_wait <= ($urandom_range(0, 3) == 0);
      if (mem_we) begin
        if (sel_ram) begin
          for (int b = 0; b < 4; b++) if (mem_be[b]) mem[mem_addr[13:2]][8*b +: 8] <= mem_wdata[8*b +: 8];
        end else if (mem_addr == 32'h1000_0000) begin
          if (mem_wdata == 1 && errors == 0) $display("PASS tb_dig_apb_cpu_periph (%0d cycles, %0d APB transfers)", cycles, napb);
          else $error("FAIL tb_dig_apb_cpu_periph: code %0d, bus errors %0d", mem_wdata - 1, errors);
          $finish;
        end else begin $error("write to unmapped %h", mem_addr); errors++; end
      end
    end
  end

  initial begin
    for (int i = 0; i < 4096; i++) mem[i] = 32'h0;
    for (int i = 0; i < 64; i++) pmem[i] = 32'h0;
    mem[0] = 32'h00004117;
    mem[1] = 32'h00010113;
    mem[2] = 32'h00000297;
    mem[3] = 32'h02828293;
    mem[4] = 32'h30529073;
    mem[5] = 32'h11c000ef;
    mem[6] = 32'h100002b7;
    mem[7] = 32'h00150513;
    mem[8] = 32'h00a2a023;
    mem[9] = 32'h0000006f;
    mem[10] = 32'h00000013;
    mem[11] = 32'h00000013;
    mem[12] = 32'hfc010113;
    mem[13] = 32'h00112023;
    mem[14] = 32'h00512223;
    mem[15] = 32'h00612423;
    mem[16] = 32'h00712623;
    mem[17] = 32'h00a12823;
    mem[18] = 32'h00b12a23;
    mem[19] = 32'h00c12c23;
    mem[20] = 32'h00d12e23;
    mem[21] = 32'h02e12023;
    mem[22] = 32'h02f12223;
    mem[23] = 32'h03012423;
    mem[24] = 32'h03112623;
    mem[25] = 32'h03c12823;
    mem[26] = 32'h03d12a23;
    mem[27] = 32'h03e12c23;
    mem[28] = 32'h03f12e23;
    mem[29] = 32'h050000ef;
    mem[30] = 32'h00012083;
    mem[31] = 32'h00412283;
    mem[32] = 32'h00812303;
    mem[33] = 32'h00c12383;
    mem[34] = 32'h01012503;
    mem[35] = 32'h01412583;
    mem[36] = 32'h01812603;
    mem[37] = 32'h01c12683;
    mem[38] = 32'h02012703;
    mem[39] = 32'h02412783;
    mem[40] = 32'h02812803;
    mem[41] = 32'h02c12883;
    mem[42] = 32'h03012e03;
    mem[43] = 32'h03412e83;
    mem[44] = 32'h03812f03;
    mem[45] = 32'h03c12f83;
    mem[46] = 32'h04010113;
    mem[47] = 32'h30200073;
    mem[48] = 32'h00000013;
    mem[49] = 32'h34202773;
    mem[50] = 32'h800007b7;
    mem[51] = 32'h00b78793;
    mem[52] = 32'h00f70a63;
    mem[53] = 32'h5a402783;
    mem[54] = 32'h00178793;
    mem[55] = 32'h5af02223;
    mem[56] = 32'h00008067;
    mem[57] = 32'h400017b7;
    mem[58] = 32'h0107a703;
    mem[59] = 32'h01078793;
    mem[60] = 32'h00177713;
    mem[61] = 32'h00070c63;
    mem[62] = 32'h00100713;
    mem[63] = 32'h00e7a023;
    mem[64] = 32'h5ac02783;
    mem[65] = 32'h00178793;
    mem[66] = 32'h5af02623;
    mem[67] = 32'h400007b7;
    mem[68] = 32'h0147a703;
    mem[69] = 32'h01478793;
    mem[70] = 32'h00070a63;
    mem[71] = 32'h00e7a023;
    mem[72] = 32'h5a802783;
    mem[73] = 32'h00178793;
    mem[74] = 32'h5af02423;
    mem[75] = 32'h00008067;
    mem[76] = 32'h123457b7;
    mem[77] = 32'h40000737;
    mem[78] = 32'h67878793;
    mem[79] = 32'h00f72023;
    mem[80] = 32'h00072683;
    mem[81] = 32'h00200513;
    mem[82] = 32'h3cf69863;
    mem[83] = 32'h00870793;
    mem[84] = 32'h0007a783;
    mem[85] = 32'h3ad79e63;
    mem[86] = 32'h00f00693;
    mem[87] = 32'h00d72c23;
    mem[88] = 32'h07000593;
    mem[89] = 32'h00b72e23;
    mem[90] = 32'hff000637;
    mem[91] = 32'h02c72023;
    mem[92] = 32'h00072603;
    mem[93] = 32'hed3456b7;
    mem[94] = 32'h60f68693;
    mem[95] = 32'h01870793;
    mem[96] = 32'h3ad61263;
    mem[97] = 32'h0007a683;
    mem[98] = 32'h3a069263;
    mem[99] = 32'hfab00613;
    mem[100] = 32'h00c700a3;
    mem[101] = 32'h00072703;
    mem[102] = 32'hababb7b7;
    mem[103] = 32'hbab78793;
    mem[104] = 32'h36f71e63;
    mem[105] = 32'h40003737;
    mem[106] = 32'h10070713;
    mem[107] = 32'h00000513;
    mem[108] = 32'h00800613;
    mem[109] = 32'h00072783;
    mem[110] = 32'h36a79e63;
    mem[111] = 32'h00150513;
    mem[112] = 32'hfec51ae3;
    mem[113] = 32'h00074783;
    mem[114] = 32'h34a79863;
    mem[115] = 32'h00072783;
    mem[116] = 32'h00900513;
    mem[117] = 32'h34a79263;
    mem[118] = 32'ha5a5a837;
    mem[119] = 32'h01010537;
    mem[120] = 32'h101015b7;
    mem[121] = 32'h5a580813;
    mem[122] = 32'h10150513;
    mem[123] = 32'h01058593;
    mem[124] = 32'h00000793;
    mem[125] = 32'h40003737;
    mem[126] = 32'h0107c633;
    mem[127] = 32'h00c72023;
    mem[128] = 32'h00a787b3;
    mem[129] = 32'h00470713;
    mem[130] = 32'hfeb798e3;
    mem[131] = 32'ha5a5a537;
    mem[132] = 32'h010105b7;
    mem[133] = 32'h10101837;
    mem[134] = 32'h5a550513;
    mem[135] = 32'h10158593;
    mem[136] = 32'h01080813;
    mem[137] = 32'h400037b7;
    mem[138] = 32'h0007a603;
    mem[139] = 32'h00a6c733;
    mem[140] = 32'h00b686b3;
    mem[141] = 32'h30e61463;
    mem[142] = 32'h00478793;
    mem[143] = 32'hff0696e3;
    mem[144] = 32'h400037b7;
    mem[145] = 32'h00100593;
    mem[146] = 32'h1047a703;
    mem[147] = 32'h00200513;
    mem[148] = 32'h08b7a023;
    mem[149] = 32'h08a7a223;
    mem[150] = 32'h00300613;
    mem[151] = 32'h08c78423;
    mem[152] = 32'h1047a683;
    mem[153] = 32'h00c707b3;
    mem[154] = 32'h2cf69e63;
    mem[155] = 32'h400057b7;
    mem[156] = 32'h0007a783;
    mem[157] = 32'h2c079c63;
    mem[158] = 32'h400087b7;
    mem[159] = 32'hffc78793;
    mem[160] = 32'h0007a783;
    mem[161] = 32'h2c079c63;
    mem[162] = 32'h400067b7;
    mem[163] = 32'hfff00713;
    mem[164] = 32'h00e7a023;
    mem[165] = 32'h400007b7;
    mem[166] = 32'h0007a703;
    mem[167] = 32'hababb7b7;
    mem[168] = 32'hbab78793;
    mem[169] = 32'h2af71863;
    mem[170] = 32'h400017b7;
    mem[171] = 32'hff010113;
    mem[172] = 32'h3ff00713;
    mem[173] = 32'h0007a223;
    mem[174] = 32'h400017b7;
    mem[175] = 32'h00e7a423;
    mem[176] = 32'h00800693;
    mem[177] = 32'h40001737;
    mem[178] = 32'h00d72023;
    mem[179] = 32'h00b72823;
    mem[180] = 32'h00700793;
    mem[181] = 32'h00f72023;
    mem[182] = 32'h000012b7;
    mem[183] = 32'h80028293;
    mem[184] = 32'h3042a073;
    mem[185] = 32'h30046073;
    mem[186] = 32'h00005737;
    mem[187] = 32'h00012023;
    mem[188] = 32'he1f70713;
    mem[189] = 32'h00400613;
    mem[190] = 32'h0180006f;
    mem[191] = 32'h5ac02783;
    mem[192] = 32'h00f66c63;
    mem[193] = 32'h00012783;
    mem[194] = 32'h00178793;
    mem[195] = 32'h00f12023;
    mem[196] = 32'h00012783;
    mem[197] = 32'hfef754e3;
    mem[198] = 32'h30047073;
    mem[199] = 32'h400017b7;
    mem[200] = 32'h0007a023;
    mem[201] = 32'h5ac02703;
    mem[202] = 32'h00400793;
    mem[203] = 32'h24e7f063;
    mem[204] = 32'h400017b7;
    mem[205] = 32'h0107a703;
    mem[206] = 32'h01078793;
    mem[207] = 32'h00177713;
    mem[208] = 32'h00070663;
    mem[209] = 32'h00100713;
    mem[210] = 32'h00e7a023;
    mem[211] = 32'h400007b7;
    mem[212] = 32'h0007a023;
    mem[213] = 32'hfff00613;
    mem[214] = 32'h800006b7;
    mem[215] = 32'h00c7aa23;
    mem[216] = 32'h00168693;
    mem[217] = 32'h00d7a623;
    mem[218] = 32'h00200713;
    mem[219] = 32'h00e7a823;
    mem[220] = 32'h000012b7;
    mem[221] = 32'h80028293;
    mem[222] = 32'h3042a073;
    mem[223] = 32'h30046073;
    mem[224] = 32'h80000737;
    mem[225] = 32'h00370713;
    mem[226] = 32'h400007b7;
    mem[227] = 32'h00e7ac23;
    mem[228] = 32'h00012223;
    mem[229] = 32'h0c700693;
    mem[230] = 32'h0180006f;
    mem[231] = 32'h5a802783;
    mem[232] = 32'h00079c63;
    mem[233] = 32'h00412783;
    mem[234] = 32'h00178793;
    mem[235] = 32'h00f12223;
    mem[236] = 32'h00412783;
    mem[237] = 32'hfef6d4e3;
    mem[238] = 32'h00200693;
    mem[239] = 32'h400007b7;
    mem[240] = 32'h00d7ae23;
    mem[241] = 32'h00012423;
    mem[242] = 32'h0c700693;
    mem[243] = 32'h00100613;
    mem[244] = 32'h0180006f;
    mem[245] = 32'h5a802783;
    mem[246] = 32'h00f66c63;
    mem[247] = 32'h00812783;
    mem[248] = 32'h00178793;
    mem[249] = 32'h00f12423;
    mem[250] = 32'h00812783;
    mem[251] = 32'hfef6d4e3;
    mem[252] = 32'h30047073;
    mem[253] = 32'h5a802703;
    mem[254] = 32'h00200793;
    mem[255] = 32'h16f71463;
    mem[256] = 32'h400007b7;
    mem[257] = 32'h01478793;
    mem[258] = 32'h0007a783;
    mem[259] = 32'h16079863;
    mem[260] = 32'h00001637;
    mem[261] = 32'h400027b7;
    mem[262] = 32'hbb860613;
    mem[263] = 32'h00c7a223;
    mem[264] = 32'h3e800713;
    mem[265] = 32'h400027b7;
    mem[266] = 32'h00e7a423;
    mem[267] = 32'h400028b7;
    mem[268] = 32'h00500713;
    mem[269] = 32'h00e8a023;
    mem[270] = 32'h0008ac23;
    mem[271] = 32'h0188a683;
    mem[272] = 32'h00100793;
    mem[273] = 32'h12f69863;
    mem[274] = 32'h0008a023;
    mem[275] = 32'h0008a783;
    mem[276] = 32'h12e79a63;
    mem[277] = 32'h5a5aa537;
    mem[278] = 32'h00c88813;
    mem[279] = 32'h5a550513;
    mem[280] = 32'h01088593;
    mem[281] = 32'h01400693;
    mem[282] = 32'h01300713;
    mem[283] = 32'h00a82023;
    mem[284] = 32'h00012623;
    mem[285] = 32'h0100006f;
    mem[286] = 32'h00c12783;
    mem[287] = 32'h00178793;
    mem[288] = 32'h00f12623;
    mem[289] = 32'h00c12783;
    mem[290] = 32'hfef758e3;
    mem[291] = 32'h0005a783;
    mem[292] = 32'h0ef66e63;
    mem[293] = 32'hfff68693;
    mem[294] = 32'hfc069ae3;
    mem[295] = 32'h123457b7;
    mem[296] = 32'h40002737;
    mem[297] = 32'h67878793;
    mem[298] = 32'h00f72623;
    mem[299] = 32'h400027b7;
    mem[300] = 32'h0147a603;
    mem[301] = 32'h00400693;
    mem[302] = 32'h00c70713;
    mem[303] = 32'h01478793;
    mem[304] = 32'h0cd61a63;
    mem[305] = 32'h5a5aa6b7;
    mem[306] = 32'h5a568693;
    mem[307] = 32'h00d72023;
    mem[308] = 32'h1acce6b7;
    mem[309] = 32'h00c7a023;
    mem[310] = 32'h40002737;
    mem[311] = 32'h55168693;
    mem[312] = 32'h00d72c23;
    mem[313] = 32'h0008a023;
    mem[314] = 32'h0008a703;
    mem[315] = 32'h0a071863;
    mem[316] = 32'h0007a783;
    mem[317] = 32'h0a079463;
    mem[318] = 32'h5a402503;
    mem[319] = 32'h00a03533;
    mem[320] = 32'h40a00533;
    mem[321] = 32'h01757513;
    mem[322] = 32'h01010113;
    mem[323] = 32'h00008067;
    mem[324] = 32'h00300513;
    mem[325] = 32'h00008067;
    mem[326] = 32'h00008067;
    mem[327] = 32'h00600513;
    mem[328] = 32'h00008067;
    mem[329] = 32'h00400513;
    mem[330] = 32'h00008067;
    mem[331] = 32'h00500513;
    mem[332] = 32'h00008067;
    mem[333] = 32'h00700513;
    mem[334] = 32'h00008067;
    mem[335] = 32'h00a00513;
    mem[336] = 32'h00008067;
    mem[337] = 32'h00b00513;
    mem[338] = 32'h00008067;
    mem[339] = 32'h00c00513;
    mem[340] = 32'h00008067;
    mem[341] = 32'h00e00513;
    mem[342] = 32'h00008067;
    mem[343] = 32'h00d00513;
    mem[344] = 32'h00008067;
    mem[345] = 32'h01000513;
    mem[346] = 32'hfa1ff06f;
    mem[347] = 32'h00f00513;
    mem[348] = 32'hf99ff06f;
    mem[349] = 32'h01200513;
    mem[350] = 32'hf91ff06f;
    mem[351] = 32'h01100513;
    mem[352] = 32'hf89ff06f;
    mem[353] = 32'h01300513;
    mem[354] = 32'hf81ff06f;
    mem[355] = 32'h01400513;
    mem[356] = 32'hf79ff06f;
    mem[357] = 32'h01500513;
    mem[358] = 32'hf71ff06f;
    mem[359] = 32'h01600513;
    mem[360] = 32'hf69ff06f;
  end
  initial begin
    $dumpfile("wave.vcd"); $dumpvars(1, tb_dig_apb_cpu_periph);
    #22 rst_n = 1;
    #3000000;
    $error("FAIL tb_dig_apb_cpu_periph: timeout, pc %h", cpu.pc);
    $finish;
  end
endmodule
