`timescale 1ns/1ps
// RX FIFO overflow testbench for dig_apb_spi_master (verifier vrf-spi).
// MISO = MOSI (loopback), mode 0, 8 bit, DIV = 1. With the RX FIFO full
// (4 words) a 5th transfer is queued and RXDATA is read k clk later, for
// every k across the transfer, so that once the RXDATA pop lands exactly in
// the cycle where the core completes. Invariant per the register map: a
// received word is either stored in the RX FIFO or dropped with RX_OVF set;
// it must never disappear silently. Also checks the plain overflow (no read:
// word dropped, RX_OVF set, W1C clears it) and FIFO order.
module tb_dig_apb_spi_master_ovf;
    logic clk = 0, rst_n = 0;
    logic psel = 0, penable = 0, pwrite = 0;
    logic [11:0] paddr = 0;
    logic [31:0] pwdata = 0, prdata;
    logic pready, pslverr, irq;
    logic sclk, mosi, miso;
    logic [3:0] cs_n;
    int errors = 0, lost = 0;

    dig_apb_spi_master dut (.*);
    assign miso = mosi;
    always #5 clk = ~clk;

    localparam logic [11:0] CTRL = 12'h00, DIV = 12'h04, TXDATA = 12'h08, RXDATA = 12'h0C,
                            STATUS = 12'h10, CS = 12'h14;

    task automatic apb_write(input logic [11:0] a, input logic [31:0] d);
        @(posedge clk); #1;
        psel = 1; pwrite = 1; paddr = a; pwdata = d; penable = 0;
        @(posedge clk); #1 penable = 1;
        @(posedge clk); #1 psel = 0; penable = 0; pwrite = 0;
    endtask

    task automatic apb_read(input logic [11:0] a, output logic [31:0] d);
        @(posedge clk); #1;
        psel = 1; pwrite = 0; paddr = a; penable = 0;
        @(posedge clk); #1 penable = 1;
        @(posedge clk); d = prdata; #1 psel = 0; penable = 0;
    endtask

    task automatic wait_idle();
        logic [31:0] st;
        do apb_read(STATUS, st); while (st[0]);
    endtask

    logic [31:0] st, v;
    initial begin
        $dumpfile("wave.vcd");
        $dumpvars(0, tb_dig_apb_spi_master_ovf);
        repeat (3) @(posedge clk);
        #1 rst_n = 1;
        apb_write(DIV, 1);
        apb_write(CTRL, 32'h0);
        apb_write(CS, 1);

        // plain overflow: 5 transfers, no reads
        for (int i = 0; i < 5; i++) apb_write(TXDATA, 32'h10 + i);
        wait_idle();
        apb_read(STATUS, st);
        if (st[14:12] != 4 || !st[3] || !st[6]) begin
            $display("ERROR: plain overflow: STATUS %h (RX_COUNT 4, RX_FULL, RX_OVF expected)", st); errors++;
        end
        for (int i = 0; i < 4; i++) begin
            apb_read(RXDATA, v);
            if (v !== 32'h10 + i) begin $display("ERROR: RX order: %h expected %h", v, 32'h10 + i); errors++; end
        end
        apb_write(STATUS, 32'h60);
        apb_read(STATUS, st);
        if (st[6] || st[5]) begin $display("ERROR: W1C of DONE/RX_OVF: STATUS %h", st); errors++; end

        // pop in every cycle offset around the completion of the 5th transfer
        for (int k = 0; k < 60; k++) begin
            logic [31:0] got [8];
            int n;
            bit found;
            apb_write(CTRL, 32'h200);            // RX_FLUSH
            apb_write(STATUS, 32'h60);           // clear DONE / RX_OVF
            for (int i = 0; i < 4; i++) apb_write(TXDATA, 32'h40 + i);
            wait_idle();
            apb_write(TXDATA, 32'hA5);           // 5th word, RX FIFO full
            repeat (k) @(posedge clk);
            apb_read(RXDATA, v);                 // pops 0x40
            wait_idle();
            apb_read(STATUS, st);
            n = 0; found = 0;
            got[n++] = v;
            while (1) begin
                logic [31:0] s2;
                apb_read(STATUS, s2);
                if (!s2[4]) break;
                apb_read(RXDATA, got[n]);
                if (got[n] == 32'hA5) found = 1;
                n++;
                if (n == 8) break;
            end
            if (got[0] !== 32'h40) begin $display("ERROR: k=%0d first RXDATA %h", k, got[0]); errors++; end
            if (!found && !st[6]) begin
                $display("ERROR: k=%0d: received word 0xA5 lost without RX_OVF (STATUS %h, %0d words read)", k, st, n);
                errors++; lost++;
            end
            if (found && st[6]) begin
                $display("ERROR: k=%0d: RX_OVF set although the word was stored", k); errors++;
            end
        end
        if (errors == 0) $display("PASS tb_dig_apb_spi_master_ovf");
        else $error("FAIL tb_dig_apb_spi_master_ovf: %0d errors (%0d silent losses)", errors, lost);
        $finish;
    end

    initial begin
        #5ms $display("ERROR: timeout"); $finish;
    end
endmodule
