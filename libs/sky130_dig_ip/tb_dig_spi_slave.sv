`timescale 1ns/1ps
// Self-checking testbench for dig_spi_slave: the tb drives SPI mode 0 at
// SCLK = clk/4 (and slower, at odd half periods so SCLK slides against clk)
// and checks register writes (auto-increment, wrap, aborted bytes) and reads
// against a registered (1-cycle latency) register bank model.
module tb_dig_spi_slave;
    logic clk = 0, rst_n = 0;
    logic sclk = 0, mosi = 0, cs_n = 1;
    logic miso, miso_oe;
    logic [6:0] reg_addr;
    logic [7:0] reg_wdata, reg_rdata;
    logic reg_we, reg_re;
    int errors = 0, nwrites = 0;
    realtime half = 20;

    dig_spi_slave dut (.*);

    always #5 clk = ~clk;

    // register bank: registered read data
    logic [7:0] regs [128];
    logic [7:0] model [128];
    always_ff @(posedge clk) begin
        if (reg_we) begin regs[reg_addr] <= reg_wdata; nwrites++; end
        if (reg_re) reg_rdata <= regs[reg_addr];
    end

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
        #1 if (miso_oe !== 1'b1) begin $error("miso_oe not set"); errors++; end
        #(half);
    endtask

    task automatic cs_high();
        #(half);
        cs_n = 1;
        #(4 * half + 40);
    endtask

    task automatic spi_write(input logic [6:0] a, input int n, input logic [7:0] d [16]);
        logic [7:0] r;
        cs_low();
        spi_byte({1'b0, a}, r);
        for (int i = 0; i < n; i++) begin
            spi_byte(d[i], r);
            model[7'(a + i)] = d[i];
        end
        cs_high();
    endtask

    task automatic spi_read_check(input logic [6:0] a, input int n);
        logic [7:0] r;
        cs_low();
        spi_byte({1'b1, a}, r);
        if (r !== 8'h00) begin $error("MISO during command byte %h", r); errors++; end
        for (int i = 0; i < n; i++) begin
            spi_byte(8'($urandom), r);
            if (r !== model[7'(a + i)]) begin
                $error("half %0t: read @%h = %h, expected %h", half, 7'(a + i), r, model[7'(a + i)]);
                errors++;
            end
        end
        cs_high();
    endtask

    logic [7:0] d [16];
    logic [7:0] r;
    initial begin
        $dumpfile("wave.vcd");
        $dumpvars(0, tb_dig_spi_slave);
        for (int i = 0; i < 128; i++) begin regs[i] = 8'(i * 3 + 1); model[i] = 8'(i * 3 + 1); end
        repeat (3) @(posedge clk);
        #1 rst_n = 1;
        #50;
        if (miso_oe !== 0) begin $error("miso_oe while deselected"); errors++; end
        foreach (half_list[k]) begin
            half = half_list[k];
            // burst write + read back
            for (int i = 0; i < 16; i++) d[i] = 8'($urandom);
            spi_write(7'h10, 4, d);
            spi_read_check(7'h10, 4);
            // wrap-around
            for (int i = 0; i < 16; i++) d[i] = 8'($urandom);
            spi_write(7'h7e, 3, d);
            spi_read_check(7'h7d, 5);
            // single byte read / write
            d[0] = 8'h5a;
            spi_write(7'h33, 1, d);
            spi_read_check(7'h33, 1);
            // random transactions
            for (int t = 0; t < 8; t++) begin
                logic [6:0] a; int n;
                a = 7'($urandom); n = 1 + $urandom % 6;
                for (int i = 0; i < 16; i++) d[i] = 8'($urandom);
                if ($urandom % 2) spi_write(a, n, d);
                else spi_read_check(a, n);
            end
        end
        // aborted partial byte: CS rises after 4 data bits -> no write
        half = 20;
        begin
            int nw;
            nw = nwrites;
            cs_low();
            spi_byte(8'h05, r);
            for (int i = 7; i >= 4; i--) begin
                mosi = 1; #(half); sclk = 1; #(half); sclk = 0;
            end
            cs_high();
            if (nwrites != nw) begin $error("partial byte caused a write"); errors++; end
            spi_read_check(7'h05, 1);
        end
        // check the bank itself against the model
        for (int i = 0; i < 128; i++)
            if (regs[i] !== model[i]) begin $error("bank[%0d] = %h, expected %h", i, regs[i], model[i]); errors++; end
        if (errors == 0) $display("PASS tb_dig_spi_slave (%0d register writes)", nwrites);
        else $error("FAIL tb_dig_spi_slave: %0d errors", errors);
        $finish;
    end

    realtime half_list [3] = '{20.0, 27.3, 61.7};

    initial begin
        #10ms $error("timeout"); $finish;
    end
endmodule
