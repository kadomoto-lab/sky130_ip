`timescale 1ns/1ps
// Self-checking testbench for dig_spi_master: the core talks to a behavioural
// SPI slave model (all 4 modes, MSB/LSB first, 8/16/32 bit, several dividers).
// Checks MOSI data captured by the slave, MISO data returned by the core,
// the SCLK edge count, the SCLK half period, the idle level and chip selects.
module tb_dig_spi_master;
    logic clk = 0, rst_n = 0;
    logic cpol = 0, cpha = 0, lsb_first = 0;
    logic [1:0] len = 0;
    logic [15:0] div = 0;
    logic start = 0;
    logic [31:0] tx_data = 0, rx_data;
    logic busy, done;
    logic [3:0] cs_en = 0, cs_n;
    logic sclk, mosi, miso;
    int errors = 0;
    int checks = 0;

    dig_spi_master dut (.*);

    always #5 clk = ~clk;

    // ---------------- behavioural slave on cs_n[1] ----------------
    logic [31:0] s_tx = 0, s_rx = 0;
    int s_bit = 0, s_edges = 0, nb = 8;
    logic s_miso = 0;
    realtime t_last = 0, t_min = 1e9;
    assign miso = cs_n[1] ? 1'b1 : s_miso;

    function automatic int idx(input int k);
        return lsb_first ? k : nb - 1 - k;
    endfunction

    always @(negedge cs_n[1]) begin
        s_bit = 0; s_rx = 0; s_edges = 0; t_min = 1e9;
        if (!cpha) s_miso = s_tx[idx(0)];
    end

    always @(sclk) begin
        if (!cs_n[1]) begin
            if (s_edges > 0 && ($realtime - t_last) < t_min) t_min = $realtime - t_last;
            t_last = $realtime;
            s_edges++;
            if ((sclk != cpol) == !cpha) begin           // sample edge
                if (s_bit < nb) s_rx[idx(s_bit)] = mosi;
                if (cpha) s_bit++;
            end else begin                               // shift edge
                if (!cpha) begin
                    s_bit++;
                    if (s_bit < nb) s_miso = s_tx[idx(s_bit)];
                end else begin
                    if (s_bit < nb) s_miso = s_tx[idx(s_bit)];
                end
            end
        end
    end

    task automatic xfer(input logic m_cpol, input logic m_cpha, input logic m_lsb,
                        input logic [1:0] m_len, input logic [15:0] m_div,
                        input logic [31:0] mtx, input logic [31:0] stx);
        logic [31:0] mask;
        cpol = m_cpol; cpha = m_cpha; lsb_first = m_lsb; len = m_len; div = m_div;
        nb   = (m_len == 0) ? 8 : (m_len == 1) ? 16 : 32;
        mask = (nb == 32) ? 32'hffff_ffff : ((32'h1 << nb) - 1);
        tx_data = mtx; s_tx = stx & mask;
        repeat (3) @(posedge clk);
        #1;
        if (sclk !== cpol) begin $error("idle SCLK %b, CPOL %b", sclk, cpol); errors++; end
        cs_en = 4'b0010;
        #1;
        if (cs_n !== 4'b1101) begin $error("cs_n %b", cs_n); errors++; end
        repeat (2) @(posedge clk);
        #1 start = 1;
        @(posedge clk); #1 start = 0;
        if (!busy) begin $error("busy not set"); errors++; end
        start = 1; @(posedge clk); #1 start = 0;   // start while busy: ignored
        @(posedge done); #1;
        checks++;
        if (rx_data !== (stx & mask)) begin
            $error("mode %0d lsb %0d len %0d: rx %h expected %h", {m_cpol, m_cpha}, m_lsb, nb, rx_data, stx & mask);
            errors++;
        end
        if (s_rx !== (mtx & mask)) begin
            $error("mode %0d lsb %0d len %0d: slave got %h expected %h", {m_cpol, m_cpha}, m_lsb, nb, s_rx, mtx & mask);
            errors++;
        end
        if (s_edges != 2 * nb) begin $error("%0d SCLK edges, expected %0d", s_edges, 2 * nb); errors++; end
        if (t_min < 10.0 * (m_div + 1) - 0.1) begin
            $error("SCLK half period %0t below %0d clk", t_min, m_div + 1); errors++;
        end
        @(posedge clk); #1;
        if (busy) begin $error("busy after done"); errors++; end
        if (sclk !== cpol) begin $error("SCLK not back at idle"); errors++; end
        cs_en = 4'b0000;
    endtask

    initial begin
        $dumpfile("wave.vcd");
        $dumpvars(0, tb_dig_spi_master);
        repeat (3) @(posedge clk);
        #1 rst_n = 1;
        for (int mode = 0; mode < 4; mode++)
            for (int lsb = 0; lsb < 2; lsb++)
                for (int l = 0; l < 3; l++)
                    for (int r = 0; r < 2; r++)
                        xfer(mode[1], mode[0], lsb[0], l[1:0], 16'(r * 2 + mode % 2),
                             $urandom, $urandom);
        // fixed patterns, mode 0 and 3
        xfer(0, 0, 0, 0, 0, 32'h0000_00a5, 32'h0000_003c);
        xfer(1, 1, 1, 2, 3, 32'h8000_0001, 32'hdead_beef);
        // other chip selects follow cs_en
        cs_en = 4'b1001; #1;
        if (cs_n !== 4'b0110) begin $error("cs_n mapping"); errors++; end
        cs_en = 0;
        if (errors == 0) $display("PASS tb_dig_spi_master (%0d transfers)", checks);
        else $error("FAIL tb_dig_spi_master: %0d errors", errors);
        $finish;
    end

    initial begin
        #5ms $error("timeout"); $finish;
    end
endmodule
