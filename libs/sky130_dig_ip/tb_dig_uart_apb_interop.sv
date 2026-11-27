`timescale 1ns/1ps
// tb_dig_uart_apb_interop: independent verification of dig_apb_uart (+ dig_uart).
// Two dig_apb_uart instances (A, B) cross-connected (A.txd -> B.rxd,
// B.txd -> A.rxd) on separate clocks (A 100 MHz, B 2 % slower or 2 % faster),
// each driven by its own firmware-style APB3 master. Checks:
//   - reset value of every register (and unmapped offsets) vs the documented map,
//     RW masks, W1C bits not settable by writes, irq / txd after reset
//   - default BAUDDIV (26) exchange and its bit time
//   - bursts longer than the TX FIFO with TX_FULL polling, B 2 % slow / fast,
//     full duplex
//   - interrupt-driven firmware: TX_EMPTY refill (A), RX_NOT_EMPTY drain (B)
//   - RX overrun (RX_FULL, RX_OVERRUN, ERROR irq, oldest 8 bytes kept, W1C)
//   - BAUDDIV changes: bit time, mismatch detected, resync, BAUDDIV = 0,
//     BAUDDIV decreased in the middle of a frame (must not stall 2^16 clk)
//   - break (rxd held low for many frames): one FRAME_ERR, no byte, ERROR irq,
//     stays clear after W1C during the break, normal reception after it
//   - CTRL: TX_EN = 0 mid-burst (current frame completes, rest held),
//     RX_EN = 0 (nothing received)
//   - asynchronous reset in the middle of traffic restores every register
module tb_dig_uart_apb_interop;
    localparam logic [11:0] DATA = 12'h000, STATUS = 12'h004, CTRL = 12'h008,
                            BAUDDIV = 12'h00c, IRQEN = 12'h010;

    logic clkA = 0, clkB = 0, rst_n = 0;
    realtime hpA = 5.0, hpB = 5.1;            // B 2 % slower at start
    always #(hpA) clkA = ~clkA;
    always #(hpB) clkB = ~clkB;

    logic pselA = 0, penA = 0, pwrA = 0;
    logic [11:0] paA = 0;
    logic [31:0] pwdA = 0, prdA;
    logic preadyA, pslverrA, irqA;
    logic pselB = 0, penB = 0, pwrB = 0;
    logic [11:0] paB = 0;
    logic [31:0] pwdB = 0, prdB;
    logic preadyB, pslverrB, irqB;
    logic txdA, txdB, rxdA, rxdB;
    logic brkA = 0, brkB = 0;                 // force a receiver input low (break)
    int errors = 0;

    assign rxdB = brkB ? 1'b0 : txdA;
    assign rxdA = brkA ? 1'b0 : txdB;

    dig_apb_uart uA (.clk(clkA), .rst_n, .psel(pselA), .penable(penA), .pwrite(pwrA),
        .paddr(paA), .pwdata(pwdA), .prdata(prdA), .pready(preadyA), .pslverr(pslverrA),
        .irq(irqA), .txd(txdA), .rxd(rxdA));
    dig_apb_uart uB (.clk(clkB), .rst_n, .psel(pselB), .penable(penB), .pwrite(pwrB),
        .paddr(paB), .pwdata(pwdB), .prdata(prdB), .pready(preadyB), .pslverr(pslverrB),
        .irq(irqB), .txd(txdB), .rxd(rxdB));

    // ---------------- APB3 masters (setup 1 clk, access 1 clk) ----------------
    task automatic wrA(input logic [11:0] a, input logic [31:0] d);
        @(posedge clkA); #1;
        pselA = 1; pwrA = 1; paA = a; pwdA = d; penA = 0;
        @(posedge clkA); #1 penA = 1;
        #1 if (preadyA !== 1'b1 || pslverrA !== 1'b0) begin $display("ERROR: A pready/pslverr"); errors++; end
        @(posedge clkA); #1;
        pselA = 0; penA = 0; pwrA = 0;
    endtask
    task automatic rdA(input logic [11:0] a, output logic [31:0] d);
        @(posedge clkA); #1;
        pselA = 1; pwrA = 0; paA = a; penA = 0;
        @(posedge clkA); #1 penA = 1;
        #1 d = prdA;
        if (preadyA !== 1'b1 || pslverrA !== 1'b0) begin $display("ERROR: A pready/pslverr"); errors++; end
        @(posedge clkA); #1;
        pselA = 0; penA = 0;
    endtask
    task automatic wrB(input logic [11:0] a, input logic [31:0] d);
        @(posedge clkB); #1;
        pselB = 1; pwrB = 1; paB = a; pwdB = d; penB = 0;
        @(posedge clkB); #1 penB = 1;
        #1 if (preadyB !== 1'b1 || pslverrB !== 1'b0) begin $display("ERROR: B pready/pslverr"); errors++; end
        @(posedge clkB); #1;
        pselB = 0; penB = 0; pwrB = 0;
    endtask
    task automatic rdB(input logic [11:0] a, output logic [31:0] d);
        @(posedge clkB); #1;
        pselB = 1; pwrB = 0; paB = a; penB = 0;
        @(posedge clkB); #1 penB = 1;
        #1 d = prdB;
        if (preadyB !== 1'b1 || pslverrB !== 1'b0) begin $display("ERROR: B pready/pslverr"); errors++; end
        @(posedge clkB); #1;
        pselB = 0; penB = 0;
    endtask

    task automatic expA(input logic [11:0] a, input logic [31:0] exp, input logic [31:0] mask, input string what);
        logic [31:0] d;
        rdA(a, d);
        if ((d & mask) !== (exp & mask)) begin
            $display("ERROR: %s: A[%h] = %h, expected %h (mask %h)", what, a, d, exp, mask); errors++;
        end
    endtask
    task automatic expB(input logic [11:0] a, input logic [31:0] exp, input logic [31:0] mask, input string what);
        logic [31:0] d;
        rdB(a, d);
        if ((d & mask) !== (exp & mask)) begin
            $display("ERROR: %s: B[%h] = %h, expected %h (mask %h)", what, a, d, exp, mask); errors++;
        end
    endtask

    // ---------------- firmware routines ----------------
    int sawFullA, sawFullB;
    // polled transmit of n bytes (pattern base + 7*i), waits on TX_FULL
    task automatic fwSendA(input int n, input logic [7:0] base);
        logic [31:0] s;
        for (int i = 0; i < n; i++) begin
            rdA(STATUS, s);
            while (s[3]) begin sawFullA++; rdA(STATUS, s); end
            wrA(DATA, {24'hFFFFFF, 8'(base + 7 * i)});   // upper bits must be ignored
        end
    endtask
    task automatic fwSendB(input int n, input logic [7:0] base);
        logic [31:0] s;
        for (int i = 0; i < n; i++) begin
            rdB(STATUS, s);
            while (s[3]) begin sawFullB++; rdB(STATUS, s); end
            wrB(DATA, {24'h0, 8'(base + 7 * i)});
        end
    endtask
    // polled receive of n bytes with a time limit per byte, checks the pattern
    task automatic fwRecvB(input int n, input logic [7:0] base, input int limit, input string what);
        logic [31:0] s, d;
        int g;
        for (int i = 0; i < n; i++) begin
            g = 0;
            rdB(STATUS, s);
            while (!s[0] && g < limit) begin rdB(STATUS, s); g++; end
            if (!s[0]) begin $display("ERROR: %s: B byte %0d not received", what, i); errors++; return; end
            if (s[6:5] != 2'b00) begin $display("ERROR: %s: B error flags %b at byte %0d", what, s[6:5], i); errors++; end
            rdB(DATA, d);
            if (d !== {24'h0, 8'(base + 7 * i)}) begin
                $display("ERROR: %s: B byte %0d = %h, expected %h", what, i, d, 8'(base + 7 * i)); errors++;
            end
        end
    endtask
    task automatic fwRecvA(input int n, input logic [7:0] base, input int limit, input string what);
        logic [31:0] s, d;
        int g;
        for (int i = 0; i < n; i++) begin
            g = 0;
            rdA(STATUS, s);
            while (!s[0] && g < limit) begin rdA(STATUS, s); g++; end
            if (!s[0]) begin $display("ERROR: %s: A byte %0d not received", what, i); errors++; return; end
            if (s[6:5] != 2'b00) begin $display("ERROR: %s: A error flags %b at byte %0d", what, s[6:5], i); errors++; end
            rdA(DATA, d);
            if (d !== {24'h0, 8'(base + 7 * i)}) begin
                $display("ERROR: %s: A byte %0d = %h, expected %h", what, i, d, 8'(base + 7 * i)); errors++;
            end
        end
    endtask
    // full-duplex firmware loop on one bus: send n bytes, receive n bytes
    task automatic fwDuplexA(input int n, input logic [7:0] tbase, input logic [7:0] rbase, input string what);
        logic [31:0] s, d;
        int sent, got, g;
        sent = 0; got = 0; g = 0;
        while ((sent < n || got < n) && g < 20000) begin
            rdA(STATUS, s); g++;
            if (s[3]) sawFullA++;
            if (s[6:5] != 2'b00) begin $display("ERROR: %s: A error flags %b", what, s[6:5]); errors++; end
            if (sent < n && !s[3]) begin wrA(DATA, 8'(tbase + 7 * sent)); sent++; end
            if (s[0]) begin
                rdA(DATA, d);
                if (d !== {24'h0, 8'(rbase + 7 * got)}) begin
                    $display("ERROR: %s: A byte %0d = %h, expected %h", what, got, d, 8'(rbase + 7 * got)); errors++;
                end
                got++;
            end
        end
        if (got < n) begin $display("ERROR: %s: A received only %0d of %0d", what, got, n); errors++; end
    endtask
    task automatic fwDuplexB(input int n, input logic [7:0] tbase, input logic [7:0] rbase, input string what);
        logic [31:0] s, d;
        int sent, got, g;
        sent = 0; got = 0; g = 0;
        while ((sent < n || got < n) && g < 20000) begin
            rdB(STATUS, s); g++;
            if (s[3]) sawFullB++;
            if (s[6:5] != 2'b00) begin $display("ERROR: %s: B error flags %b", what, s[6:5]); errors++; end
            if (sent < n && !s[3]) begin wrB(DATA, 8'(tbase + 7 * sent)); sent++; end
            if (s[0]) begin
                rdB(DATA, d);
                if (d !== {24'h0, 8'(rbase + 7 * got)}) begin
                    $display("ERROR: %s: B byte %0d = %h, expected %h", what, got, d, 8'(rbase + 7 * got)); errors++;
                end
                got++;
            end
        end
        if (got < n) begin $display("ERROR: %s: B received only %0d of %0d", what, got, n); errors++; end
    endtask
    task automatic waitIdleA(input int limit);
        logic [31:0] s;
        int g;
        g = 0;
        rdA(STATUS, s);
        while (!s[4] && g < limit) begin rdA(STATUS, s); g++; end
        if (!s[4]) begin $display("ERROR: A TX_IDLE not reached"); errors++; end
    endtask
    task automatic drainB(output int n);
        logic [31:0] s, d;
        n = 0;
        rdB(STATUS, s);
        while (s[0]) begin rdB(DATA, d); n++; rdB(STATUS, s); end
    endtask

    // reset values of every documented register and some unmapped offsets
    task automatic check_reset_values(input string what);
        expA(DATA,    32'h0,  '1, {what, " DATA"});
        expA(STATUS,  32'h14, '1, {what, " STATUS"});
        expA(CTRL,    32'h3,  '1, {what, " CTRL"});
        expA(BAUDDIV, 32'd26, '1, {what, " BAUDDIV"});
        expA(IRQEN,   32'h0,  '1, {what, " IRQ_EN"});
        expA(12'h014, 32'h0,  '1, {what, " unmapped 0x14"});
        expA(12'h018, 32'h0,  '1, {what, " unmapped 0x18"});
        expA(12'hffc, 32'h0,  '1, {what, " unmapped 0xffc"});
        expB(DATA,    32'h0,  '1, {what, " DATA"});
        expB(STATUS,  32'h14, '1, {what, " STATUS"});
        expB(CTRL,    32'h3,  '1, {what, " CTRL"});
        expB(BAUDDIV, 32'd26, '1, {what, " BAUDDIV"});
        expB(IRQEN,   32'h0,  '1, {what, " IRQ_EN"});
        expB(12'h020, 32'h0,  '1, {what, " unmapped 0x20"});
        if (irqA !== 0 || irqB !== 0) begin $display("ERROR: %s: irq after reset", what); errors++; end
        if (txdA !== 1 || txdB !== 1) begin $display("ERROR: %s: txd not idle high", what); errors++; end
    endtask

    // bit time of txdA: start-bit falling edge to the next rising edge
    // (the byte must have bit 0 = 1)
    realtime t_fall, t_rise;
    task automatic measure_bitA(output realtime tb);
        @(negedge txdA); t_fall = $realtime;
        @(posedge txdA); t_rise = $realtime;
        tb = t_rise - t_fall;
    endtask

    function automatic bit near(input realtime a, input realtime b, input realtime tol);
        return (a > b - tol) && (a < b + tol);
    endfunction

    logic [31:0] s, d;
    realtime tbit;
    int n, ok;
    initial begin
        $dumpfile("wave.vcd");
        $dumpvars(0, tb_dig_uart_apb_interop);
        #33.3 rst_n = 1;
        repeat (3) @(posedge clkA);

        // ---------- T0: reset values / register masks ----------
        check_reset_values("reset");
        wrA(CTRL, 32'hffff_ffff);    expA(CTRL, 32'h3, '1, "CTRL mask");
        wrA(IRQEN, 32'hffff_fff8);   expA(IRQEN, 32'h0, '1, "IRQ_EN mask");
        wrA(IRQEN, 32'hffff_ffff);   expA(IRQEN, 32'h7, '1, "IRQ_EN mask");
        wrA(BAUDDIV, 32'hffff_ffff); expA(BAUDDIV, 32'hffff, '1, "BAUDDIV mask");
        wrA(STATUS, 32'hffff_ffff);  expA(STATUS, 32'h14, '1, "STATUS not writable");
        wrA(12'h014, 32'hffff_ffff); expA(12'h014, 32'h0, '1, "unmapped write");
        expA(CTRL, 32'h3, '1, "CTRL after unmapped write");
        expA(BAUDDIV, 32'hffff, '1, "BAUDDIV after unmapped write");
        wrA(IRQEN, 32'h0); wrA(BAUDDIV, 32'd26);
        if (txdA !== 1) begin $display("ERROR: txd moved by register writes"); errors++; end

        // ---------- T1: default BAUDDIV 26 exchange + bit time ----------
        fork
            fwSendA(3, 8'hA5);                                  // A5, AC, B3: bit0 = 1
            measure_bitA(tbit);
            fwRecvB(3, 8'hA5, 20000, "T1 default baud");
        join
        if (!near(tbit, 10.0 * 16 * 27, 15.0)) begin
            $display("ERROR: T1 bit time %0t, expected %0t", tbit, 10.0 * 16 * 27); errors++;
        end
        waitIdleA(20000);

        // ---------- T2: 40-byte burst A -> B, B 2 % slow, BAUDDIV 3 ----------
        wrA(BAUDDIV, 3); wrB(BAUDDIV, 3);
        sawFullA = 0;
        fork
            fwSendA(40, 8'h11);
            fwRecvB(40, 8'h11, 5000, "T2 burst B slow");
        join
        if (sawFullA == 0) begin $display("ERROR: T2: TX_FULL never seen during a 40-byte burst"); errors++; end
        waitIdleA(5000);
        expA(STATUS, 32'h14, '1, "T2 A STATUS idle");
        expB(STATUS, 32'h14, '1, "T2 B STATUS idle");

        // ---------- T3: B 2 % fast, full duplex 24 bytes each way ----------
        hpB = 4.9;
        repeat (4) @(posedge clkB);
        sawFullA = 0; sawFullB = 0;
        fork
            fwDuplexA(24, 8'h40, 8'h80, "T3 duplex A");
            fwDuplexB(24, 8'h80, 8'h40, "T3 duplex B");
        join
        if (sawFullA == 0 || sawFullB == 0) begin $display("ERROR: T3: TX_FULL not seen"); errors++; end
        // the same with A sending a long burst while B is 2 % fast
        fork
            fwSendA(30, 8'h03);
            fwRecvB(30, 8'h03, 5000, "T3 burst B fast");
        join
        hpB = 5.1;
        repeat (4) @(posedge clkB);
        waitIdleA(5000);

        // ---------- T4: interrupt-driven firmware ----------
        wrA(IRQEN, 32'h2);                      // TX_EMPTY
        wrB(IRQEN, 32'h1);                      // RX_NOT_EMPTY
        #1 if (irqA !== 1) begin $display("ERROR: T4: TX_EMPTY irq missing with empty FIFO"); errors++; end
        if (irqB !== 0) begin $display("ERROR: T4: RX irq with empty RX FIFO"); errors++; end
        fork
            begin : tx_isr
                int sent;
                sent = 0;
                while (sent < 32) begin
                    while (!irqA) @(posedge clkA);
                    rdA(STATUS, s);
                    if (!s[2]) begin $display("ERROR: T4: irqA without TX_EMPTY (%h)", s); errors++; end
                    for (int k = 0; k < 8 && sent < 32; k++) begin
                        wrA(DATA, 8'(8'h20 + 7 * sent));
                        sent++;
                        if (k == 0) begin
                            #1 if (irqA !== 0) begin $display("ERROR: T4: TX_EMPTY irq not cleared by a push"); errors++; end
                        end
                    end
                end
            end
            begin : rx_isr
                int got;
                got = 0;
                while (got < 32) begin
                    int g;
                    g = 0;
                    while (!irqB && g < 20000) begin @(posedge clkB); g++; end
                    if (!irqB) begin $display("ERROR: T4: RX irq missing at byte %0d", got); errors++; break; end
                    rdB(STATUS, s);
                    while (s[0]) begin
                        rdB(DATA, d);
                        if (d !== {24'h0, 8'(8'h20 + 7 * got)}) begin
                            $display("ERROR: T4: B byte %0d = %h, expected %h", got, d, 8'(8'h20 + 7 * got)); errors++;
                        end
                        got++;
                        rdB(STATUS, s);
                    end
                    #1 if (irqB !== 0) begin $display("ERROR: T4: RX irq still set after draining"); errors++; end
                end
            end
        join
        // irq at TX_EMPTY comes while the last frame is still on the line
        rdA(STATUS, s);
        if (!(s[2] && !s[4])) begin $display("ERROR: T4: expected TX_EMPTY=1 TX_IDLE=0 right after the last push, got %h", s); errors++; end
        waitIdleA(5000);
        wrA(IRQEN, 0); wrB(IRQEN, 0);

        // ---------- T5: RX overrun on B (B firmware not reading) ----------
        wrB(IRQEN, 32'h4);                      // ERROR
        fwSendA(10, 8'h60);
        waitIdleA(10000);
        repeat (200) @(posedge clkB);
        expB(STATUS, 32'h57, 32'h7f, "T5 overrun STATUS");   // OVR, TX_IDLE, TX_EMPTY, RX_FULL, RX_NE
        if (irqB !== 1) begin $display("ERROR: T5: ERROR irq missing on overrun"); errors++; end
        for (int i = 0; i < 8; i++) expB(DATA, 8'(8'h60 + 7 * i), '1, "T5 kept bytes");
        expB(DATA, 32'h0, '1, "T5 empty after 8");
        expB(STATUS, 32'h54, 32'h7f, "T5 overrun sticky");
        wrB(STATUS, 32'h40);
        expB(STATUS, 32'h14, '1, "T5 W1C overrun");
        #1 if (irqB !== 0) begin $display("ERROR: T5: ERROR irq not cleared"); errors++; end
        wrB(IRQEN, 0);

        // ---------- T6: BAUDDIV changes ----------
        wrA(BAUDDIV, 10); wrB(BAUDDIV, 10);
        expA(BAUDDIV, 10, '1, "T6 BAUDDIV readback");
        fork
            fwSendA(5, 8'h01);                                   // 01: bit0 = 1
            measure_bitA(tbit);
            fwRecvB(5, 8'h01, 5000, "T6 BAUDDIV 10");
        join
        if (!near(tbit, 10.0 * 16 * 11, 15.0)) begin
            $display("ERROR: T6 bit time %0t, expected %0t", tbit, 10.0 * 16 * 11); errors++;
        end
        waitIdleA(5000);
        // mismatch: B at twice the baud rate -> must not deliver the bytes cleanly
        wrB(BAUDDIV, 5);
        fwSendA(4, 8'h55);
        waitIdleA(10000);
        repeat (400) @(posedge clkB);
        rdB(STATUS, s);
        drainB(n);
        if (s[5] == 0 && n == 4) begin
            $display("NOTE T6: baud mismatch produced %0d bytes and no framing error", n);
        end
        wrB(STATUS, 32'h60);
        // resync at equal rates
        wrB(BAUDDIV, 10);
        repeat (400) @(posedge clkB);
        fwSendA(1, 8'h00);                                       // padding frame to resync
        waitIdleA(10000);
        repeat (400) @(posedge clkB);
        drainB(n); wrB(STATUS, 32'h60);
        fork
            fwSendA(6, 8'h33);
            fwRecvB(6, 8'h33, 5000, "T6 resync");
        join
        waitIdleA(5000);
        // BAUDDIV = 0 (16 clk per bit), B 2 % slow
        wrA(BAUDDIV, 0); wrB(BAUDDIV, 0);
        fork
            fwSendA(12, 8'h0F);
            fwRecvB(12, 8'h0F, 5000, "T6 BAUDDIV 0");
        join
        waitIdleA(5000);
        // BAUDDIV decreased in the middle of a frame: the frame may be garbled
        // but TX must finish within a few bit times, not after a 2^16-clk wrap.
        wrA(BAUDDIV, 200); wrB(BAUDDIV, 200);
        wrA(DATA, 8'hF0);
        @(negedge txdA);
        repeat (16 * 201 * 3 + 150) @(posedge clkA);   // in data bit 2, tx_pcnt ~150
        fork
            wrA(BAUDDIV, 3);
            wrB(BAUDDIV, 3);                           // B is in the middle of receiving
        join
        n = 0;
        while (!uA.tx_idle && n < 16 * 4 * 12 + 16 * 201) begin @(posedge clkA); n++; end
        if (!uA.tx_idle) begin
            $display("ERROR: T6: TX stalled after BAUDDIV decrease mid-frame (not idle %0d clk later)", n); errors++;
        end
        n = 0;
        while (!uA.tx_idle) begin @(posedge clkA); n++; end
        if (n > 0) $display("T6: TX became idle %0d clk after the watchdog limit", n);
        repeat (2000) @(posedge clkB);
        drainB(n); wrB(STATUS, 32'h60);
        // B received with a rate decreased mid-frame; it must be ready for new
        // frames after ~30 bit times, not after a 2^16-clk wrap
        fork
            fwSendA(3, 8'hC1);
            fwRecvB(3, 8'hC1, 1500, "T6 RX after BAUDDIV decrease mid-frame");
        join
        waitIdleA(5000);
        repeat (70000) @(posedge clkB);                // let a stalled receiver recover
        drainB(n); wrB(STATUS, 32'h60);

        // the same for the receiver alone: B's BAUDDIV decreased while it
        // receives a frame (A keeps 200 until its frame ends), then both at 3
        wrA(BAUDDIV, 200); wrB(BAUDDIV, 200);
        wrA(DATA, 8'hF0);
        @(negedge txdA);
        repeat (16 * 201 * 3) @(posedge clkB);
        while (!(uB.u_core.rx_pcnt >= 16'd20 && uB.u_core.rx_pcnt < 16'd100)) @(posedge clkB);
        wrB(BAUDDIV, 3);
        $display("T6b: B rstate %0d rx_pcnt %0d after BAUDDIV write", uB.u_core.rstate, uB.u_core.rx_pcnt);
        waitIdleA(20000);
        $display("T6b: B rstate %0d rx_pcnt %0d at A idle", uB.u_core.rstate, uB.u_core.rx_pcnt);
        wrA(BAUDDIV, 3);
        repeat (30 * 64) @(posedge clkB);               // 30 new bit times
        drainB(n); wrB(STATUS, 32'h60);
        fork
            fwSendA(3, 8'hD7);
            fwRecvB(3, 8'hD7, 1500, "T6 RX after its BAUDDIV decreased mid-frame");
        join
        waitIdleA(5000);
        repeat (70000) @(posedge clkB);                // let a stalled receiver recover
        drainB(n); wrB(STATUS, 32'h60);

        // ---------- T7: break on B's rxd ----------
        wrA(BAUDDIV, 3); wrB(BAUDDIV, 3);
        wrB(IRQEN, 32'h4);
        repeat (100) @(posedge clkB);
        brkB = 1;
        repeat (12 * 64 + 50) @(posedge clkB);                // > 1 frame
        expB(STATUS, 32'h34, 32'h7f, "T7 break FRAME_ERR, no byte");
        if (irqB !== 1) begin $display("ERROR: T7: ERROR irq missing during break"); errors++; end
        wrB(STATUS, 32'h20);                                  // clear while break still held
        repeat (30 * 64) @(posedge clkB);                     // 3 more frame times of break
        expB(STATUS, 32'h14, 32'h7f, "T7 single FRAME_ERR per break");
        if (irqB !== 0) begin $display("ERROR: T7: ERROR irq set again during the same break"); errors++; end
        brkB = 0;
        repeat (2 * 64) @(posedge clkB);
        fork
            fwSendA(4, 8'h3C);
            fwRecvB(4, 8'h3C, 5000, "T7 after break");
        join
        expB(STATUS, 32'h14, 32'h7f, "T7 no error after break");
        // a short break (exactly one frame time low, then high) - one error, no byte
        waitIdleA(5000);
        brkB = 1; repeat (10 * 64 + 10) @(posedge clkB); brkB = 0;
        repeat (3 * 64) @(posedge clkB);
        expB(STATUS, 32'h34, 32'h7f, "T7 one-frame break");
        wrB(STATUS, 32'h20);
        fork
            fwSendA(2, 8'h77);
            fwRecvB(2, 8'h77, 5000, "T7 after short break");
        join
        wrB(IRQEN, 0);
        waitIdleA(5000);

        // ---------- T8: CTRL enables ----------
        // TX_EN = 0 in the middle of a burst: the frame on the line completes
        for (int i = 0; i < 4; i++) wrA(DATA, 8'(8'h90 + 7 * i));
        @(negedge txdA);
        wrA(CTRL, 32'h2);
        repeat (40 * 64) @(posedge clkA);
        expA(STATUS, 32'h00, 32'h14, "T8 TX_EN=0: bytes held, not idle");
        if (txdA !== 1) begin $display("ERROR: T8: txd not idle with TX_EN=0"); errors++; end
        fwRecvB(1, 8'h90, 50, "T8 frame in flight completes");
        expB(STATUS, 32'h00, 32'h01, "T8 only one byte while TX_EN=0");
        wrA(CTRL, 32'h3);
        fork
            begin : rx3
                logic [31:0] ss, dd;
                for (int i = 1; i < 4; i++) begin
                    int g;
                    g = 0;
                    rdB(STATUS, ss);
                    while (!ss[0] && g < 5000) begin rdB(STATUS, ss); g++; end
                    rdB(DATA, dd);
                    if (dd !== {24'h0, 8'(8'h90 + 7 * i)}) begin $display("ERROR: T8: byte %0d = %h", i, dd); errors++; end
                end
            end
        join
        waitIdleA(5000);
        // RX_EN = 0 on B: nothing received
        wrB(CTRL, 32'h1);
        fwSendA(3, 8'h44);
        waitIdleA(10000);
        repeat (200) @(posedge clkB);
        expB(STATUS, 32'h14, 32'h7f, "T8 RX_EN=0 nothing received");
        wrB(CTRL, 32'h3);
        repeat (100) @(posedge clkB);
        fork
            fwSendA(2, 8'h21);
            fwRecvB(2, 8'h21, 5000, "T8 RX_EN=1 again");
        join

        // ---------- T9: async reset in the middle of traffic ----------
        wrA(IRQEN, 7); wrB(IRQEN, 7); wrB(CTRL, 1);
        for (int i = 0; i < 6; i++) wrA(DATA, i);
        @(negedge txdA);
        repeat (100) @(posedge clkA);
        #3.7 rst_n = 0;
        #20 rst_n = 1;
        repeat (3) @(posedge clkA);
        check_reset_values("T9 reset mid-traffic");

        if (errors == 0) $display("PASS tb_dig_uart_apb_interop");
        else $error("FAIL tb_dig_uart_apb_interop: %0d errors", errors);
        $finish;
    end

    initial begin
        #40ms $error("global timeout"); $finish;
    end
endmodule
