`timescale 1ns/1ps
// tb_dig_apb_comms_protocol: APB3 protocol compliance of the three dig-comms
// wrappers (dig_apb_spi_master, dig_apb_i2c_master, dig_apb_uart) on ONE
// shared APB bus (shared penable / pwrite / paddr / pwdata, one psel each),
// as in a real system. Checks:
//   - a setup phase alone (psel = 1, penable = 0, even for many cycles or
//     aborted) has no effect: no register write, no FIFO push / pop, no command
//   - an access to another slave (own psel = 0, penable = 1) has no effect
//   - long setup phases still give exactly one write / one pop
//   - back-to-back transfers with psel held high: one pop each
//   - status reads have no side effects (W1C flags, RXDATA in I2C)
//   - read side effect vs. a simultaneous internal push when the RX FIFO is
//     full: a word is either kept or flagged by the overflow bit, never lost
//     silently (swept over every cycle offset; UART and SPI)
module tb_dig_apb_comms_protocol;
    localparam int SPI = 0, I2C = 1, UART = 2;
    logic clk = 0, rst_n = 0;
    logic [2:0] psel = 0;
    logic penable = 0, pwrite = 0;
    logic [11:0] paddr = 0;
    logic [31:0] pwdata = 0;
    logic [31:0] prdata_s, prdata_i, prdata_u, prdata;
    logic pready_s, pready_i, pready_u, pslverr_s, pslverr_i, pslverr_u;
    logic irq_s, irq_i, irq_u;
    logic sclk, mosi, miso;
    logic [3:0] cs_n;
    logic scl_i, scl_o_en, sda_i, sda_o_en;
    logic txd, rxd;
    int errors = 0;
    int cur;

    always #5 clk = ~clk;

    dig_apb_spi_master u_spi (.clk, .rst_n, .psel(psel[SPI]), .penable, .pwrite, .paddr, .pwdata,
        .prdata(prdata_s), .pready(pready_s), .pslverr(pslverr_s), .irq(irq_s),
        .sclk, .mosi, .miso, .cs_n);
    dig_apb_i2c_master u_i2c (.clk, .rst_n, .psel(psel[I2C]), .penable, .pwrite, .paddr, .pwdata,
        .prdata(prdata_i), .pready(pready_i), .pslverr(pslverr_i), .irq(irq_i),
        .scl_i, .scl_o_en, .sda_i, .sda_o_en);
    dig_apb_uart u_uart (.clk, .rst_n, .psel(psel[UART]), .penable, .pwrite, .paddr, .pwdata,
        .prdata(prdata_u), .pready(pready_u), .pslverr(pslverr_u), .irq(irq_u), .txd, .rxd);

    assign miso  = ~mosi;          // SPI: RX = ~TX
    assign scl_i = ~scl_o_en;      // I2C: pull-ups, no slave (NACK)
    assign sda_i = ~sda_o_en;
    assign rxd   = txd;            // UART loopback
    assign prdata = (cur == SPI) ? prdata_s : (cur == I2C) ? prdata_i : prdata_u;

    // count I2C commands started / finished (internal)
    int i2c_done_cnt = 0;
    always @(posedge clk) if (u_i2c.done) i2c_done_cnt++;

    // ---------------- APB3 master ----------------
    // nsetup: number of setup cycles (1 = legal APB3; > 1 stresses the slave)
    task automatic wr(input int sl, input logic [11:0] a, input logic [31:0] d, input int nsetup = 1);
        cur = sl;
        @(posedge clk); #1;
        psel = 0; psel[sl] = 1; pwrite = 1; paddr = a; pwdata = d; penable = 0;
        repeat (nsetup) @(posedge clk);
        #1 penable = 1;
        @(posedge clk); #1;
        psel = 0; penable = 0; pwrite = 0;
    endtask
    task automatic rd(input int sl, input logic [11:0] a, output logic [31:0] d, input int nsetup = 1);
        cur = sl;
        @(posedge clk); #1;
        psel = 0; psel[sl] = 1; pwrite = 0; paddr = a; penable = 0;
        repeat (nsetup) @(posedge clk);
        #1 penable = 1;
        #1 d = prdata;
        @(posedge clk); #1;
        psel = 0; penable = 0;
    endtask
    // two reads back to back, psel kept high (setup, access, setup, access)
    task automatic rd2(input int sl, input logic [11:0] a, output logic [31:0] d1, output logic [31:0] d2);
        cur = sl;
        @(posedge clk); #1;
        psel = 0; psel[sl] = 1; pwrite = 0; paddr = a; penable = 0;
        @(posedge clk); #1 penable = 1;
        #1 d1 = prdata;
        @(posedge clk); #1 penable = 0;              // next setup, psel stays 1
        @(posedge clk); #1 penable = 1;
        #1 d2 = prdata;
        @(posedge clk); #1;
        psel = 0; penable = 0;
    endtask
    // setup phase only (aborted transfer), n cycles
    task automatic setup_only(input int sl, input logic wr_n, input logic [11:0] a, input logic [31:0] d, input int n);
        @(posedge clk); #1;
        psel = 0; psel[sl] = 1; pwrite = wr_n; paddr = a; pwdata = d; penable = 0;
        repeat (n) @(posedge clk);
        #1 psel = 0; pwrite = 0;
    endtask
    // penable/pwrite/paddr driven for another (non-existent) slave: no psel here
    task automatic foreign_access(input logic wr_n, input logic [11:0] a, input logic [31:0] d);
        @(posedge clk); #1;
        psel = 0; pwrite = wr_n; paddr = a; pwdata = d; penable = 0;
        @(posedge clk); #1 penable = 1;
        @(posedge clk); #1;
        penable = 0; pwrite = 0;
    endtask

    task automatic expect_reg(input int sl, input logic [11:0] a, input logic [31:0] exp,
                              input logic [31:0] mask, input string what);
        logic [31:0] d;
        rd(sl, a, d);
        if ((d & mask) !== (exp & mask)) begin
            $display("ERROR: %s: slave %0d [%h] = %h, expected %h (mask %h)", what, sl, a, d, exp, mask);
            errors++;
        end
    endtask

    task automatic uart_wait_txidle();
        logic [31:0] s;
        rd(UART, 12'h004, s);
        while (!s[4]) rd(UART, 12'h004, s);
    endtask
    task automatic spi_wait_idle();
        logic [31:0] s;
        rd(SPI, 12'h010, s);
        while (s[0]) rd(SPI, 12'h010, s);
    endtask

    logic [31:0] d, d1, d2, s;
    int n, ovr, nlost_u, nlost_s, nchk_u, nchk_s;
    initial begin
        $dumpfile("wave.vcd");
        $dumpvars(0, tb_dig_apb_comms_protocol);
        repeat (3) @(posedge clk);
        #1 rst_n = 1;
        repeat (2) @(posedge clk);

        // ================= UART =================
        wr(UART, 12'h00c, 1);                                   // BAUDDIV 1: 32 clk / bit
        setup_only(UART, 1, 12'h00c, 32'h1234, 6);
        expect_reg(UART, 12'h00c, 1, '1, "UART setup-only write BAUDDIV");
        setup_only(UART, 1, 12'h000, 32'h5a, 6);
        expect_reg(UART, 12'h004, 32'h14, '1, "UART setup-only write DATA (no push)");
        foreign_access(1, 12'h008, 32'h0);                       // UART CTRL offset
        foreign_access(1, 12'h000, 32'hA5);                      // UART DATA offset
        expect_reg(UART, 12'h008, 32'h3, '1, "UART CTRL after foreign write");
        expect_reg(UART, 12'h004, 32'h14, '1, "UART no push after foreign write");
        // long setup write -> exactly one push
        wr(UART, 12'h000, 32'h81, 5);
        uart_wait_txidle();
        repeat (40) @(posedge clk);
        expect_reg(UART, 12'h004, 32'h15, '1, "UART one byte received");
        // load 4 more bytes (RX holds 5: 81, 82, 83, 84, 85)
        for (int i = 2; i <= 5; i++) wr(UART, 12'h000, 32'h80 + i);
        uart_wait_txidle();
        repeat (40) @(posedge clk);
        setup_only(UART, 0, 12'h000, 0, 8);                      // read setup only: no pop
        foreign_access(0, 12'h000, 0);                           // another slave read at 0x000
        rd(UART, 12'h000, d, 6);                                 // long setup: one pop
        if (d !== 32'h81) begin $display("ERROR: UART long-setup read %h, expected 81", d); errors++; end
        rd2(UART, 12'h000, d1, d2);
        if (d1 !== 32'h82 || d2 !== 32'h83) begin $display("ERROR: UART back-to-back reads %h %h, expected 82 83", d1, d2); errors++; end
        rd(UART, 12'h000, d);
        if (d !== 32'h84) begin $display("ERROR: UART read %h, expected 84", d); errors++; end
        rd(UART, 12'h004, s); rd(UART, 12'h004, s);              // STATUS reads: no side effect
        rd(UART, 12'h000, d);
        if (d !== 32'h85) begin $display("ERROR: UART read %h, expected 85", d); errors++; end
        expect_reg(UART, 12'h000, 32'h0, '1, "UART empty");
        // W1C flag survives reads and setup-only writes, cleared by a real write
        for (int i = 0; i < 10; i++) wr(UART, 12'h000, 32'h10 + i);  // 10 bytes -> overrun
        uart_wait_txidle();
        repeat (40) @(posedge clk);
        expect_reg(UART, 12'h004, 32'h57, '1, "UART overrun");
        expect_reg(UART, 12'h004, 32'h57, '1, "UART overrun after STATUS read");
        setup_only(UART, 1, 12'h004, 32'h60, 5);
        expect_reg(UART, 12'h004, 32'h57, '1, "UART W1C in setup only");
        foreign_access(1, 12'h004, 32'h60);
        expect_reg(UART, 12'h004, 32'h57, '1, "UART W1C by foreign access");
        for (int i = 0; i < 8; i++) expect_reg(UART, 12'h000, 32'h10 + i, '1, "UART kept bytes");
        wr(UART, 12'h004, 32'h40);
        expect_reg(UART, 12'h004, 32'h14, '1, "UART W1C");

        // race: RX FIFO full, one pop swept across the 9th frame's stop bit
        nlost_u = 0; nchk_u = 0;
        for (int off = 0; off < 340; off += 1) begin
            for (int i = 1; i <= 8; i++) wr(UART, 12'h000, i);
            uart_wait_txidle();
            repeat (40) @(posedge clk);
            wr(UART, 12'h000, 32'hE9);
            @(negedge txd);
            repeat (off) @(posedge clk);
            rd(UART, 12'h000, d);
            if (d !== 32'h1) begin $display("ERROR: UART race pop %h (off %0d)", d, off); errors++; end
            uart_wait_txidle();
            repeat (40) @(posedge clk);
            rd(UART, 12'h004, s);
            ovr = s[6];
            n = 0; d1 = 0;
            rd(UART, 12'h004, s);
            while (s[0]) begin rd(UART, 12'h000, d1); n++; rd(UART, 12'h004, s); end
            nchk_u++;
            if (!(( ovr && n == 7 && d1 == 32'h8) || (!ovr && n == 8 && d1 == 32'hE9))) begin
                nlost_u++;
                if (nlost_u <= 3) $display("ERROR: UART pop/push race off %0d: overrun %0d, %0d bytes left, last %h", off, ovr, n, d1);
                errors++;
            end
            wr(UART, 12'h004, 32'h60);
        end
        $display("UART race sweep: %0d offsets, %0d inconsistent", nchk_u, nlost_u);

        // ================= SPI =================
        wr(SPI, 12'h004, 1);                                    // DIV 1
        setup_only(SPI, 1, 12'h004, 32'h99, 6);
        expect_reg(SPI, 12'h004, 1, '1, "SPI setup-only write DIV");
        setup_only(SPI, 1, 12'h008, 32'h12, 6);
        repeat (60) @(posedge clk);
        expect_reg(SPI, 12'h010, 32'h4, '1, "SPI setup-only TXDATA (no transfer)");
        setup_only(SPI, 1, 12'h014, 32'hf, 3);
        if (cs_n !== 4'hf) begin $display("ERROR: SPI cs_n changed by setup-only write"); errors++; end
        foreign_access(1, 12'h008, 32'h12);
        foreign_access(1, 12'h000, 32'h3ff);                     // CTRL with flush bits
        repeat (60) @(posedge clk);
        expect_reg(SPI, 12'h010, 32'h4, '1, "SPI foreign TXDATA (no transfer)");
        expect_reg(SPI, 12'h000, 32'h0, '1, "SPI CTRL after foreign write");
        // exactly one transfer from a long-setup write
        wr(SPI, 12'h008, 32'h01, 5);
        spi_wait_idle();
        expect_reg(SPI, 12'h010, 32'h1034, 32'h7fff, "SPI one transfer (RX_COUNT 1, DONE)");
        expect_reg(SPI, 12'h010, 32'h1034, 32'h7fff, "SPI DONE kept after STATUS read");
        wr(SPI, 12'h008, 32'h02); wr(SPI, 12'h008, 32'h03);
        spi_wait_idle();
        setup_only(SPI, 0, 12'h00c, 0, 8);
        foreign_access(0, 12'h00c, 0);
        rd(SPI, 12'h00c, d, 4);
        if (d !== 32'hfe) begin $display("ERROR: SPI long-setup read %h, expected fe", d); errors++; end
        rd2(SPI, 12'h00c, d1, d2);
        if (d1 !== 32'hfd || d2 !== 32'hfc) begin $display("ERROR: SPI back-to-back %h %h, expected fd fc", d1, d2); errors++; end
        expect_reg(SPI, 12'h010, 32'h0024, 32'h7fff, "SPI empty after 3 pops");
        setup_only(SPI, 1, 12'h010, 32'h20, 4);
        expect_reg(SPI, 12'h010, 32'h0024, 32'h7fff, "SPI W1C in setup only");
        wr(SPI, 12'h010, 32'h60);
        expect_reg(SPI, 12'h010, 32'h0004, 32'h7fff, "SPI W1C");

        // race: RX FIFO full (4), 5th word completes while one RXDATA pop happens
        nlost_s = 0; nchk_s = 0;
        for (int off = 0; off < 60; off++) begin
            wr(SPI, 12'h000, 32'h200);                           // RX_FLUSH
            wr(SPI, 12'h010, 32'h60);
            for (int i = 0; i < 4; i++) wr(SPI, 12'h008, i);
            spi_wait_idle();
            wr(SPI, 12'h008, 32'h5a);                            // RX = a5
            repeat (off) @(posedge clk);
            rd(SPI, 12'h00c, d);
            if (d !== 32'hff) begin $display("ERROR: SPI race pop %h (off %0d)", d, off); errors++; end
            spi_wait_idle();
            rd(SPI, 12'h010, s);
            ovr = s[6];
            n = 0; d1 = 0;
            while (s[4]) begin rd(SPI, 12'h00c, d1); n++; rd(SPI, 12'h010, s); end
            nchk_s++;
            if (!(( ovr && n == 3 && d1 == 32'hfc) || (!ovr && n == 4 && d1 == 32'ha5))) begin
                nlost_s++;
                if (nlost_s <= 3) $display("ERROR: SPI pop/done race off %0d: RX_OVF %0d, %0d words left, last %h", off, ovr, n, d1);
                errors++;
            end
        end
        $display("SPI race sweep: %0d offsets, %0d inconsistent (word lost without RX_OVF)", nchk_s, nlost_s);

        // ================= I2C =================
        wr(I2C, 12'h000, 4);                                    // PRESCALE 4
        wr(I2C, 12'h004, 1);                                    // EN
        n = i2c_done_cnt;
        setup_only(I2C, 1, 12'h008, 32'h1, 8);                   // CMD STA in setup only
        repeat (20) @(posedge clk);
        expect_reg(I2C, 12'h014, 32'h0, '1, "I2C setup-only CMD (not busy)");
        foreign_access(1, 12'h008, 32'h1);                       // CMD offset, other slave
        repeat (20) @(posedge clk);
        expect_reg(I2C, 12'h014, 32'h0, '1, "I2C foreign CMD (not busy)");
        if (scl_o_en !== 0 || sda_o_en !== 0) begin $display("ERROR: I2C bus driven without a command"); errors++; end
        setup_only(I2C, 1, 12'h000, 32'h77, 4);
        expect_reg(I2C, 12'h000, 32'h4, '1, "I2C setup-only PRESCALE");
        // one command from a long-setup write: START + WR + STOP
        wr(I2C, 12'h00c, 32'ha0);
        wr(I2C, 12'h008, 32'h7, 5);
        rd(I2C, 12'h014, s);
        if (!s[0]) begin $display("ERROR: I2C not busy after CMD"); errors++; end
        while (s[0]) rd(I2C, 12'h014, s);
        repeat (200) @(posedge clk);
        if (i2c_done_cnt - n != 1) begin $display("ERROR: I2C %0d commands from one CMD write", i2c_done_cnt - n); errors++; end
        expect_reg(I2C, 12'h014, 32'ha, '1, "I2C DONE + RX_NACK");
        expect_reg(I2C, 12'h014, 32'ha, '1, "I2C DONE kept after STATUS read");
        rd(I2C, 12'h010, d1); rd(I2C, 12'h010, d2);
        if (d1 !== d2) begin $display("ERROR: I2C RXDATA read side effect"); errors++; end
        setup_only(I2C, 1, 12'h014, 32'h8, 4);
        expect_reg(I2C, 12'h014, 32'ha, '1, "I2C W1C in setup only");
        wr(I2C, 12'h014, 32'h8);
        expect_reg(I2C, 12'h014, 32'h2, '1, "I2C W1C DONE");

        if (errors == 0) $display("PASS tb_dig_apb_comms_protocol");
        else $error("FAIL tb_dig_apb_comms_protocol: %0d errors", errors);
        $finish;
    end

    initial begin
        #50ms $error("global timeout"); $finish;
    end
endmodule
