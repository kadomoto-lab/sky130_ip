`timescale 1ns/1ps
// Verifier testbench (vrf-i2c): Fast-mode spike suppression (NXP UM10204
// Table 9, tSP: spikes up to 50 ns must be suppressed by the input filter of
// Fast-mode devices). dig_i2c_master (PRESCALE 32, f_clk 50 MHz, ~370 kHz)
// with a dig_i2c_slave (FILT 4 = 80 ns). A 40 ns low spike is put on SDA in
// the SCL high time, right at the point where the master samples SDA:
//   a) master reads 0xFF from the slave: every bit must still read 1
//   b) master writes 0xFF: a released SDA reading 0 because of a spike must
//      not be taken as arbitration loss
//   c) the slave must not see START / STOP or wrong bits (register written
//      correctly, read data correct).
module tb_dig_i2c_fm_spike;
    logic clk = 0, rst_n = 0;
    logic [15:0] prescale = 16'd32;
    logic cmd_valid = 0, cmd_start = 0, cmd_stop = 0, cmd_write = 0, cmd_read = 0, cmd_nack = 0;
    logic [7:0] tx_data = 0, rx_data;
    logic rx_nack, busy, done, arb_lost;
    logic m_scl_oe, m_sda_oe, s_scl_oe, s_sda_oe;
    logic tb_sda_low = 0;
    wire  scl = ~(m_scl_oe | s_scl_oe);
    wire  sda = ~(m_sda_oe | s_sda_oe | tb_sda_low);
    logic [6:0] reg_addr;
    logic [7:0] reg_wdata, reg_rdata;
    logic reg_we, reg_re, addressed;
    int errors = 0, nspikes = 0;
    localparam logic [6:0] DEV = 7'h21;

    dig_i2c_master u_m (
        .clk, .rst_n, .prescale, .cmd_valid, .cmd_start, .cmd_stop, .cmd_write, .cmd_read,
        .cmd_nack, .tx_data, .rx_data, .rx_nack, .busy, .done, .arb_lost,
        .scl_i(scl), .scl_o_en(m_scl_oe), .sda_i(sda), .sda_o_en(m_sda_oe));
    dig_i2c_slave #(.FILT(4)) u_s (
        .clk, .rst_n, .dev_addr(DEV), .scl_i(scl), .scl_o_en(s_scl_oe), .sda_i(sda),
        .sda_o_en(s_sda_oe), .reg_addr, .reg_wdata, .reg_we, .reg_re, .reg_rdata, .addressed);

    always #10 clk = ~clk;
    logic [7:0] regs [128];
    always_ff @(posedge clk) begin
        if (reg_we) regs[reg_addr] <= reg_wdata;
        if (reg_re) reg_rdata <= regs[reg_addr];
    end

    // spike generator: 40 ns low pulse ending just after the clk edge that
    // feeds the master's sample (sample = sda_i two edges before the tick)
    bit spikes = 0;
    always @(posedge clk) begin
        #1;
        if (spikes && u_m.state == 2'd2 && u_m.phase == 3'd2 && u_m.cnt == prescale - 16'd3 && sda) begin
            tb_sda_low = 1; nspikes++;
            #40 tb_sda_low = 0;
        end
    end

    task automatic cmd(input bit sta, input bit sto, input bit wr, input bit rd,
                       input bit nack, input logic [7:0] d);
        @(posedge clk); #1;
        cmd_start = sta; cmd_stop = sto; cmd_write = wr; cmd_read = rd; cmd_nack = nack;
        tx_data = d; cmd_valid = 1;
        @(posedge clk); #1 cmd_valid = 0;
        @(posedge done); #1;
        if (arb_lost) begin
            $display("ERROR: arbitration lost (t = %0t), spikes enabled = %0d", $realtime, spikes);
            errors++;
        end
    endtask

    initial begin
        $dumpfile("wave.vcd");
        $dumpvars(0, tb_dig_i2c_fm_spike);
        for (int i = 0; i < 128; i++) regs[i] = 8'hff;
        regs[5] = 8'hff;
        repeat (3) @(posedge clk);
        #1 rst_n = 1;

        // a) read 0xFF with spikes on the data bits
        cmd(1, 0, 1, 0, 0, {DEV, 1'b0});
        cmd(0, 0, 1, 0, 0, 8'h05);
        cmd(1, 0, 1, 0, 0, {DEV, 1'b1});
        spikes = 1;
        cmd(0, 0, 0, 1, 0, 8'h00);
        spikes = 0;
        if (rx_data !== 8'hff) begin
            $display("ERROR: a) master read %h with 40 ns SDA spikes, expected ff", rx_data); errors++;
        end
        spikes = 1;
        cmd(0, 1, 0, 1, 1, 8'h00);
        spikes = 0;
        if (rx_data !== 8'hff) begin
            $display("ERROR: a) master read %h with 40 ns SDA spikes, expected ff", rx_data); errors++;
        end
        repeat (200) @(posedge clk);

        // b) write 0xFF with spikes: no arbitration loss, slave gets 0xff
        regs[8] = 8'h00;
        cmd(1, 0, 1, 0, 0, {DEV, 1'b0});
        cmd(0, 0, 1, 0, 0, 8'h08);
        spikes = 1;
        cmd(0, 1, 1, 0, 0, 8'hff);
        spikes = 0;
        repeat (200) @(posedge clk);
        if (regs[8] !== 8'hff) begin
            $display("ERROR: b) slave register = %h, expected ff (write aborted or corrupted)", regs[8]); errors++;
        end
        if (scl !== 1 || sda !== 1) begin $display("ERROR: bus not released"); errors++; end
        $display("%0d spikes injected", nspikes);
        if (errors == 0) $display("PASS tb_dig_i2c_fm_spike");
        else $error("FAIL tb_dig_i2c_fm_spike: %0d errors", errors);
        $finish;
    end
    initial begin #20ms $error("timeout"); $finish; end
endmodule
