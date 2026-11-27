`timescale 1ns/1ps
// Verifier testbench (vrf-i2c): a CMD write to dig_apb_i2c_master whose APB
// access phase falls in the clk in which the previous command finishes (core
// done = 1, busy = 0) is accepted (BUSY = 0), so it must start a new command
// with DONE cleared ("CMD ... clears DONE"). Checks STATUS right after that
// write (BUSY = 1, DONE = 0) and that DONE / RX_NACK then belong to the new
// command. Also the same CMD one clk earlier (ignored, busy) and later.
module tb_dig_apb_i2c_cmd_race;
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
    localparam logic [31:0] STA = 1, STO = 2, WR = 4;

    dig_apb_i2c_master dut (
        .clk, .rst_n, .psel, .penable, .pwrite, .paddr, .pwdata, .prdata, .pready, .pslverr,
        .irq, .scl_i(scl), .scl_o_en(m_scl_oe), .sda_i(sda), .sda_o_en(m_sda_oe));
    dig_i2c_slave u_s (
        .clk, .rst_n, .dev_addr(DEV), .scl_i(scl), .scl_o_en(s_scl_oe), .sda_i(sda),
        .sda_o_en(s_sda_oe), .reg_addr, .reg_wdata, .reg_we, .reg_re, .reg_rdata, .addressed);

    always #10 clk = ~clk;
    always_ff @(posedge clk) if (reg_re) reg_rdata <= 8'h00;

    task automatic apb_write(input logic [11:0] a, input logic [31:0] d);
        @(posedge clk); #1;
        psel = 1; pwrite = 1; paddr = a; pwdata = d; penable = 0;
        @(posedge clk); #1 penable = 1;
        @(posedge clk); #1;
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

    // start STA|WR|STO to DEV (ACK), then write CMD so that the access phase
    // is at offset k clk relative to the core's done cycle (k = 0: same clk)
    task automatic race(input int k);
        logic [31:0] st;
        int n;
        apb_write(12'h00c, {24'd0, DEV, 1'b0});
        apb_write(12'h008, STA | WR | STO);
        apb_write(12'h00c, {24'd0, 7'h33, 1'b0});   // next command: wrong address -> NACK
        // after this posedge the core is in the last STOP quarter with cnt == prescale - 1:
        // the second next posedge sets done; k + 1 more edges put the APB setup phase k clk after the clk before done
        do begin @(posedge clk); #1; end
        while (!(dut.u_core.state == 2'd3 && dut.u_core.phase == 3'd4 &&
                 dut.u_core.cnt == dut.u_core.prescale - 16'd1));
        repeat (k + 1) begin @(posedge clk); #1; end   // k = -1: setup in this clk
        psel = 1; pwrite = 1; paddr = 12'h008; pwdata = STA | WR | STO; penable = 0;
        @(posedge clk); #1 penable = 1;
        @(posedge clk); #1 psel = 0; penable = 0; pwrite = 0;
        apb_read(12'h014, st);
        $display("k=%0d: STATUS right after CMD = %h (core busy %0d)", k, st, dut.busy);
        if (dut.busy) begin
            // new command accepted: DONE must be clear while it runs
            if (st[3]) begin
                $display("ERROR: k=%0d: new command running (BUSY=1) but DONE=1 (stale DONE of the previous command)", k);
                errors++;
            end
            n = 0;
            st = 0;
            while (!st[3] && n < 2000) begin apb_read(12'h014, st); n++; end
            if (!st[1]) begin
                $display("ERROR: k=%0d: polled DONE gives RX_NACK=0, the wrong-address command expects NACK (STATUS %h, busy %0d)", k, st, dut.busy);
                errors++;
            end
            while (dut.busy) @(posedge clk);
        end else begin
            if (!st[3]) begin $display("ERROR: k=%0d: DONE not set", k); errors++; end
        end
        apb_write(12'h014, 32'hc);
        repeat (50) @(posedge clk);
    endtask

    initial begin
        $dumpfile("wave.vcd");
        $dumpvars(0, tb_dig_apb_i2c_cmd_race);
        repeat (3) @(posedge clk);
        #1 rst_n = 1;
        apb_write(12'h000, 32'd9);
        apb_write(12'h004, 32'h1);
        race(-1);   // access phase one clk before done: ignored (busy)
        race(0);    // access phase in the done clk: accepted
        race(1);    // one clk later: accepted
        if (errors == 0) $display("PASS tb_dig_apb_i2c_cmd_race");
        else $error("FAIL tb_dig_apb_i2c_cmd_race: %0d errors", errors);
        $finish;
    end
    initial begin #20ms $error("timeout"); $finish; end
endmodule
