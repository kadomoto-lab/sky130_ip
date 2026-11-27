`timescale 1ns/1ps
// Integration testbench: dig_spi_slave -> dig_regbank, wired as on a test chip
// (reg bus straight through, cfg[] drives the chip, stat[] are status inputs
// from "analog" blocks, STAT_SYNC = 1, RD_REG = 1 as required behind
// dig_spi_slave). A mode-0 SPI master BFM in the tb
// (SCLK = clk/4 .. clk/10) writes / reads the bank; everything is checked
// against a model of the documented register map:
//   0x00..0x0F CFG (R/W, reset RST_VAL), 0x40..0x43 STAT (RO), rest reads 0,
//   address auto-increments and wraps 7F -> 00.
// Also checks cfg_wr pulses (one per written CFG byte) and reports the
// stat_rd strobes caused by the slave's read-ahead.
// Mismatches print "ERROR: ..." and are counted (so one run shows all of
// them); a final $error fails the run if any check failed.
module tb_dig_spi_regbank;
    localparam int NREG = 16, NSTAT = 4;
    localparam logic [NREG*8-1:0] RST = 128'h0F0E0D0C_0B0A0908_07060504_03020100 ^ {16{8'hA0}};

    logic clk = 0, rst_n = 0;
    logic sclk = 0, mosi = 0, cs_n = 1;
    logic miso, miso_oe;
    logic [6:0] reg_addr;
    logic [7:0] reg_wdata, reg_rdata;
    logic reg_we, reg_re;
    logic [NREG*8-1:0]  cfg;
    logic [NREG-1:0]    cfg_wr;
    logic [NSTAT*8-1:0] stat = 32'hC3_5A_96_E1;
    logic [NSTAT-1:0]   stat_rd;
    int errors = 0;
    realtime half = 20;

    always #5 clk = ~clk;

    dig_spi_slave u_spi (.clk, .rst_n, .sclk, .mosi, .cs_n, .miso, .miso_oe,
                         .reg_addr, .reg_wdata, .reg_we, .reg_re, .reg_rdata);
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

    // event counters
    int ncfg_wr [NREG];
    int nstat_rd [NSTAT];
    int nre = 0;
    always @(posedge clk) begin
        for (int i = 0; i < NREG; i++)  if (cfg_wr[i])  ncfg_wr[i]++;
        for (int j = 0; j < NSTAT; j++) if (stat_rd[j]) nstat_rd[j]++;
        if (reg_re) nre++;
    end
    task automatic clr_counts();
        for (int i = 0; i < NREG; i++)  ncfg_wr[i] = 0;
        for (int j = 0; j < NSTAT; j++) nstat_rd[j] = 0;
        nre = 0;
    endtask

    // ---------------- SPI master BFM (mode 0) ----------------
    task automatic spi_byte(input logic [7:0] tx, output logic [7:0] rx);
        for (int i = 7; i >= 0; i--) begin
            mosi = tx[i];
            #(half);
            sclk = 1;
            rx[i] = miso;
            #(half);
            sclk = 0;
        end
    endtask
    task automatic cs_low();
        cs_n = 0;
        #(half);
    endtask
    task automatic cs_high();
        #(half);
        cs_n = 1;
        #(4 * half + 60);
    endtask

    task automatic spi_write(input logic [6:0] a, input int n, input logic [7:0] d [32]);
        logic [7:0] r;
        cs_low();
        spi_byte({1'b0, a}, r);
        for (int i = 0; i < n; i++) begin
            spi_byte(d[i], r);
            if (7'(a + i) < NREG) model[7'(a + i)] = d[i];
        end
        cs_high();
    endtask

    task automatic spi_read_check(input logic [6:0] a, input int n, input string what);
        logic [7:0] r;
        cs_low();
        spi_byte({1'b1, a}, r);
        if (r !== 8'h00) begin $display("ERROR: %s: MISO during command byte = %h", what, r); errors++; end
        for (int i = 0; i < n; i++) begin
            spi_byte(8'($urandom), r);
            if (r !== exp_rd(7'(a + i))) begin
                $display("ERROR: %s: SCLK half %0t, read A=%h byte %0d (@%h) = %h, expected %h",
                       what, half, a, i, 7'(a + i), r, exp_rd(7'(a + i)));
                errors++;
            end
        end
        cs_high();
    endtask

    task automatic check_cfg(input string what);
        for (int i = 0; i < NREG; i++)
            if (cfg[8*i +: 8] !== model[i]) begin
                $display("ERROR: %s: cfg[%0d] = %h, expected %h", what, i, cfg[8*i +: 8], model[i]); errors++;
            end
    endtask

    logic [7:0] d [32];
    int extra;
    initial begin
        $dumpfile("wave.vcd");
        $dumpvars(0, tb_dig_spi_regbank);
        for (int i = 0; i < NREG; i++) model[i] = RST[8*i +: 8];
        #43 rst_n = 1;
        #100;
        check_cfg("after reset");

        // 1. single-byte reads of every address (reset values, status, unmapped)
        for (int a = 0; a < 128; a++) spi_read_check(7'(a), 1, "single read reset");

        // 2. burst-write all CFG registers, check cfg[] and cfg_wr
        clr_counts();
        for (int i = 0; i < NREG; i++) d[i] = 8'(8'h11 * i + 8'h05);
        spi_write(7'h00, NREG, d);
        check_cfg("burst write all");
        for (int i = 0; i < NREG; i++)
            if (ncfg_wr[i] != 1) begin $display("ERROR: cfg_wr[%0d] pulsed %0d times for one write", i, ncfg_wr[i]); errors++; end
        if (nre != 0) begin $display("ERROR: write transaction issued %0d reg reads", nre); errors++; end

        // 3. read back: burst, single bytes at every CFG address, odd and even starts
        spi_read_check(7'h00, NREG, "burst read all");
        for (int a = 0; a < NREG; a++) spi_read_check(7'(a), 1, "single read cfg");
        for (int a = 0; a < NREG; a++) spi_read_check(7'(a), 3, "3-byte read cfg");

        // 4. write each register individually with a random value (single-byte writes)
        for (int i = 0; i < NREG; i++) begin
            d[0] = 8'($urandom);
            spi_write(7'(i), 1, d);
        end
        check_cfg("single writes");
        spi_read_check(7'h00, NREG, "burst read after single writes");

        // 5. auto-increment across the CFG end: 0x0D..0x14 (writes beyond 0x0F ignored)
        clr_counts();
        for (int i = 0; i < 8; i++) d[i] = 8'($urandom);
        spi_write(7'h0D, 8, d);
        check_cfg("write across end");
        for (int i = 0; i < NREG; i++)
            if (ncfg_wr[i] != ((i >= 13) ? 1 : 0)) begin $display("ERROR: cfg_wr[%0d] pulsed %0d times (write across end)", i, ncfg_wr[i]); errors++; end
        spi_read_check(7'h0C, 8, "read across cfg end");

        // 6. status: writes ignored, reads across status range, burst across status end
        d[0] = 8'hFF; d[1] = 8'hFF; d[2] = 8'hFF; d[3] = 8'hFF; d[4] = 8'hFF;
        spi_write(7'h40, 5, d);
        check_cfg("write to status");
        spi_read_check(7'h3E, 8, "read across status range");
        stat = 32'h12_34_56_78;
        #200;
        spi_read_check(7'h40, 4, "status after change");

        // 7. wrap 7F -> 00 on write and read
        for (int i = 0; i < 3; i++) d[i] = 8'($urandom);
        spi_write(7'h7F, 3, d);
        check_cfg("write wrap");
        spi_read_check(7'h7E, 5, "read wrap");

        // 8. status read side effects (read-ahead). A single-byte read of STAT[j]:
        //    no cfg change, value correct; report stat_rd strobes.
        for (int j = 0; j < NSTAT; j++) begin
            clr_counts();
            spi_read_check(7'(7'h40 + j), 1, "status single read");
            check_cfg("after status read");
            extra = 0;
            for (int k = 0; k < NSTAT; k++) extra += (k == j) ? (nstat_rd[k] - 1) : nstat_rd[k];
            $display("NOTE: 1-byte SPI read of STAT[%0d]: %0d reg reads, stat_rd counts %0d %0d %0d %0d (%0d extra)",
                     j, nre, nstat_rd[0], nstat_rd[1], nstat_rd[2], nstat_rd[3], extra);
        end
        clr_counts();
        spi_read_check(7'h40, 2, "status 2-byte read");
        $display("NOTE: 2-byte SPI read of STAT[0..1]: %0d reg reads, stat_rd counts %0d %0d %0d %0d",
                 nre, nstat_rd[0], nstat_rd[1], nstat_rd[2], nstat_rd[3]);
        // a CFG read must not strobe any stat_rd
        clr_counts();
        spi_read_check(7'h0E, 2, "cfg read near end");
        for (int k = 0; k < NSTAT; k++)
            if (nstat_rd[k] != 0) begin $display("ERROR: CFG read strobed stat_rd[%0d]", k); errors++; end

        // 9. other SCLK speeds (clk/4 .. clk/10, sliding against clk)
        foreach (d[i]) d[i] = 8'($urandom);
        for (int h = 0; h < 4; h++) begin
            half = (h == 0) ? 20 : (h == 1) ? 23 : (h == 2) ? 37 : 50;
            for (int i = 0; i < NREG; i++) d[i] = 8'($urandom);
            spi_write(7'h00, NREG, d);
            check_cfg("write at other speed");
            spi_read_check(7'h00, NREG, "burst read other speed");
            for (int a = 0; a < 6; a++) spi_read_check(7'(a), 2, "short read other speed");
            spi_read_check(7'h40, 4, "status read other speed");
        end

        // 10. partial byte at CS rise is discarded
        half = 25;
        begin
            logic [7:0] r;
            cs_low();
            spi_byte(8'h03, r);  // write @03
            for (int i = 7; i >= 3; i--) begin mosi = 1'b1; #(half); sclk = 1; #(half); sclk = 0; end
            cs_high();
        end
        check_cfg("partial byte");

        if (errors == 0) $display("PASS tb_dig_spi_regbank");
        else $error("FAIL tb_dig_spi_regbank: %0d errors", errors);
        $finish;
    end
    initial begin #20ms; $error("timeout"); $finish; end
endmodule
