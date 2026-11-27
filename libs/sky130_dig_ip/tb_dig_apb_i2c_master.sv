`timescale 1ns/1ps
// Self-checking testbench for dig_apb_i2c_master: register map / reset
// values, commands through CMD, register writes and reads on a
// dig_i2c_slave (wired-AND bus with pull-ups), NACK status, DONE / irq, W1C,
// EN gating.
module tb_dig_apb_i2c_master;
    logic clk = 0, rst_n = 0;
    logic psel = 0, penable = 0, pwrite = 0;
    logic [11:0] paddr = 0;
    logic [31:0] pwdata = 0, prdata;
    logic pready, pslverr, irq;
    logic m_scl_oe, m_sda_oe, s_scl_oe, s_sda_oe;
    wire  scl = ~(m_scl_oe | s_scl_oe);
    wire  sda = ~(m_sda_oe | s_sda_oe);
    logic [6:0] reg_addr;
    logic [7:0] reg_wdata, reg_rdata;
    logic reg_we, reg_re, addressed;
    int errors = 0;
    localparam logic [6:0] DEV = 7'h21;
    localparam logic [31:0] STA = 1, STO = 2, WR = 4, RD = 8, NACK = 16;

    dig_apb_i2c_master dut (
        .clk, .rst_n, .psel, .penable, .pwrite, .paddr, .pwdata, .prdata, .pready, .pslverr,
        .irq, .scl_i(scl), .scl_o_en(m_scl_oe), .sda_i(sda), .sda_o_en(m_sda_oe));

    dig_i2c_slave u_s (
        .clk, .rst_n, .dev_addr(DEV), .scl_i(scl), .scl_o_en(s_scl_oe), .sda_i(sda),
        .sda_o_en(s_sda_oe), .reg_addr, .reg_wdata, .reg_we, .reg_re, .reg_rdata, .addressed);

    always #5 clk = ~clk;

    logic [7:0] regs [128];
    always_ff @(posedge clk) begin
        if (reg_we) regs[reg_addr] <= reg_wdata;
        if (reg_re) reg_rdata <= regs[reg_addr];
    end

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

    task automatic expect_reg(input logic [11:0] a, input logic [31:0] exp);
        logic [31:0] d;
        apb_read(a, d);
        if (d !== exp) begin $error("reg %h = %h, expected %h", a, d, exp); errors++; end
    endtask

    // issue a command and poll until DONE
    task automatic i2c(input logic [31:0] c, input logic [7:0] d, output logic [31:0] st);
        apb_write(12'h00c, {24'd0, d});
        apb_write(12'h008, c);
        st = 0;
        while (!st[3]) apb_read(12'h014, st);
    endtask

    logic [31:0] st, d;
    initial begin
        $dumpfile("wave.vcd");
        $dumpvars(0, tb_dig_apb_i2c_master);
        for (int i = 0; i < 128; i++) regs[i] = 8'(i);
        repeat (3) @(posedge clk);
        #1 rst_n = 1;
        // reset values
        expect_reg(12'h000, 32'd124);
        expect_reg(12'h004, 32'h0);
        expect_reg(12'h008, 32'h0);
        expect_reg(12'h00c, 32'h0);
        expect_reg(12'h010, 32'h0);
        expect_reg(12'h014, 32'h0);
        expect_reg(12'h040, 32'h0);
        if (irq !== 0) begin $error("irq after reset"); errors++; end
        // RW registers
        apb_write(12'h000, 32'hffff_0009); expect_reg(12'h000, 32'h9);
        apb_write(12'h00c, 32'h1234_56a5); expect_reg(12'h00c, 32'ha5);
        // EN = 0: command ignored
        apb_write(12'h008, STA | WR);
        expect_reg(12'h014, 32'h0);
        if (m_scl_oe || m_sda_oe) begin $error("command ran with EN = 0"); errors++; end
        apb_write(12'h004, 32'h1); expect_reg(12'h004, 32'h1);

        // write 0xC3, 0x3C to registers 0x05, 0x06
        i2c(STA | WR, {DEV, 1'b0}, st); if (st[1]) begin $error("addr NACK"); errors++; end
        i2c(WR, 8'h05, st);              if (st[1]) begin $error("ptr NACK"); errors++; end
        i2c(WR, 8'hc3, st);              if (st[1]) begin $error("data NACK"); errors++; end
        i2c(WR | STO, 8'h3c, st);        if (st[1]) begin $error("data NACK"); errors++; end
        if (st !== 32'h8) begin $error("STATUS after STOP %h", st); errors++; end
        if (regs[5] !== 8'hc3 || regs[6] !== 8'h3c) begin $error("slave registers %h %h", regs[5], regs[6]); errors++; end

        // DONE irq + W1C
        apb_write(12'h004, 32'h3);
        if (irq !== 1) begin $error("DONE irq missing"); errors++; end
        apb_write(12'h014, 32'h8);
        expect_reg(12'h014, 32'h0);
        if (irq !== 0) begin $error("irq not cleared"); errors++; end

        // read back 0x05.. with repeated start; last byte NACK + STOP
        i2c(STA | WR, {DEV, 1'b0}, st);
        i2c(WR, 8'h05, st);
        i2c(STA | WR, {DEV, 1'b1}, st);  if (st[1]) begin $error("addr R NACK"); errors++; end
        i2c(RD, 8'h00, st);              expect_reg(12'h010, 32'hc3);
        i2c(RD, 8'h00, st);              expect_reg(12'h010, 32'h3c);
        i2c(RD | NACK | STO, 8'h00, st); expect_reg(12'h010, 32'h07);
        // irq follows DONE while IRQ_EN = 1
        if (irq !== 1) begin $error("irq after read"); errors++; end
        // CMD write clears DONE: wrong address gives RX_NACK
        i2c(STA | WR | STO, {7'h22, 1'b0}, st);
        if (st !== 32'ha) begin $error("wrong address: STATUS %h, expected NACK + DONE", st); errors++; end
        // BUSY seen while a command runs
        apb_write(12'h00c, 32'h0);
        apb_write(12'h008, STA | STO);
        apb_read(12'h014, d);
        if (!d[0]) begin $error("BUSY not set"); errors++; end
        while (!d[3]) apb_read(12'h014, d);
        if (scl !== 1 || sda !== 1) begin $error("bus not released after STOP"); errors++; end
        if (errors == 0) $display("PASS tb_dig_apb_i2c_master");
        else $error("FAIL tb_dig_apb_i2c_master: %0d errors", errors);
        $finish;
    end

    initial begin
        #5ms $error("timeout"); $finish;
    end
endmodule
