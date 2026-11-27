`timescale 1ns/1ps
// Self-checking testbench for dig_apb_uart: register map / reset values,
// TX -> RX loopback through DATA, FIFO status bits, irq sources
// (RX_NOT_EMPTY, TX_EMPTY, ERROR), W1C error flags, CTRL enables.
module tb_dig_apb_uart;
    logic clk = 0, rst_n = 0;
    logic psel = 0, penable = 0, pwrite = 0;
    logic [11:0] paddr = 0;
    logic [31:0] pwdata = 0, prdata;
    logic pready, pslverr, irq;
    logic txd, rxd;
    logic tb_drive = 0, tb_rxd = 1;
    int errors = 0;

    assign rxd = tb_drive ? tb_rxd : txd;
    dig_apb_uart dut (.*);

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
        if ((d & mask) !== (exp & mask)) begin $error("reg %h = %h, expected %h", a, d, exp); errors++; end
    endtask

    logic [31:0] d;
    initial begin
        $dumpfile("wave.vcd");
        $dumpvars(0, tb_dig_apb_uart);
        repeat (3) @(posedge clk);
        #1 rst_n = 1;
        // reset values
        expect_reg(12'h000, 32'h0, '1);
        expect_reg(12'h004, 32'h14, '1);      // TX_EMPTY, TX_IDLE
        expect_reg(12'h008, 32'h3, '1);
        expect_reg(12'h00c, 32'd26, '1);
        expect_reg(12'h010, 32'h0, '1);
        expect_reg(12'h020, 32'h0, '1);
        if (irq !== 0) begin $error("irq after reset"); errors++; end
        // RW
        apb_write(12'h00c, 32'hffff_0002); expect_reg(12'h00c, 32'h2, '1);
        apb_write(12'h010, 32'h7);         expect_reg(12'h010, 32'h7, '1);
        if (irq !== 1) begin $error("TX_EMPTY irq missing"); errors++; end
        apb_write(12'h010, 32'h1);
        if (irq !== 0) begin $error("irq with RX empty"); errors++; end
        // loopback 6 bytes; irq on RX_NOT_EMPTY
        for (int i = 0; i < 6; i++) apb_write(12'h000, 32'h100 | (8'hA0 + i));
        apb_read(12'h004, d);
        if (d[2]) begin $error("TX_EMPTY set with queued bytes"); errors++; end
        for (int i = 0; i < 6; i++) begin
            while (!irq) @(posedge clk);
            expect_reg(12'h000, 8'hA0 + i, '1);
        end
        #1 if (irq !== 0) begin $error("RX irq after draining"); errors++; end
        expect_reg(12'h000, 32'h0, '1);      // empty reads 0
        #500;                                // RX pushes at mid stop bit, TX ends later
        expect_reg(12'h004, 32'h14, '1);
        // TX_EN = 0: byte stays in TX FIFO
        apb_write(12'h008, 32'h2);
        apb_write(12'h000, 32'h55);
        #3000;
        expect_reg(12'h004, 32'h00, 32'h15);
        apb_write(12'h008, 32'h3);
        while (!irq) @(posedge clk);
        expect_reg(12'h000, 32'h55, '1);
        // framing error -> ERROR irq, W1C
        apb_write(12'h010, 32'h4);
        tb_drive = 1;
        tb_rxd = 0; #(480 * 10); tb_rxd = 1;  // 10 bit times low: stop bit 0
        #2000;
        expect_reg(12'h004, 32'h20, 32'h21);
        if (irq !== 1) begin $error("ERROR irq missing"); errors++; end
        apb_write(12'h004, 32'h20);
        expect_reg(12'h004, 32'h00, 32'h60);
        if (irq !== 0) begin $error("ERROR irq not cleared"); errors++; end
        tb_drive = 0;
        // RX_EN = 0: nothing received
        apb_write(12'h008, 32'h1);
        apb_write(12'h000, 32'h12);
        #8000;
        expect_reg(12'h004, 32'h10, 32'h11);
        if (errors == 0) $display("PASS tb_dig_apb_uart");
        else $error("FAIL tb_dig_apb_uart: %0d errors", errors);
        $finish;
    end

    initial begin
        #5ms $error("timeout"); $finish;
    end
endmodule
