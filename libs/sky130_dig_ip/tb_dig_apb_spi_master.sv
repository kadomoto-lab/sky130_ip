`timescale 1ns/1ps
// Self-checking testbench for dig_apb_spi_master: register map and reset
// values, FIFO flags, RX overflow, W1C flags, irq sources, chip selects.
// MISO is looped back inverted (miso = ~mosi), so RXDATA = ~TXDATA (masked).
module tb_dig_apb_spi_master;
    logic clk = 0, rst_n = 0;
    logic psel = 0, penable = 0, pwrite = 0;
    logic [11:0] paddr = 0;
    logic [31:0] pwdata = 0, prdata;
    logic pready, pslverr, irq;
    logic sclk, mosi, miso;
    logic [3:0] cs_n;
    int errors = 0;

    dig_apb_spi_master dut (.*);
    assign miso = ~mosi;

    always #5 clk = ~clk;

    task automatic apb_write(input logic [11:0] a, input logic [31:0] d);
        @(posedge clk); #1;
        psel = 1; pwrite = 1; paddr = a; pwdata = d; penable = 0;
        @(posedge clk); #1 penable = 1;
        @(posedge clk); #1;
        if (pready !== 1'b1 || pslverr !== 1'b0) begin $error("pready/pslverr"); errors++; end
        psel = 0; penable = 0; pwrite = 0;
    endtask

    task automatic apb_read(input logic [11:0] a, output logic [31:0] d);
        @(posedge clk); #1;
        psel = 1; pwrite = 0; paddr = a; penable = 0;
        @(posedge clk); #1 penable = 1;
        #1 d = prdata;
        @(posedge clk); #1;
        psel = 0; penable = 0;
    endtask

    task automatic expect_reg(input logic [11:0] a, input logic [31:0] exp, input logic [31:0] mask);
        logic [31:0] d;
        apb_read(a, d);
        if ((d & mask) !== (exp & mask)) begin
            $error("reg %h = %h, expected %h (mask %h)", a, d, exp, mask); errors++;
        end
    endtask

    task automatic wait_idle();
        logic [31:0] d;
        d = 1;
        while (d[0]) apb_read(12'h010, d);
    endtask

    logic [31:0] d;
    initial begin
        $dumpfile("wave.vcd");
        $dumpvars(0, tb_dig_apb_spi_master);
        repeat (3) @(posedge clk);
        #1 rst_n = 1;
        // reset values
        expect_reg(12'h000, 32'h0, 32'hffff_ffff);
        expect_reg(12'h004, 32'h4, 32'hffff_ffff);
        expect_reg(12'h010, 32'h4, 32'hffff_ffff);   // TX_EMPTY
        expect_reg(12'h014, 32'h0, 32'hffff_ffff);
        expect_reg(12'h018, 32'h0, 32'hffff_ffff);
        expect_reg(12'h0fc, 32'h0, 32'hffff_ffff);   // unmapped
        if (irq !== 0) begin $error("irq after reset"); errors++; end
        // RW registers
        apb_write(12'h000, 32'h0000_0037); expect_reg(12'h000, 32'h37, 32'hffff_ffff);
        apb_write(12'h004, 32'hffff_1234); expect_reg(12'h004, 32'h1234, 32'hffff_ffff);
        apb_write(12'h014, 32'h0000_000a); expect_reg(12'h014, 32'ha, 32'hffff_ffff);
        if (cs_n !== 4'b0101) begin $error("cs_n %b", cs_n); errors++; end
        apb_write(12'h014, 32'h0000_0001);
        if (cs_n !== 4'b1110) begin $error("cs_n %b", cs_n); errors++; end
        // TX_EMPTY irq
        apb_write(12'h018, 32'h4);
        if (irq !== 1) begin $error("TX_EMPTY irq missing"); errors++; end
        apb_write(12'h018, 32'h0);
        if (irq !== 0) begin $error("irq not masked"); errors++; end

        // mode 0, 8 bit, div 1: 5 words -> RX FIFO (4) overflows once
        apb_write(12'h000, 32'h0);
        apb_write(12'h004, 32'h1);
        for (int i = 0; i < 6; i++) apb_write(12'h008, 32'h11 * (i + 1));
        // 1st popped at once, 4 more fill the FIFO, the 6th is dropped
        apb_read(12'h010, d);
        if (!d[1]) begin $error("TX_FULL not set: %h", d); errors++; end
        wait_idle();
        expect_reg(12'h010, 32'h0000_407c, 32'h0000_70ff); // RX_COUNT 4, OVF, DONE, RX_NE, RX_FULL, TX_EMPTY
        for (int i = 0; i < 4; i++) expect_reg(12'h00c, ~(32'h11 * (i + 1)) & 32'hff, 32'hffff_ffff);
        expect_reg(12'h00c, 32'h0, 32'hffff_ffff);   // empty reads 0
        apb_write(12'h010, 32'h60);                  // clear DONE and RX_OVF
        expect_reg(12'h010, 32'h4, 32'hffff_ffff);

        // DONE irq, mode 3, LSB first, 16 bit
        apb_write(12'h018, 32'h1);
        apb_write(12'h000, 32'h0000_0017);
        apb_write(12'h008, 32'hcafe_1234);
        while (!irq) @(posedge clk);
        expect_reg(12'h00c, 32'h0000_edcb, 32'hffff_ffff);
        apb_write(12'h010, 32'h20);
        #1 if (irq !== 0) begin $error("DONE irq not cleared"); errors++; end
        // RX_NOT_EMPTY irq, 32 bit mode 2
        apb_write(12'h018, 32'h2);
        apb_write(12'h000, 32'h0000_0021);
        apb_write(12'h008, 32'h0f0f_5a5a);
        while (!irq) @(posedge clk);
        expect_reg(12'h00c, 32'hf0f0_a5a5, 32'hffff_ffff);
        #1 if (irq !== 0) begin $error("RX_NOT_EMPTY irq after pop"); errors++; end
        // flush: queue words with a slow divider and flush the TX FIFO
        apb_write(12'h018, 32'h0);
        apb_write(12'h004, 32'h40);
        apb_write(12'h000, 32'h0);
        for (int i = 0; i < 3; i++) apb_write(12'h008, i);
        apb_write(12'h000, 32'h100);                 // TX_FLUSH
        expect_reg(12'h010, 32'h0000_0005, 32'h0000_0705); // still busy with word 0, TX empty
        wait_idle();
        expect_reg(12'h00c, 32'hff, 32'hffff_ffff);  // only word 0 transferred
        expect_reg(12'h010, 32'h0, 32'h0000_7010);
        if (errors == 0) $display("PASS tb_dig_apb_spi_master");
        else $error("FAIL tb_dig_apb_spi_master: %0d errors", errors);
        $finish;
    end

    initial begin
        #2ms $error("timeout"); $finish;
    end
endmodule
