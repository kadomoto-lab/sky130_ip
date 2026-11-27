`timescale 1ns/1ps
// Self-checking testbench for dig_i2c_master + dig_i2c_slave on a wired-AND
// bus with pull-ups (line = 0 if any device pulls it low, else 1).
// Checks: register writes and read-back (auto-increment, repeated START),
// pointer-only write, NACK on a wrong address (no register access), NACK by
// the master ending a read, clock stretching by a tb device, glitch rejection
// (short spikes on SCL during transfers and on SDA on the idle bus),
// arbitration loss, and SCL high / low times.
module tb_dig_i2c;
    logic clk = 0, rst_n = 0;
    logic [15:0] prescale = 16'd9;
    logic cmd_valid = 0, cmd_start = 0, cmd_stop = 0, cmd_write = 0, cmd_read = 0, cmd_nack = 0;
    logic [7:0] tx_data = 0, rx_data;
    logic rx_nack, busy, done, arb_lost;
    logic m_scl_oe, m_sda_oe, s_scl_oe, s_sda_oe;
    logic tb_scl_low = 0, tb_sda_low = 0;
    wire  scl = ~(m_scl_oe | s_scl_oe | tb_scl_low);   // pull-up
    wire  sda = ~(m_sda_oe | s_sda_oe | tb_sda_low);
    logic [6:0] reg_addr;
    logic [7:0] reg_wdata, reg_rdata;
    logic reg_we, reg_re, addressed;
    int errors = 0, nwrites = 0, nreads = 0;
    localparam logic [6:0] DEV = 7'h42;

    dig_i2c_master u_m (
        .clk, .rst_n, .prescale, .cmd_valid, .cmd_start, .cmd_stop, .cmd_write, .cmd_read,
        .cmd_nack, .tx_data, .rx_data, .rx_nack, .busy, .done, .arb_lost,
        .scl_i(scl), .scl_o_en(m_scl_oe), .sda_i(sda), .sda_o_en(m_sda_oe));

    dig_i2c_slave #(.FILT(4)) u_s (
        .clk, .rst_n, .dev_addr(DEV), .scl_i(scl), .scl_o_en(s_scl_oe), .sda_i(sda),
        .sda_o_en(s_sda_oe), .reg_addr, .reg_wdata, .reg_we, .reg_re, .reg_rdata, .addressed);

    always #5 clk = ~clk;

    // register bank (registered read)
    logic [7:0] regs [128];
    logic [7:0] model [128];
    always_ff @(posedge clk) begin
        if (reg_we) begin regs[reg_addr] <= reg_wdata; nwrites++; end
        if (reg_re) begin reg_rdata <= regs[reg_addr]; nreads++; end
    end

    // SCL timing monitor (only meaningful without stretching)
    realtime t_rise = 0, t_fall = 0, min_high = 1e9, min_low = 1e9;
    bit mon = 0;
    always @(posedge scl) begin
        t_rise = $realtime;
        if (mon && t_fall > 0 && (t_rise - t_fall) < min_low) min_low = t_rise - t_fall;
    end
    always @(negedge scl) begin
        t_fall = $realtime;
        if (mon && t_rise > 0 && (t_fall - t_rise) < min_high) min_high = t_fall - t_rise;
    end

    // clock stretching device: holds SCL low for 700 ns after each falling edge
    bit stretch = 0;
    always @(negedge scl) if (stretch) begin
        tb_scl_low = 1; #700; tb_scl_low = 0;
    end

    // SCL spikes (20 ns = 2 clk < FILT) while the bus is active
    bit spikes = 0;
    initial forever begin
        #(137);
        if (spikes && scl && !tb_scl_low) begin tb_scl_low = 1; #20; tb_scl_low = 0; end
    end

    task automatic cmd(input bit sta, input bit sto, input bit wr, input bit rd,
                       input bit nack, input logic [7:0] d);
        @(posedge clk); #1;
        cmd_start = sta; cmd_stop = sto; cmd_write = wr; cmd_read = rd; cmd_nack = nack;
        tx_data = d; cmd_valid = 1;
        @(posedge clk); #1 cmd_valid = 0;
        @(posedge done); #1;
    endtask

    task automatic expect_ack(input string what);
        if (rx_nack !== 1'b0) begin $error("%s: NACK, expected ACK", what); errors++; end
        if (arb_lost) begin $error("%s: arbitration lost", what); errors++; end
    endtask

    task automatic write_regs(input logic [6:0] ptr, input int n);
        cmd(1, 0, 1, 0, 0, {DEV, 1'b0}); expect_ack("addr W");
        cmd(0, n == 0, 1, 0, 0, {1'b0, ptr}); expect_ack("ptr");
        for (int i = 0; i < n; i++) begin
            logic [7:0] d;
            d = 8'($urandom);
            cmd(0, i == n - 1, 1, 0, 0, d); expect_ack("data");
            model[7'(ptr + i)] = d;
        end
    endtask

    task automatic read_regs(input logic [6:0] ptr, input int n, input bit set_ptr);
        if (set_ptr) begin
            cmd(1, 0, 1, 0, 0, {DEV, 1'b0}); expect_ack("addr W");
            cmd(0, 0, 1, 0, 0, {1'b0, ptr}); expect_ack("ptr");
        end
        cmd(1, 0, 1, 0, 0, {DEV, 1'b1}); expect_ack("addr R");     // (repeated) START
        for (int i = 0; i < n; i++) begin
            cmd(0, i == n - 1, 0, 1, i == n - 1, 8'h00);
            if (rx_data !== model[7'(ptr + i)]) begin
                $error("read @%h = %h, expected %h", 7'(ptr + i), rx_data, model[7'(ptr + i)]);
                errors++;
            end
        end
    endtask

    initial begin
        $dumpfile("wave.vcd");
        $dumpvars(0, tb_dig_i2c);
        for (int i = 0; i < 128; i++) begin regs[i] = 8'(i ^ 8'h5a); model[i] = 8'(i ^ 8'h5a); end
        repeat (3) @(posedge clk);
        #1 rst_n = 1;
        #200;
        if (scl !== 1 || sda !== 1) begin $error("bus not idle after reset"); errors++; end

        // ---- basic write / read back at prescale 9 ----
        mon = 1;
        write_regs(7'h10, 4);
        read_regs(7'h10, 4, 1);
        mon = 0;
        // quarter = 100 ns: high and low >= 2 quarters (minus a few ns)
        if (min_low < 195 || min_high < 195) begin
            $error("SCL low %0t / high %0t below 2 quarters", min_low, min_high); errors++;
        end
        // pointer is kept: read again without setting it continues at 0x14
        read_regs(7'h14, 2, 0);
        // pointer-only write, then read; wrap-around
        write_regs(7'h7e, 0);
        read_regs(7'h7e, 3, 0);
        write_regs(7'h7f, 3);
        read_regs(7'h7f, 3, 1);

        // ---- wrong address: NACK, nothing accessed ----
        begin
            int nw, nr;
            nw = nwrites; nr = nreads;
            cmd(1, 0, 1, 0, 0, {7'h43, 1'b0});
            if (rx_nack !== 1) begin $error("wrong address acknowledged"); errors++; end
            cmd(0, 1, 1, 0, 0, 8'h00);            // more data, still NACK, then STOP
            if (rx_nack !== 1) begin $error("ignored slave acknowledged data"); errors++; end
            cmd(1, 1, 1, 0, 0, {7'h41, 1'b1});
            if (rx_nack !== 1) begin $error("wrong read address acknowledged"); errors++; end
            if (nwrites != nw || nreads != nr) begin $error("register access on wrong address"); errors++; end
            if (addressed) begin $error("addressed after wrong address"); errors++; end
        end

        // ---- clock stretching ----
        stretch = 1;
        write_regs(7'h20, 3);
        read_regs(7'h20, 3, 1);
        stretch = 0;

        // ---- SCL spikes during transfers, SDA spikes on the idle bus ----
        spikes = 1;
        write_regs(7'h30, 4);
        read_regs(7'h30, 4, 1);
        spikes = 0;
        #500;
        repeat (5) begin tb_sda_low = 1; #20; tb_sda_low = 0; #300; end   // no false START
        if (u_s.mode != 0) begin $error("SDA spike seen as START"); errors++; end

        // ---- slower SCL (prescale 24) ----
        prescale = 16'd24;
        write_regs(7'h40, 2);
        read_regs(7'h40, 2, 1);
        prescale = 16'd9;

        // ---- arbitration loss: another master pulls SDA low while we send a 1 ----
        fork
            cmd(1, 0, 1, 0, 0, 8'hff);
            begin
                @(negedge m_scl_oe);              // SCL released for the first data bit
                @(posedge m_scl_oe);              // ... wait for bit 0 end
                tb_sda_low = 1;                   // bit 1: competing master sends 0
            end
        join
        if (!arb_lost) begin $error("arbitration loss not detected"); errors++; end
        if (m_scl_oe || m_sda_oe) begin $error("master did not release the bus"); errors++; end
        tb_sda_low = 0;
        #2000;
        // the bus recovers with a fresh transaction
        write_regs(7'h50, 1);
        read_regs(7'h50, 1, 1);

        for (int i = 0; i < 128; i++)
            if (regs[i] !== model[i]) begin $error("bank[%h] = %h, expected %h", i, regs[i], model[i]); errors++; end
        if (errors == 0) $display("PASS tb_dig_i2c (%0d register writes, %0d reads)", nwrites, nreads);
        else $error("FAIL tb_dig_i2c: %0d errors", errors);
        $finish;
    end

    initial begin
        #20ms $error("timeout"); $finish;
    end
endmodule
