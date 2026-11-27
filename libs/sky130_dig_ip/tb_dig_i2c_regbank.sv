`timescale 1ns/1ps
// Integration testbench: dig_i2c_slave -> dig_regbank, wired as on a test chip
// (reg bus straight through, cfg[] drives the chip, stat[] are status inputs,
// STAT_SYNC = 1). An I2C master BFM in the tb drives an open-drain bus with
// pull-ups (SCL low / high = 16 clk and 30 clk). Checked against a model of
// the documented register map: 0x00..0x0F CFG (R/W, reset RST_VAL),
// 0x40..0x43 STAT (RO), rest reads 0; pointer auto-increments, wraps 7F -> 00,
// PTR bit 7 ignored, pointer kept between transactions; wrong device address
// not acknowledged and no register access; cfg_wr one pulse per written CFG
// byte; exactly one register read (stat_rd strobe) per byte sent to the
// master (no read-ahead past the NACKed byte).
// Mismatches print "ERROR: ..." and are counted; a final $error fails the run.
module tb_dig_i2c_regbank;
    localparam int NREG = 16, NSTAT = 4;
    localparam logic [NREG*8-1:0] RST = 128'h0F0E0D0C_0B0A0908_07060504_03020100 ^ {16{8'hA0}};
    localparam logic [6:0] DEV = 7'h3A;

    logic clk = 0, rst_n = 0;
    logic m_scl_low = 0, m_sda_low = 0;
    logic s_scl_oe, s_sda_oe, addressed;
    wire  scl = ~(m_scl_low | s_scl_oe);
    wire  sda = ~(m_sda_low | s_sda_oe);
    logic [6:0] reg_addr;
    logic [7:0] reg_wdata, reg_rdata;
    logic reg_we, reg_re;
    logic [NREG*8-1:0]  cfg;
    logic [NREG-1:0]    cfg_wr;
    logic [NSTAT*8-1:0] stat = 32'hC3_5A_96_E1;
    logic [NSTAT-1:0]   stat_rd;
    int errors = 0;
    realtime q = 80;   // quarter SCL period

    always #5 clk = ~clk;

    dig_i2c_slave #(.FILT(4)) u_i2c (.clk, .rst_n, .dev_addr(DEV), .scl_i(scl), .scl_o_en(s_scl_oe),
        .sda_i(sda), .sda_o_en(s_sda_oe), .reg_addr, .reg_wdata, .reg_we, .reg_re, .reg_rdata, .addressed);
    dig_regbank #(.AW(7), .NREG(NREG), .NSTAT(NSTAT), .STAT_BASE(7'h40), .RST_VAL(RST), .STAT_SYNC(1'b1), .RD_REG(1'b1)) u_rb (
        .clk, .rst_n, .addr(reg_addr), .wdata(reg_wdata), .we(reg_we), .re(reg_re), .rdata(reg_rdata),
        .cfg, .cfg_wr, .stat, .stat_rd);

    // ---------------- model ----------------
    logic [7:0] model [NREG];
    function automatic logic [7:0] exp_rd(input logic [6:0] a);
        if (a < NREG) return model[a];
        if (a >= 7'h40 && a < 7'h40 + NSTAT) return stat[8*(a - 7'h40) +: 8];
        return 8'h00;
    endfunction

    int ncfg_wr [NREG];
    int nstat_rd [NSTAT];
    int nre = 0, nwe = 0;
    always @(posedge clk) begin
        for (int i = 0; i < NREG; i++)  if (cfg_wr[i])  ncfg_wr[i]++;
        for (int j = 0; j < NSTAT; j++) if (stat_rd[j]) nstat_rd[j]++;
        if (reg_re) nre++;
        if (reg_we) nwe++;
    end
    task automatic clr_counts();
        for (int i = 0; i < NREG; i++)  ncfg_wr[i] = 0;
        for (int j = 0; j < NSTAT; j++) nstat_rd[j] = 0;
        nre = 0; nwe = 0;
    endtask

    // the slave must never stretch SCL
    always @(posedge clk) if (rst_n && s_scl_oe !== 1'b0) begin $display("ERROR: slave drives SCL"); errors++; end

    // ---------------- I2C master BFM ----------------
    task automatic i2c_start();       // from idle (SCL high, SDA high) or for a repeated START
        m_sda_low = 0; #(q);
        m_scl_low = 0; #(q);
        if (sda !== 1'b1) begin $display("ERROR: SDA held low before START"); errors++; end
        m_sda_low = 1; #(2 * q);
        m_scl_low = 1; #(q);
    endtask
    task automatic i2c_stop();        // SCL is low
        m_sda_low = 1; #(q);
        m_scl_low = 0; #(q);
        m_sda_low = 0; #(4 * q);
    endtask
    task automatic i2c_bit_w(input logic b);
        m_sda_low = ~b; #(q);
        m_scl_low = 0;  #(2 * q);
        m_scl_low = 1;  #(q);
    endtask
    task automatic i2c_bit_r(output logic b);
        m_sda_low = 0;  #(q);
        m_scl_low = 0;  #(q);
        b = sda;        #(q);
        m_scl_low = 1;  #(q);
    endtask
    task automatic i2c_wbyte(input logic [7:0] d, output logic ack);
        logic b;
        for (int i = 7; i >= 0; i--) i2c_bit_w(d[i]);
        i2c_bit_r(b);
        ack = ~b;
    endtask
    task automatic i2c_rbyte(input logic ack, output logic [7:0] d);
        for (int i = 7; i >= 0; i--) i2c_bit_r(d[i]);
        i2c_bit_w(~ack);
    endtask

    task automatic expect_ack(input logic ack, input string what);
        if (!ack) begin $display("ERROR: %s: NACK, expected ACK", what); errors++; end
    endtask

    // write n bytes from PTR p (n = 0: pointer only)
    task automatic i2c_write(input logic [7:0] p, input int n, input logic [7:0] d [32]);
        logic ack;
        i2c_start();
        i2c_wbyte({DEV, 1'b0}, ack); expect_ack(ack, "addr W");
        i2c_wbyte(p, ack);           expect_ack(ack, "ptr");
        for (int i = 0; i < n; i++) begin
            i2c_wbyte(d[i], ack); expect_ack(ack, "wdata");
            if (7'(p[6:0] + i) < NREG) model[7'(p[6:0] + i)] = d[i];
        end
        i2c_stop();
    endtask

    // read n bytes; set_ptr: S W PTR Sr R ..., else S R ... from the current pointer (expected at p)
    task automatic i2c_read_check(input logic [7:0] p, input int n, input bit set_ptr, input string what);
        logic ack;
        logic [7:0] r;
        i2c_start();
        if (set_ptr) begin
            i2c_wbyte({DEV, 1'b0}, ack); expect_ack(ack, "addr W");
            i2c_wbyte(p, ack);           expect_ack(ack, "ptr");
            i2c_start();                 // repeated START
        end
        i2c_wbyte({DEV, 1'b1}, ack); expect_ack(ack, "addr R");
        for (int i = 0; i < n; i++) begin
            i2c_rbyte(i != n - 1, r);
            if (r !== exp_rd(7'(p[6:0] + i))) begin
                $display("ERROR: %s: q %0t, read PTR=%h byte %0d (@%h) = %h, expected %h",
                         what, q, p, i, 7'(p[6:0] + i), r, exp_rd(7'(p[6:0] + i)));
                errors++;
            end
        end
        i2c_stop();
    endtask

    task automatic check_cfg(input string what);
        for (int i = 0; i < NREG; i++)
            if (cfg[8*i +: 8] !== model[i]) begin
                $display("ERROR: %s: cfg[%0d] = %h, expected %h", what, i, cfg[8*i +: 8], model[i]); errors++;
            end
    endtask

    logic [7:0] d [32];
    logic ack;
    initial begin
        $dumpfile("wave.vcd");
        $dumpvars(0, tb_dig_i2c_regbank);
        m_scl_low = 0; m_sda_low = 0;
        for (int i = 0; i < NREG; i++) model[i] = RST[8*i +: 8];
        #43 rst_n = 1;
        #200;
        check_cfg("after reset");

        // 1. single-byte reads of every address
        for (int a = 0; a < 128; a++) i2c_read_check(8'(a), 1, 1, "single read reset");

        // 2. burst write all CFG
        clr_counts();
        for (int i = 0; i < NREG; i++) d[i] = 8'(8'h11 * i + 8'h05);
        i2c_write(8'h00, NREG, d);
        check_cfg("burst write all");
        for (int i = 0; i < NREG; i++)
            if (ncfg_wr[i] != 1) begin $display("ERROR: cfg_wr[%0d] pulsed %0d times", i, ncfg_wr[i]); errors++; end
        if (nre != 0) begin $display("ERROR: write transaction issued %0d reg reads", nre); errors++; end

        // 3. read back
        i2c_read_check(8'h00, NREG, 1, "burst read all");
        for (int a = 0; a < NREG; a++) i2c_read_check(8'(a), 1, 1, "single read cfg");
        for (int a = 0; a < NREG; a++) i2c_read_check(8'(a), 3, 1, "3-byte read cfg");

        // 4. single-byte writes
        for (int i = 0; i < NREG; i++) begin d[0] = 8'($urandom); i2c_write(8'(i), 1, d); end
        check_cfg("single writes");
        i2c_read_check(8'h00, NREG, 1, "burst read after single writes");

        // 5. pointer kept: pointer-only write, then reads without setting it, continuing
        i2c_write(8'h05, 0, d);
        i2c_read_check(8'h05, 2, 0, "read from kept pointer");
        i2c_read_check(8'h07, 3, 0, "read continues after previous read");
        i2c_read_check(8'h0A, 1, 0, "read continues again");

        // 6. auto-increment across the CFG end (writes beyond 0x0F ignored)
        clr_counts();
        for (int i = 0; i < 8; i++) d[i] = 8'($urandom);
        i2c_write(8'h0D, 8, d);
        check_cfg("write across end");
        for (int i = 0; i < NREG; i++)
            if (ncfg_wr[i] != ((i >= 13) ? 1 : 0)) begin $display("ERROR: cfg_wr[%0d] pulsed %0d times (across end)", i, ncfg_wr[i]); errors++; end
        i2c_read_check(8'h0C, 8, 1, "read across cfg end");

        // 7. PTR bit 7 ignored
        d[0] = 8'h5C;
        i2c_write(8'h83, 1, d);
        check_cfg("ptr bit 7");
        i2c_read_check(8'h82, 3, 1, "read ptr bit 7");

        // 8. status: writes ignored, reads, change
        for (int i = 0; i < 5; i++) d[i] = 8'hFF;
        i2c_write(8'h40, 5, d);
        check_cfg("write to status");
        i2c_read_check(8'h3E, 8, 1, "read across status range");
        stat = 32'h12_34_56_78;
        #300;
        i2c_read_check(8'h40, 4, 1, "status after change");

        // 9. wrap 7F -> 00
        for (int i = 0; i < 3; i++) d[i] = 8'($urandom);
        i2c_write(8'h7F, 3, d);
        check_cfg("write wrap");
        i2c_read_check(8'h7E, 5, 1, "read wrap");

        // 10. status read side effects: exactly one read / stat_rd per byte sent
        for (int j = 0; j < NSTAT; j++) begin
            for (int n = 1; n <= NSTAT - j; n++) begin
                i2c_write(8'(8'h40 + j), 0, d);       // set pointer (no reads)
                clr_counts();
                i2c_read_check(8'(8'h40 + j), n, 0, "status read");
                check_cfg("after status read");
                if (nre != n) begin $display("ERROR: %0d-byte read of STAT[%0d]: %0d reg reads", n, j, nre); errors++; end
                for (int k = 0; k < NSTAT; k++)
                    if (nstat_rd[k] != ((k >= j && k < j + n) ? 1 : 0)) begin
                        $display("ERROR: %0d-byte read from STAT[%0d]: stat_rd[%0d] pulsed %0d times", n, j, k, nstat_rd[k]);
                        errors++;
                    end
            end
        end

        // 11. wrong device address: NACK, no register access, bus released
        clr_counts();
        i2c_start();
        i2c_wbyte({DEV ^ 7'h01, 1'b0}, ack);
        if (ack) begin $display("ERROR: wrong address acknowledged"); errors++; end
        i2c_wbyte(8'h00, ack);
        if (ack) begin $display("ERROR: data acknowledged after wrong address"); errors++; end
        i2c_wbyte(8'hEE, ack);
        i2c_stop();
        i2c_start();
        i2c_wbyte({DEV ^ 7'h40, 1'b1}, ack);
        if (ack) begin $display("ERROR: wrong read address acknowledged"); errors++; end
        i2c_rbyte(0, d[0]);
        if (d[0] !== 8'hFF) begin $display("ERROR: SDA driven after wrong read address (%h)", d[0]); errors++; end
        i2c_stop();
        if (nre != 0 || nwe != 0) begin $display("ERROR: wrong address caused %0d reads %0d writes", nre, nwe); errors++; end
        check_cfg("wrong address");

        // 12. write then repeated START read in one transaction; slower bus
        for (int s = 0; s < 2; s++) begin
            q = (s == 0) ? 80 : 150;
            for (int i = 0; i < NREG; i++) d[i] = 8'($urandom);
            i2c_write(8'h00, NREG, d);
            check_cfg("write other speed");
            i2c_read_check(8'h00, NREG, 1, "burst read other speed");
            i2c_read_check(8'h40, 4, 1, "status other speed");
        end

        if (sda !== 1'b1 || scl !== 1'b1) begin $display("ERROR: bus not idle at end"); errors++; end
        if (errors == 0) $display("PASS tb_dig_i2c_regbank");
        else $error("FAIL tb_dig_i2c_regbank: %0d errors", errors);
        $finish;
    end
    initial begin #50ms; $error("timeout"); $finish; end
endmodule
