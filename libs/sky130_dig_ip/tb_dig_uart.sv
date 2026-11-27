`timescale 1ns/1ps
// Self-checking testbench for dig_uart: TX -> RX loopback at two baud
// settings (the TX waveform is also decoded by an independent tb receiver
// at the nominal bit time), FIFO full / overrun, framing error (tb-driven
// frame with a 0 stop bit), +/-3 % baud tolerance, start-bit glitch rejection.
module tb_dig_uart;
    logic clk = 0, rst_n = 0;
    logic [15:0] baud_div = 3;
    logic tx_en = 1, rx_en = 1;
    logic [7:0] tx_wdata = 0, rx_rdata;
    logic tx_push = 0, tx_full, tx_empty, tx_idle;
    logic rx_pop = 0, rx_empty, rx_full;
    logic frame_err, overrun, frame_err_clr = 0, overrun_clr = 0;
    logic txd, rxd;
    logic tb_drive = 0, tb_rxd = 1;
    int errors = 0, nrx = 0;

    assign rxd = tb_drive ? tb_rxd : txd;

    dig_uart #(.DEPTH(8)) dut (.*);

    always #5 clk = ~clk;

    // independent decoder of txd at the nominal bit time
    logic [7:0] mon_q [$];
    initial forever begin
        realtime tb;
        logic [7:0] b;
        @(negedge txd);
        tb = 10.0 * 16 * (baud_div + 1);
        #(tb / 2);
        if (txd !== 0) begin $error("TX start bit too short"); errors++; end
        for (int i = 0; i < 8; i++) begin #(tb); b[i] = txd; end
        #(tb);
        if (txd !== 1) begin $error("TX stop bit missing"); errors++; end
        mon_q.push_back(b);
    end

    task automatic push(input logic [7:0] d);
        while (tx_full) @(posedge clk);
        #1 tx_wdata = d; tx_push = 1;
        @(posedge clk); #1 tx_push = 0;
    endtask

    task automatic pop_expect(input logic [7:0] d);
        int t;
        t = 0;
        while (rx_empty) begin @(posedge clk); t++; if (t > 100000) begin $error("RX timeout"); errors++; return; end end
        #1;
        if (rx_rdata !== d) begin $error("RX %h, expected %h", rx_rdata, d); errors++; end
        nrx++;
        rx_pop = 1; @(posedge clk); #1 rx_pop = 0;
    endtask

    // tb-driven frame on rxd with a given bit time and stop bit value
    task automatic drive_frame(input logic [7:0] d, input realtime tbit, input logic stop);
        tb_rxd = 0; #(tbit);
        for (int i = 0; i < 8; i++) begin tb_rxd = d[i]; #(tbit); end
        tb_rxd = stop; #(tbit);
        tb_rxd = 1;
    endtask

    task automatic loopback(input int n);
        logic [7:0] q [$];
        mon_q.delete();
        fork
            for (int i = 0; i < n; i++) begin
                logic [7:0] d;
                d = 8'($urandom);
                q.push_back(d);
                push(d);
            end
            begin
                #1000;
                for (int i = 0; i < n; i++) begin
                    while (q.size() == 0) @(posedge clk);
                    pop_expect(q.pop_front());
                end
            end
        join
        while (!tx_idle) @(posedge clk);
        #(10.0 * 16 * (baud_div + 1) * 2);
        if (mon_q.size() != n) begin $error("tb decoder saw %0d frames, expected %0d", mon_q.size(), n); errors++; end
    endtask

    initial begin
        $dumpfile("wave.vcd");
        $dumpvars(0, tb_dig_uart);
        repeat (3) @(posedge clk);
        #1 rst_n = 1;
        if (txd !== 1 || !tx_empty || !rx_empty || !tx_idle) begin $error("reset state"); errors++; end
        #500;
        // ---- loopback at two baud settings ----
        baud_div = 3;  loopback(20);
        baud_div = 10; loopback(12);
        if (frame_err || overrun) begin $error("unexpected error flags"); errors++; end

        // ---- FIFO full + overrun: nobody pops ----
        baud_div = 1;
        for (int i = 0; i < 8; i++) push(8'(i + 8'h40));
        if (!tx_full) begin
            // the first byte may already be in the shifter
            push(8'h48);
        end
        push(8'h49);
        while (!tx_idle) @(posedge clk);
        #(10.0 * 32 * 2);
        if (!rx_full) begin $error("RX FIFO not full"); errors++; end
        if (!overrun) begin $error("overrun not flagged"); errors++; end
        for (int i = 0; i < 8; i++) pop_expect(8'(i + 8'h40));
        if (!rx_empty) begin $error("RX FIFO not empty after drain"); errors++; end
        overrun_clr = 1; @(posedge clk); #1 overrun_clr = 0;
        if (overrun) begin $error("overrun not cleared"); errors++; end

        // ---- framing error ----
        baud_div = 3;
        tb_drive = 1;
        #1000;
        drive_frame(8'ha5, 640.0, 1'b0);     // stop bit 0
        #3000;
        if (!frame_err) begin $error("framing error not flagged"); errors++; end
        if (!rx_empty) begin $error("byte with framing error was stored"); errors++; end
        frame_err_clr = 1; @(posedge clk); #1 frame_err_clr = 0;
        // break (long low) then a good frame
        tb_rxd = 0; #20000; tb_rxd = 1; #2000;
        frame_err_clr = 1; @(posedge clk); #1 frame_err_clr = 0;
        drive_frame(8'h3c, 640.0, 1'b1);
        pop_expect(8'h3c);
        // ---- baud tolerance +/- 3 % ----
        #1000;
        drive_frame(8'h96, 640.0 * 1.03, 1'b1); #700;
        drive_frame(8'h69, 640.0 * 0.97, 1'b1);
        pop_expect(8'h96);
        pop_expect(8'h69);
        // ---- glitch on idle line (< half a bit): no frame ----
        #2000;
        tb_rxd = 0; #200; tb_rxd = 1;
        #10000;
        if (!rx_empty || frame_err) begin $error("glitch produced a frame / error"); errors++; end
        // ---- rx_en = 0 ignores input ----
        rx_en = 0;
        drive_frame(8'h11, 640.0, 1'b1);
        #2000;
        if (!rx_empty) begin $error("received while rx_en = 0"); errors++; end
        rx_en = 1;
        tb_drive = 0;
        // ---- tx_en = 0 holds frames in the FIFO ----
        tx_en = 0;
        push(8'h77);
        #5000;
        if (tx_empty || txd !== 1) begin $error("transmitted while tx_en = 0"); errors++; end
        tx_en = 1;
        pop_expect(8'h77);
        if (errors == 0) $display("PASS tb_dig_uart (%0d bytes received)", nrx);
        else $error("FAIL tb_dig_uart: %0d errors", errors);
        $finish;
    end

    initial begin
        #10ms $error("timeout"); $finish;
    end
endmodule
