`timescale 1ns/1ps
// Protocol checker testbench for dig_spi_master (verifier vrf-spi), written
// independently of tb_dig_spi_master. For all four CPOL/CPHA modes, MSB/LSB
// first, 8/16/32 bit and dividers 0, 1, 3, 6 it checks against the SPI
// definition:
//   - idle SCLK = CPOL while not busy (before CS, between transfers, after)
//   - exactly 2*N SCLK edges, every half period = div+1 clk
//   - CS setup: first SCLK edge div+1 clk after start (cs_en set with start);
//     CS hold: done (CS may rise) div+1 clk after the last SCLK edge
//   - MOSI: CPHA 0 -> bit 0 valid from start, changes only on trailing edges;
//     CPHA 1 -> changes only on leading edges; MOSI is stable for the whole
//     half period before each sampling edge and does not change at it
//   - MISO is sampled exactly on the sampling edge: the tb drives the correct
//     bit only from the shift edge (+2 ns) to the sampling edge (+2 ns) and
//     the complement otherwise, so a sample on any other edge reads wrong
//   - the bit order (MSB/LSB first) on MOSI and the rx_data alignment
//   - back-to-back transfers (start in the done cycle) inside one CS frame
module tb_dig_spi_master_protocol;
    logic clk = 0, rst_n = 0;
    logic cpol = 0, cpha = 0, lsb_first = 0;
    logic [1:0] len = 0;
    logic [15:0] div = 0;
    logic start = 0;
    logic [31:0] tx_data = 0, rx_data;
    logic busy, done;
    logic [3:0] cs_en = 0, cs_n;
    logic sclk, mosi, miso = 1;
    int errors = 0, nxfer = 0;

    dig_spi_master dut (.*);
    always #5 clk = ~clk;

    // ---------------- monitor / slave model ----------------
    int nb = 8;               // bits of the running transfer
    int ecnt = 0;             // SCLK edges seen in this transfer
    int sbit = 0;             // bits sampled so far
    logic [31:0] s_tx = 0;    // what the slave sends, bit k = k-th bit on the wire
    logic [31:0] got = 0;     // MOSI bits, bit k = k-th bit on the wire
    realtime t_start = 0, t_edge = 0, t_mosi = 0, t_samp = 0, t_first = 0, t_last = 0;
    logic mon = 0;            // inside a transfer
    real half = 10;
    bit chained = 0;

    always @(mosi) t_mosi = $realtime;

    always @(sclk) begin
        if (mon) begin
            realtime now;
            bit samp;
            now = $realtime;
            if (ecnt == 0) t_first = now;
            else if (now - t_edge < half - 0.01 || now - t_edge > half + 0.01) begin
                $display("ERROR: half period %0t, expected %0t (edge %0d)", now - t_edge, half, ecnt); errors++;
            end
            t_edge = now; t_last = now;
            samp = ((ecnt % 2) == int'(cpha));   // leading edges are even
            if (ecnt >= 2 * nb) begin $display("ERROR: extra SCLK edge %0d", ecnt); errors++; end
            ecnt++;
            #1;   // let MOSI settle if it changed in this time step
            if (samp) begin
                // MOSI must be stable for the whole previous half period and not change at this edge
                if (t_mosi > now - half + 0.01 && !(ecnt == 1 && cpha == 0 && t_mosi <= t_start + 0.01)) begin
                    $display("ERROR: MOSI changed at %0t, %0t before sampling edge %0d (mode %0d)",
                             t_mosi, now - t_mosi, ecnt - 1, {cpol, cpha}); errors++;
                end
                if (sbit < 32) got[sbit] = mosi;
                t_samp = now;
                sbit++;
                #1 if (sbit < nb) miso = ~s_tx[sbit];
            end else begin
                // shift edge: MOSI may change only exactly at it
                if (t_mosi > t_samp + 0.01 && t_mosi < now - 0.01 && sbit > 0) begin
                    $display("ERROR: MOSI changed at %0t between sampling and shift edge", t_mosi); errors++;
                end
                #1 if (sbit < nb) miso = s_tx[sbit];
            end
        end
    end

    // idle level check on every clk while not busy (SCLK is a register, so it
    // follows a CPOL change made while idle one clk later)
    logic cpol_d = 0;
    always @(posedge clk) cpol_d <= cpol;
    always @(negedge clk) begin
        if (rst_n && !busy && !mon && cpol_d == cpol && sclk !== cpol) begin
            $display("ERROR: idle SCLK %b, CPOL %b", sclk, cpol); errors++;
        end
    end

    function automatic logic [31:0] wire_order(input logic [31:0] v, input int n, input logic lsb);
        logic [31:0] r;
        r = 0;
        for (int k = 0; k < n; k++) r[k] = lsb ? v[k] : v[n - 1 - k];
        return r;
    endfunction

    task automatic xfer(input logic m_cpol, input logic m_cpha, input logic m_lsb,
                        input logic [1:0] m_len, input logic [15:0] m_div,
                        input logic [31:0] mtx, input logic [31:0] stx, input bit keep_cs);
        logic [31:0] mask, exp_rx;
        realtime t_done;
        nb   = (m_len == 0) ? 8 : (m_len == 1) ? 16 : 32;
        mask = (nb == 32) ? 32'hffff_ffff : ((32'h1 << nb) - 1);
        // configuration may change while idle; the idle level must follow CPOL
        if (chained) begin
            cpol = m_cpol; cpha = m_cpha; lsb_first = m_lsb; len = m_len; div = m_div;
        end else begin
            @(negedge clk);
            cpol = m_cpol; cpha = m_cpha; lsb_first = m_lsb; len = m_len; div = m_div;
            @(posedge clk); @(posedge clk); #1;
            if (sclk !== cpol) begin $display("ERROR: idle SCLK after CPOL change"); errors++; end
        end
        half = 10.0 * (m_div + 1);
        s_tx = wire_order(stx, nb, m_lsb);
        exp_rx = stx & mask;
        // start: on the next posedge (or right in the done cycle when chained)
        #0;
        tx_data = mtx; start = 1; cs_en = 4'b0100;
        ecnt = 0; sbit = 0; got = 0;
        miso = m_cpha ? ~s_tx[0] : s_tx[0];
        @(posedge clk);
        t_start = $realtime; mon = 1;
        #1 start = 0;
        if (!busy) begin $display("ERROR: busy not set"); errors++; end
        if (cs_n !== 4'b1011) begin $display("ERROR: cs_n %b", cs_n); errors++; end
        while (!done) begin @(posedge clk); #1; end
        t_done = $realtime - 1;
        mon = 0;
        nxfer++;
        if (ecnt != 2 * nb) begin $display("ERROR: %0d SCLK edges, expected %0d", ecnt, 2 * nb); errors++; end
        // CS setup: first edge div+1 clk after the start edge; hold: done div+1 clk after the last edge
        if (t_first - t_start < half - 0.01 || t_first - t_start > half + 0.01) begin
            $display("ERROR: CS setup %0t, expected %0t", t_first - t_start, half); errors++;
        end
        if (t_done - t_last < half - 0.01) begin
            $display("ERROR: CS hold %0t, expected >= %0t", t_done - t_last, half); errors++;
        end
        if (sclk !== m_cpol) begin $display("ERROR: SCLK %b at done (CPOL %b)", sclk, m_cpol); errors++; end
        if (got !== wire_order(mtx, nb, m_lsb)) begin
            $display("ERROR: mode %0d lsb %0d len %0d div %0d: MOSI wire bits %h, expected %h",
                     {m_cpol, m_cpha}, m_lsb, nb, m_div, got, wire_order(mtx, nb, m_lsb)); errors++;
        end
        if (rx_data !== exp_rx) begin
            $display("ERROR: mode %0d lsb %0d len %0d div %0d: rx_data %h, expected %h",
                     {m_cpol, m_cpha}, m_lsb, nb, m_div, rx_data, exp_rx); errors++;
        end
        if (!keep_cs) begin
            cs_en = 0;
            repeat (3) @(posedge clk);
            #1;
        end else begin
            // chain: issue the next start inside the done cycle (busy is already 0)
            if (busy) begin $display("ERROR: busy in the done cycle"); errors++; end
            #3;
        end
        chained = keep_cs;
    endtask

    int divs [4] = '{0, 1, 3, 6};

    initial begin
        $dumpfile("wave.vcd");
        $dumpvars(0, tb_dig_spi_master_protocol);
        repeat (3) @(posedge clk);
        #1 rst_n = 1;
        repeat (2) @(posedge clk);
        for (int mode = 0; mode < 4; mode++)
            for (int lsb = 0; lsb < 2; lsb++)
                for (int l = 0; l < 3; l++)
                    foreach (divs[q]) begin
                        xfer(mode[1], mode[0], lsb[0], l[1:0], 16'(divs[q]), $urandom, $urandom, 0);
                        xfer(mode[1], mode[0], lsb[0], l[1:0], 16'(divs[q]), 32'h8000_0001, 32'h0000_0001, 0);
                        xfer(mode[1], mode[0], lsb[0], l[1:0], 16'(divs[q]), 32'h7fff_fffe, 32'hffff_fffe, 0);
                    end
        // len = 3 behaves as 32 bit
        xfer(0, 1, 0, 2'd3, 16'd2, 32'hc3a5_0f1e, 32'h1234_5678, 0);
        // back-to-back chained transfers inside one frame, every mode
        for (int mode = 0; mode < 4; mode++) begin
            for (int t = 0; t < 5; t++)
                xfer(mode[1], mode[0], t[0], 2'(t % 3), 16'(t % 3), $urandom, $urandom, t != 4);
        end
        if (errors == 0) $display("PASS tb_dig_spi_master_protocol (%0d transfers)", nxfer);
        else $error("FAIL tb_dig_spi_master_protocol: %0d errors", errors);
        $finish;
    end

    initial begin
        #10ms $display("ERROR: timeout"); $finish;
    end
endmodule
