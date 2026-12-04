`timescale 1ns/1ps
// Interoperability testbench (verifier vrf-spi): dig_spi_master (mode 0,
// MSB first) talks to two dig_spi_slave instances, each connected to a
// registered (1-cycle read latency) 128 x 8 register bank in the tb.
//   slave 0 on cs_n[0], clocked by the master clock clk
//   slave 1 on cs_n[2], clocked by clk_s (same frequency, 7 ns phase lag)
//   slave 2 on cs_n[3], clocked by clk_f (asynchronous, 9.3 ns period, i.e.
//   the slave clock is a bit faster than the master clock)
// MISO is shared through miso_oe. Checks multi-byte writes with auto-
// increment and wrap, multi-byte reads, transactions built from 8-, 16- and
// 32-bit master transfers, CS toggling between frames (short CS high time),
// back-to-back frames, dividers 1 (SCLK = clk/4, the slave maximum), 2, 3, 6,
// the register bus (no write during reads, reads only on the prefetch
// addresses; an N-byte read issues N+3 reads: the 2 candidates, A+1 .. A+N
// and one more prefetch A+N+1 at the end of the last byte, which the RTL
// header documents as N+2) and the bank against a model.
module tb_dig_spi_interop;
    logic clk = 0, clk_s = 0, clk_f = 0, rst_n = 0;
    logic cpol = 0, cpha = 0, lsb_first = 0;
    logic [1:0] len = 0;
    logic [15:0] div = 1;
    logic start = 0;
    logic [31:0] tx_data = 0, rx_data;
    logic busy, done;
    logic [3:0] cs_en = 0, cs_n;
    logic sclk, mosi, miso;
    int errors = 0, nframes = 0;

    always #5 clk = ~clk;
    initial begin #7; forever #5 clk_s = ~clk_s; end
    initial begin #2.3; forever #4.65 clk_f = ~clk_f; end

    dig_spi_master u_m (.*);

    // ---------------- two slaves + banks ----------------
    logic miso0, miso1, miso2, oe0, oe1, oe2;
    logic [6:0] ra0, ra1, ra2;
    logic [7:0] wd0, wd1, wd2, rd0, rd1, rd2;
    logic we0, we1, we2, re0, re1, re2;

    dig_spi_slave u_s0 (.clk(clk), .rst_n, .sclk, .mosi, .cs_n(cs_n[0]),
        .miso(miso0), .miso_oe(oe0), .reg_addr(ra0), .reg_wdata(wd0),
        .reg_we(we0), .reg_re(re0), .reg_rdata(rd0));
    dig_spi_slave u_s1 (.clk(clk_s), .rst_n, .sclk, .mosi, .cs_n(cs_n[2]),
        .miso(miso1), .miso_oe(oe1), .reg_addr(ra1), .reg_wdata(wd1),
        .reg_we(we1), .reg_re(re1), .reg_rdata(rd1));
    dig_spi_slave u_s2 (.clk(clk_f), .rst_n, .sclk, .mosi, .cs_n(cs_n[3]),
        .miso(miso2), .miso_oe(oe2), .reg_addr(ra2), .reg_wdata(wd2),
        .reg_we(we2), .reg_re(re2), .reg_rdata(rd2));

    assign miso = oe0 ? miso0 : oe1 ? miso1 : oe2 ? miso2 : 1'b1;   // pull-up when nobody drives

    logic [7:0] bank0 [128], bank1 [128], bank2 [128];
    logic [7:0] model0 [128], model1 [128], model2 [128];
    int nwe [3], nre [3];
    // allowed read addresses of the current transaction (prefetch window)
    logic [6:0] rd_lo [3];
    int rd_n [3];
    logic rd_on [3];

    always @(posedge clk) begin
        if (!rst_n) begin
            for (int i = 0; i < 128; i++) bank0[i] <= 8'(i * 7 + 3);
        end else begin
            if (we0) begin bank0[ra0] <= wd0; nwe[0]++; end
            if (re0) begin
                rd0 <= bank0[ra0]; nre[0]++;
                if (!rd_on[0] || 7'(ra0 - rd_lo[0]) > 7'(rd_n[0] + 2)) begin
                    $display("ERROR: slave0: unexpected register read @%h", ra0); errors++;
                end
            end
            if (we0 && re0) begin $display("ERROR: slave0: we and re together"); errors++; end
        end
    end
    always @(posedge clk_s) begin
        if (!rst_n) begin
            for (int i = 0; i < 128; i++) bank1[i] <= 8'(i * 11 + 5);
        end else begin
            if (we1) begin bank1[ra1] <= wd1; nwe[1]++; end
            if (re1) begin
                rd1 <= bank1[ra1]; nre[1]++;
                if (!rd_on[1] || 7'(ra1 - rd_lo[1]) > 7'(rd_n[1] + 2)) begin
                    $display("ERROR: slave1: unexpected register read @%h", ra1); errors++;
                end
            end
        end
    end

    always @(posedge clk_f) begin
        if (!rst_n) begin
            for (int i = 0; i < 128; i++) bank2[i] <= 8'(i * 13 + 9);
        end else begin
            if (we2) begin bank2[ra2] <= wd2; nwe[2]++; end
            if (re2) begin
                rd2 <= bank2[ra2]; nre[2]++;
                if (!rd_on[2] || 7'(ra2 - rd_lo[2]) > 7'(rd_n[2] + 2)) begin
                    $display("ERROR: slave2: unexpected register read @%h", ra2); errors++;
                end
            end
        end
    end

    // ---------------- master helpers ----------------
    int cs_high_clk = 4;     // CS high time between frames (clk cycles)
    int cs_setup_clk = 0;    // clk cycles between CS low and start

    task automatic xfer(input logic [1:0] l, input logic [31:0] tx, output logic [31:0] rx);
        @(posedge clk); #1;
        len = l; tx_data = tx; start = 1;
        @(posedge clk); #1 start = 0;
        while (!done) begin @(posedge clk); #1; end
        rx = rx_data;
    endtask

    function automatic int csidx(input int s);
        return s == 0 ? 0 : s == 1 ? 2 : 3;
    endfunction

    task automatic frame_begin(input int s);
        @(posedge clk); #1;
        cs_en = 4'(1 << csidx(s));
        repeat (cs_setup_clk) @(posedge clk);
    endtask

    task automatic frame_end();
        // CS rises right in the clk after done (minimum hold the core gives)
        cs_en = 4'b0000;
        repeat (cs_high_clk) @(posedge clk);
        nframes++;
    endtask

    // pack bytes into transfers: style 0 = 8-bit each, 1 = 16-bit, 2 = 32-bit,
    // 3 = random mix. Returns the received bytes.
    task automatic send_bytes(input int style, input int n, input logic [7:0] tx [40],
                              output logic [7:0] rx [40]);
        int i, k, nb;
        logic [31:0] w, r;
        i = 0;
        while (i < n) begin
            case (style)
                0: k = 1;
                1: k = 2;
                2: k = 4;
                default: begin k = $urandom % 3; k = (k == 0) ? 1 : (k == 1) ? 2 : 4; end
            endcase
            if (k > n - i) k = (n - i >= 2) ? 2 : 1;
            w = 0;
            for (int j = 0; j < k; j++) w = (w << 8) | 32'(tx[i + j]);
            xfer(k == 1 ? 2'd0 : k == 2 ? 2'd1 : 2'd2, w, r);
            for (int j = 0; j < k; j++) rx[i + j] = r[8 * (k - 1 - j) +: 8];
            i += k;
        end
    endtask

    task automatic spi_write(input int s, input int style, input logic [6:0] a, input int n,
                             input logic [7:0] d [40]);
        logic [7:0] tx [40], rx [40];
        int we_before;
        tx[0] = {1'b0, a};
        for (int i = 0; i < n; i++) tx[i + 1] = d[i];
        we_before = nwe[s];
        rd_on[s] = 0;
        frame_begin(s);
        send_bytes(style, n + 1, tx, rx);
        frame_end();
        for (int i = 0; i < n; i++) begin
            if (s == 0) model0[7'(a + i)] = d[i]; else if (s == 1) model1[7'(a + i)] = d[i]; else model2[7'(a + i)] = d[i];
        end
        repeat (4) @(posedge clk);
        if (nwe[s] - we_before != n) begin
            $display("ERROR: slave%0d write @%h x%0d: %0d register writes", s, a, n, nwe[s] - we_before);
            errors++;
        end
    endtask

    task automatic spi_read(input int s, input int style, input logic [6:0] a, input int n);
        logic [7:0] tx [40], rx [40], exp;
        int re_before, we_before;
        tx[0] = {1'b1, a};
        for (int i = 1; i <= n; i++) tx[i] = 8'($urandom);
        re_before = nre[s]; we_before = nwe[s];
        rd_lo[s] = {a[6:1], 1'b0}; rd_n[s] = n; rd_on[s] = 1;
        frame_begin(s);
        send_bytes(style, n + 1, tx, rx);
        frame_end();
        repeat (6) @(posedge clk);
        rd_on[s] = 0;
        if (rx[0] !== 8'h00) begin $display("ERROR: slave%0d: MISO %h during command byte", s, rx[0]); errors++; end
        for (int i = 0; i < n; i++) begin
            exp = (s == 0) ? model0[7'(a + i)] : (s == 1) ? model1[7'(a + i)] : model2[7'(a + i)];
            if (rx[i + 1] !== exp) begin
                $display("ERROR: slave%0d div %0d style %0d: read @%h = %h, expected %h (byte %0d of %0d)",
                       s, div, style, 7'(a + i), rx[i + 1], exp, i, n);
                errors++;
            end
        end
        if (nre[s] - re_before != n + 3) begin
            $display("ERROR: slave%0d read x%0d: %0d register reads, expected %0d", s, n, nre[s] - re_before, n + 3);
            errors++;
        end
        if (nwe[s] != we_before) begin $display("ERROR: slave%0d: register write during a read", s); errors++; end
    endtask

    logic [7:0] d [40];
    int divs [4] = '{1, 2, 3, 6};

    initial begin
        $dumpfile("wave.vcd");
        $dumpvars(0, tb_dig_spi_interop);
        nwe[0] = 0; nwe[1] = 0; nwe[2] = 0; nre[0] = 0; nre[1] = 0; nre[2] = 0;
        for (int k = 0; k < 3; k++) begin rd_on[k] = 0; rd_lo[k] = 0; rd_n[k] = 0; end
        for (int i = 0; i < 128; i++) begin model0[i] = 8'(i * 7 + 3); model1[i] = 8'(i * 11 + 5); model2[i] = 8'(i * 13 + 9); end
        repeat (4) @(posedge clk);
        #1 rst_n = 1;
        repeat (4) @(posedge clk);
        if (oe0 || oe1 || oe2) begin $display("ERROR: miso_oe while deselected"); errors++; end

        foreach (divs[q]) begin
            div = 16'(divs[q]);
            for (int s = 0; s < 3; s++) begin
                for (int style = 0; style < 4; style++) begin
                    // reads of the reset contents first (odd + even start address)
                    spi_read(s, style, 7'h21, 3);
                    spi_read(s, style, 7'h40, 2);
                    // multi-byte write with auto-increment, then read back
                    for (int i = 0; i < 40; i++) d[i] = 8'($urandom);
                    spi_write(s, style, 7'h10, 7, d);
                    spi_read(s, style, 7'h10, 7);
                    spi_read(s, style, 7'h13, 3);
                    // wrap-around 7F -> 00 (write and read)
                    for (int i = 0; i < 40; i++) d[i] = 8'($urandom);
                    spi_write(s, style, 7'h7d, 5, d);
                    spi_read(s, style, 7'h7c, 6);
                    spi_read(s, style, 7'h7f, 3);
                    // single byte
                    d[0] = 8'($urandom);
                    spi_write(s, style, 7'h55, 1, d);
                    spi_read(s, style, 7'h55, 1);
                end
                // back-to-back frames with the shortest CS high time
                cs_high_clk = 2;
                for (int t = 0; t < 12; t++) begin
                    logic [6:0] a; int n;
                    a = 7'($urandom); n = 1 + $urandom % 12;
                    for (int i = 0; i < 40; i++) d[i] = 8'($urandom);
                    if ($urandom % 2) spi_write(s, 3, a, n, d);
                    else spi_read(s, 3, a, n);
                end
                cs_high_clk = 4;
            end
        end

        // long burst: 32-byte read and write with 32-bit transfers, both slaves
        div = 1;
        for (int s = 0; s < 3; s++) begin
            for (int i = 0; i < 40; i++) d[i] = 8'($urandom);
            spi_write(s, 2, 7'h60, 35, d);
            spi_read(s, 2, 7'h60, 35);
        end

        // CS asserted in the same cycle as start (CS setup = div+1 clk)
        cs_setup_clk = 0;
        for (int i = 0; i < 40; i++) d[i] = 8'($urandom);
        spi_write(0, 2, 7'h08, 3, d);
        spi_read(0, 2, 7'h08, 3);

        // final bank contents
        repeat (10) @(posedge clk);
        for (int i = 0; i < 128; i++) begin
            if (bank0[i] !== model0[i]) begin $display("ERROR: bank0[%h] = %h, expected %h", i, bank0[i], model0[i]); errors++; end
            if (bank1[i] !== model1[i]) begin $display("ERROR: bank1[%h] = %h, expected %h", i, bank1[i], model1[i]); errors++; end
            if (bank2[i] !== model2[i]) begin $display("ERROR: bank2[%h] = %h, expected %h", i, bank2[i], model2[i]); errors++; end
        end
        if (errors == 0) $display("PASS tb_dig_spi_interop (%0d frames, %0d+%0d+%0d register writes, %0d+%0d+%0d reads)",
                                  nframes, nwe[0], nwe[1], nwe[2], nre[0], nre[1], nre[2]);
        else $error("FAIL tb_dig_spi_interop: %0d errors", errors);
        $finish;
    end

    initial begin
        #20ms $display("ERROR: timeout"); $finish;
    end
endmodule
