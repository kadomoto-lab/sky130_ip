`timescale 1ns/1ps
// Independent interoperability + timing testbench (verifier vrf-i2c):
// dig_apb_i2c_master driven through APB tasks (as firmware would) talking to
// two dig_i2c_slave instances (addresses 0x21 / 0x5A, different FILT) on one
// wired-AND bus with pull-ups, each with its own tb register array.
//
// Every transaction is decoded from the bus wires by an independent tb
// decoder (START / Sr / STOP, bytes + ACK bit) and compared with the expected
// transcript, so any SDA change while SCL is high other than an intended
// START / STOP shows up as a mismatch. The same monitor measures the NXP
// UM10204 (Rev. 7, Table 10) timing parameters and flags violations:
//   tHD;STA, tSU;STA, tSU;STO, tBUF, tLOW, tHIGH, tSU;DAT, tHD;DAT (> 0, no
//   SDA change in the same clk as an SCL edge), tVD;DAT/ACK of the slaves,
//   f_SCL.
// Settings at f_clk = 50 MHz: PRESCALE 124 (documented 100 kHz) and 32
// (documented Fast-mode setting, ~360 kHz). (PRESCALE 30, formerly documented
// as "~400 kHz", gives tLOW = 1.24 us < 1.3 us; the docs were corrected and the
// case removed, vrf-i2c-fix.) Also checks the internal SDA hold time of the
// devices (UM10204 Table 10 note 3: >= 300 ns after SCL falls).
// Scenarios per setting: multi-byte register write, pointer set + repeated
// START read of several bytes with NACK on the last byte, read from the kept
// pointer, wrong address NACK (write and read, no register access on either
// slave), writes / reads to the second slave, Sr from slave A to slave B in
// one frame, CMD while BUSY ignored.
module tb_dig_i2c_apb_interop;
    logic clk = 0, rst_n = 0;
    logic psel = 0, penable = 0, pwrite = 0;
    logic [11:0] paddr = 0;
    logic [31:0] pwdata = 0, prdata;
    logic pready, pslverr, irq;
    logic m_scl_oe, m_sda_oe, a_scl_oe, a_sda_oe, b_scl_oe, b_sda_oe;
    wire  scl = ~(m_scl_oe | a_scl_oe | b_scl_oe);   // pull-ups
    wire  sda = ~(m_sda_oe | a_sda_oe | b_sda_oe);
    logic [6:0] a_addr, b_addr;
    logic [7:0] a_wdata, a_rdata, b_wdata, b_rdata;
    logic a_we, a_re, b_we, b_re, a_addressed, b_addressed;
    int errors = 0;
    localparam logic [6:0] DEVA = 7'h21, DEVB = 7'h5A, DEVX = 7'h33;
    localparam logic [31:0] STA = 1, STO = 2, WR = 4, RD = 8, NACK = 16;
    localparam logic [11:0] R_PRE = 12'h000, R_CTRL = 12'h004, R_CMD = 12'h008,
                            R_TX = 12'h00c, R_RX = 12'h010, R_ST = 12'h014;

    dig_apb_i2c_master dut (
        .clk, .rst_n, .psel, .penable, .pwrite, .paddr, .pwdata, .prdata, .pready, .pslverr,
        .irq, .scl_i(scl), .scl_o_en(m_scl_oe), .sda_i(sda), .sda_o_en(m_sda_oe));

    dig_i2c_slave #(.FILT(4)) u_a (
        .clk, .rst_n, .dev_addr(DEVA), .scl_i(scl), .scl_o_en(a_scl_oe), .sda_i(sda),
        .sda_o_en(a_sda_oe), .reg_addr(a_addr), .reg_wdata(a_wdata), .reg_we(a_we),
        .reg_re(a_re), .reg_rdata(a_rdata), .addressed(a_addressed));

    dig_i2c_slave #(.FILT(6)) u_b (
        .clk, .rst_n, .dev_addr(DEVB), .scl_i(scl), .scl_o_en(b_scl_oe), .sda_i(sda),
        .sda_o_en(b_sda_oe), .reg_addr(b_addr), .reg_wdata(b_wdata), .reg_we(b_we),
        .reg_re(b_re), .reg_rdata(b_rdata), .addressed(b_addressed));

    always #10 clk = ~clk;   // 50 MHz

    // tb register arrays (registered read, no read side effects)
    logic [7:0] regs_a [128];
    logic [7:0] regs_b [128];
    int a_nwe = 0, a_nre = 0, b_nwe = 0, b_nre = 0;
    always_ff @(posedge clk) begin
        if (a_we) begin regs_a[a_addr] <= a_wdata; a_nwe++; end
        if (a_re) begin a_rdata <= regs_a[a_addr]; a_nre++; end
        if (b_we) begin regs_b[b_addr] <= b_wdata; b_nwe++; end
        if (b_re) begin b_rdata <= regs_b[b_addr]; b_nre++; end
    end

    // ------------------------------------------------------------------
    // bus decoder + UM10204 timing monitor. All bus changes happen at
    // posedge clk (registered pin drivers), so sampling at negedge clk is
    // exact to 1 clk and deterministic.
    // ------------------------------------------------------------------
    // spec limits (ns), set per speed mode
    real s_hdsta, s_susta, s_susto, s_buf, s_low, s_high, s_sudat, s_vd, s_fmax;
    // measured extremes
    real m_hdsta, m_susta, m_susto, m_buf, m_low, m_high, m_sudat, m_hddat, m_vd, m_per;
    int  n_viol;
    string trans = "";
    logic p_scl = 1, p_sda = 1;
    real t_scl_r = -1, t_scl_f = -1, t_sda = -1, t_start = -1, t_stop = -1;
    bit  in_frame = 0, start_pend = 0, rise_valid = 0, sda_chg_low = 0;
    int  nbits = 0;
    logic [8:0] shreg;
    logic p_aoe = 0, p_boe = 0;

    task automatic viol(input string what, input real val, input real lim);
        n_viol++;
        if (n_viol <= 12)
            $display("ERROR: TIMING %s = %0.1f ns violates spec %0.1f ns (t = %0.1f ns)", what, val, lim, $realtime);
    endtask

    task automatic reset_meas();
        m_hdsta = 1e9; m_susta = 1e9; m_susto = 1e9; m_buf = 1e9; m_low = 1e9; m_high = 1e9;
        m_sudat = 1e9; m_hddat = 1e9; m_vd = 0; m_per = 1e9; n_viol = 0;
    endtask

    always @(negedge clk) if (rst_n) begin
        real now;
        bit scl_ch, sda_ch;
        now    = $realtime;
        scl_ch = (scl !== p_scl);
        sda_ch = (sda !== p_sda);
        if (scl_ch && sda_ch) begin
            n_viol++;
            $display("ERROR: TIMING SCL and SDA changed in the same clk (t = %0.1f ns)", now);
        end
        if (sda_ch && !scl_ch) begin
            if (p_scl) begin
                // SDA change while SCL high: START / STOP
                if (!sda) begin
                    if (in_frame) begin
                        trans = {trans, "Sr "};
                        if (now - t_scl_r < m_susta) m_susta = now - t_scl_r;
                        if (now - t_scl_r < s_susta) viol("tSU;STA", now - t_scl_r, s_susta);
                    end else begin
                        trans = {trans, "S "};
                        if (t_stop >= 0) begin
                            if (now - t_stop < m_buf) m_buf = now - t_stop;
                            if (now - t_stop < s_buf) viol("tBUF", now - t_stop, s_buf);
                        end
                    end
                    // the SCL rise before Sr / P is counted as 1 bit
                    if (nbits > 1) trans = {trans, $sformatf("(%0d stray bits) ", nbits - 1)};
                    in_frame = 1; start_pend = 1; t_start = now; nbits = 0; rise_valid = 0;
                end else begin
                    trans = {trans, "P "};
                    // the SCL rise before Sr / P is counted as 1 bit
                    if (nbits > 1) trans = {trans, $sformatf("(%0d stray bits) ", nbits - 1)};
                    if (now - t_scl_r < m_susto) m_susto = now - t_scl_r;
                    if (now - t_scl_r < s_susto) viol("tSU;STO", now - t_scl_r, s_susto);
                    in_frame = 0; t_stop = now; nbits = 0; rise_valid = 0;
                end
            end else begin
                // SDA change while SCL low: data hold / valid time
                t_sda = now; sda_chg_low = 1;
                if (in_frame && t_scl_f >= 0) begin
                    if (now - t_scl_f < m_hddat) m_hddat = now - t_scl_f;
                    // slave output valid time (a slave pin changed)
                    if ((a_sda_oe !== p_aoe) || (b_sda_oe !== p_boe)) begin
                        if (now - t_scl_f > m_vd) m_vd = now - t_scl_f;
                        if (now - t_scl_f > s_vd) viol("tVD;DAT (slave)", now - t_scl_f, s_vd);
                    end
                end
            end
        end
        if (scl_ch && scl) begin
            if (in_frame) begin
                if (t_scl_f >= 0) begin
                    if (now - t_scl_f < m_low) m_low = now - t_scl_f;
                    if (now - t_scl_f < s_low) viol("tLOW", now - t_scl_f, s_low);
                end
                if (sda_chg_low && !sda_ch) begin
                    if (now - t_sda < m_sudat) m_sudat = now - t_sda;
                    if (now - t_sda < s_sudat) viol("tSU;DAT", now - t_sda, s_sudat);
                end
                if (rise_valid) begin
                    if (now - t_scl_r < m_per) m_per = now - t_scl_r;
                    if (now - t_scl_r < 1.0e9 / s_fmax) viol("1/f_SCL", now - t_scl_r, 1.0e9 / s_fmax);
                end
                shreg = {shreg[7:0], sda};
                nbits++;
                if (nbits == 9) begin
                    trans = {trans, $sformatf("%02x%s ", shreg[8:1], shreg[0] ? "N" : "A")};
                    nbits = 0;
                end
                rise_valid = 1;
            end
            t_scl_r = now;
        end
        if (scl_ch && !scl) begin
            if (in_frame) begin
                if (now - t_scl_r < m_high) m_high = now - t_scl_r;
                if (now - t_scl_r < s_high) viol("tHIGH", now - t_scl_r, s_high);
                if (start_pend) begin
                    if (now - t_start < m_hdsta) m_hdsta = now - t_start;
                    if (now - t_start < s_hdsta) viol("tHD;STA", now - t_start, s_hdsta);
                    start_pend = 0;
                end
            end
            t_scl_f = now; sda_chg_low = 0;
        end
        p_scl = scl; p_sda = sda; p_aoe = a_sda_oe; p_boe = b_sda_oe;
    end

    // ------------------------------------------------------------------
    // APB "firmware" tasks
    // ------------------------------------------------------------------
    task automatic apb_write(input logic [11:0] a, input logic [31:0] d);
        @(posedge clk); #1;
        psel = 1; pwrite = 1; paddr = a; pwdata = d; penable = 0;
        @(posedge clk); #1 penable = 1;
        @(posedge clk); #1;
        if (pready !== 1'b1 || pslverr !== 1'b0) begin $display("ERROR: pready/pslverr"); errors++; end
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

    // one I2C command, poll DONE; returns STATUS
    task automatic i2c(input logic [31:0] c, input logic [7:0] d, output logic [31:0] st);
        if (c & WR) apb_write(R_TX, {24'd0, d});
        apb_write(R_CMD, c);
        st = 0;
        while (!st[3]) apb_read(R_ST, st);
        if (st[0]) begin $display("ERROR: BUSY with DONE"); errors++; end
        if (st[2]) begin $display("ERROR: ARB_LOST at t=%0t", $realtime); errors++; apb_write(R_ST, 32'h4); end
    endtask

    function automatic string b2s(input logic [7:0] b, input bit nack);
        return $sformatf("%02x%s ", b, nack ? "N" : "A");
    endfunction

    task automatic check_trans(input string what, input string exp);
        // let the bus settle (STOP / bus free)
        repeat (4) @(posedge clk);
        if (trans != exp) begin
            $display("ERROR: %s: bus transcript\n   got: %s\n   exp: %s", what, trans, exp);
            errors++;
        end
        trans = "";
    endtask

    // firmware routines
    task automatic fw_write(input logic [6:0] dev, input logic [7:0] ptr, input logic [7:0] data[],
                            output bit nacked);
        logic [31:0] st;
        nacked = 0;
        i2c(STA | WR, {dev, 1'b0}, st);
        if (st[1]) begin nacked = 1; i2c(STO, 8'h00, st); return; end
        if (data.size() == 0) begin i2c(WR | STO, ptr, st); if (st[1]) nacked = 1; return; end
        i2c(WR, ptr, st); if (st[1]) nacked = 1;
        for (int i = 0; i < data.size(); i++) begin
            i2c(WR | ((i == data.size() - 1) ? STO : 0), data[i], st);
            if (st[1]) nacked = 1;
        end
    endtask

    // pointer set + Sr read of n bytes (NACK on the last), or read from the
    // kept pointer when set_ptr = 0
    task automatic fw_read(input logic [6:0] dev, input bit set_ptr, input logic [7:0] ptr,
                           input int n, output logic [7:0] data[], output bit nacked);
        logic [31:0] st, d;
        nacked = 0;
        data = new[n];
        if (set_ptr) begin
            i2c(STA | WR, {dev, 1'b0}, st); if (st[1]) nacked = 1;
            i2c(WR, ptr, st);               if (st[1]) nacked = 1;
        end
        i2c(STA | WR, {dev, 1'b1}, st);
        if (st[1]) begin nacked = 1; i2c(STO, 8'h00, st); return; end
        for (int i = 0; i < n; i++) begin
            i2c(RD | ((i == n - 1) ? (NACK | STO) : 0), 8'h00, st);
            apb_read(R_RX, d);
            data[i] = d[7:0];
        end
    endtask

    // ------------------------------------------------------------------
    task automatic run_speed(input logic [15:0] pre, input bit fast, input string name);
        logic [7:0] wd[], rd[];
        logic [7:0] snap_a [128];
        string exp;
        bit nk;
        int na, nb, nra, nrb;
        logic [31:0] st, d;
        if (!fast) begin   // Standard-mode
            s_hdsta = 4000; s_susta = 4700; s_susto = 4000; s_buf = 4700; s_low = 4700;
            s_high = 4000; s_sudat = 250; s_vd = 3450; s_fmax = 100e3;
        end else begin     // Fast-mode
            s_hdsta = 600; s_susta = 600; s_susto = 600; s_buf = 1300; s_low = 1300;
            s_high = 600; s_sudat = 100; s_vd = 900; s_fmax = 400e3;
        end
        reset_meas();
        apb_write(R_PRE, {16'd0, pre});
        $display("---- %s: PRESCALE = %0d (f_clk 50 MHz) ----", name, pre);

        // 1. register write of 4 bytes to slave A
        wd = new[4];
        foreach (wd[i]) wd[i] = 8'($urandom);
        na = a_nwe; nb = b_nwe;
        fw_write(DEVA, 8'h10, wd, nk);
        if (nk) begin $display("ERROR: %s: write NACKed", name); errors++; end
        exp = {"S ", b2s({DEVA, 1'b0}, 0), b2s(8'h10, 0)};
        foreach (wd[i]) exp = {exp, b2s(wd[i], 0)};
        exp = {exp, "P "};
        check_trans({name, " write A"}, exp);
        foreach (wd[i]) if (regs_a[8'h10 + i] !== wd[i]) begin
            $display("ERROR: %s: regs_a[%0h] = %h, expected %h", name, 8'h10 + i, regs_a[8'h10 + i], wd[i]); errors++;
        end
        if (a_nwe - na != 4 || b_nwe != nb) begin
            $display("ERROR: %s: register writes A %0d (exp 4) B %0d (exp 0)", name, a_nwe - na, b_nwe - nb); errors++;
        end

        // 2. pointer set + Sr read of 5 bytes (0x0F..0x13), NACK last
        nra = a_nre;
        fw_read(DEVA, 1, 8'h0f, 5, rd, nk);
        if (nk) begin $display("ERROR: %s: read NACKed", name); errors++; end
        exp = {"S ", b2s({DEVA, 1'b0}, 0), b2s(8'h0f, 0), "Sr ", b2s({DEVA, 1'b1}, 0)};
        for (int i = 0; i < 5; i++) exp = {exp, b2s(regs_a[8'h0f + i], i == 4)};
        exp = {exp, "P "};
        check_trans({name, " ptr + Sr read A"}, exp);
        for (int i = 0; i < 5; i++) if (rd[i] !== regs_a[8'h0f + i]) begin
            $display("ERROR: %s: RXDATA byte %0d = %h, expected %h", name, i, rd[i], regs_a[8'h0f + i]); errors++;
        end
        if (a_nre - nra != 5) begin $display("ERROR: %s: %0d register reads, expected 5", name, a_nre - nra); errors++; end

        // 3. read 2 bytes from the kept pointer (0x14, 0x15)
        fw_read(DEVA, 0, 8'h00, 2, rd, nk);
        exp = {"S ", b2s({DEVA, 1'b1}, 0), b2s(regs_a[8'h14], 0), b2s(regs_a[8'h15], 1), "P "};
        check_trans({name, " read A kept pointer"}, exp);
        if (rd[0] !== regs_a[8'h14] || rd[1] !== regs_a[8'h15]) begin
            $display("ERROR: %s: kept-pointer read %h %h", name, rd[0], rd[1]); errors++;
        end

        // 4. wrong address (write and read): NACK, no register access
        na = a_nwe + a_nre + b_nwe + b_nre;
        i2c(STA | WR, {DEVX, 1'b0}, st);
        if (!st[1]) begin $display("ERROR: %s: wrong address (W) ACKed", name); errors++; end
        i2c(STO, 8'h00, st);
        i2c(STA | WR | STO, {DEVX, 1'b1}, st);
        if (!st[1]) begin $display("ERROR: %s: wrong address (R) ACKed", name); errors++; end
        check_trans({name, " wrong address"},
                    {"S ", b2s({DEVX, 1'b0}, 1), "P ", "S ", b2s({DEVX, 1'b1}, 1), "P "});
        if (a_nwe + a_nre + b_nwe + b_nre != na) begin $display("ERROR: %s: register access on wrong address", name); errors++; end
        if (scl !== 1 || sda !== 1) begin $display("ERROR: %s: bus not free", name); errors++; end

        // 5. second slave: write 3 bytes, A must be untouched
        foreach (snap_a[i]) snap_a[i] = regs_a[i];
        wd = new[3];
        foreach (wd[i]) wd[i] = 8'($urandom);
        fw_write(DEVB, 8'h10, wd, nk);
        exp = {"S ", b2s({DEVB, 1'b0}, 0), b2s(8'h10, 0)};
        foreach (wd[i]) exp = {exp, b2s(wd[i], 0)};
        exp = {exp, "P "};
        check_trans({name, " write B"}, exp);
        foreach (wd[i]) if (regs_b[8'h10 + i] !== wd[i]) begin
            $display("ERROR: %s: regs_b[%0h] = %h, expected %h", name, 8'h10 + i, regs_b[8'h10 + i], wd[i]); errors++;
        end
        foreach (snap_a[i]) if (regs_a[i] !== snap_a[i]) begin
            $display("ERROR: %s: slave A register %0h changed by a write to B", name, i); errors++;
        end

        // 6. one frame: set A pointer, Sr to B (read B from its kept pointer 0x13..)
        //    then a separate read of A continues at the pointer set in the frame
        i2c(STA | WR, {DEVA, 1'b0}, st);
        i2c(WR, 8'h11, st);
        i2c(STA | WR, {DEVB, 1'b1}, st);
        if (st[1]) begin $display("ERROR: %s: B NACKed after Sr", name); errors++; end
        i2c(RD, 8'h00, st);               apb_read(R_RX, d); rd = new[2]; rd[0] = d[7:0];
        i2c(RD | NACK | STO, 8'h00, st);  apb_read(R_RX, d); rd[1] = d[7:0];
        exp = {"S ", b2s({DEVA, 1'b0}, 0), b2s(8'h11, 0), "Sr ", b2s({DEVB, 1'b1}, 0),
               b2s(regs_b[8'h13], 0), b2s(regs_b[8'h14], 1), "P "};
        check_trans({name, " A ptr, Sr read B"}, exp);
        if (rd[0] !== regs_b[8'h13] || rd[1] !== regs_b[8'h14]) begin
            $display("ERROR: %s: B read %h %h, expected %h %h", name, rd[0], rd[1], regs_b[8'h13], regs_b[8'h14]); errors++;
        end
        fw_read(DEVA, 0, 8'h00, 3, rd, nk);
        exp = {"S ", b2s({DEVA, 1'b1}, 0), b2s(regs_a[8'h11], 0), b2s(regs_a[8'h12], 0),
               b2s(regs_a[8'h13], 1), "P "};
        check_trans({name, " read A after Sr to B"}, exp);
        for (int i = 0; i < 3; i++) if (rd[i] !== regs_a[8'h11 + i]) begin
            $display("ERROR: %s: A read byte %0d = %h, expected %h", name, i, rd[i], regs_a[8'h11 + i]); errors++;
        end

        // 7. CMD while BUSY is ignored (no extra bus activity, data intact)
        apb_write(R_TX, {24'd0, DEVB, 1'b0});
        apb_write(R_CMD, STA | WR);
        apb_write(R_CMD, STA | WR | STO);   // ignored: busy
        apb_write(R_TX, 32'h77);             // TXDATA change while busy must not affect the byte
        st = 0; while (!st[3]) apb_read(R_ST, st);
        i2c(WR | STO, 8'h20, st);            // pointer only
        check_trans({name, " CMD while busy"}, {"S ", b2s({DEVB, 1'b0}, 0), b2s(8'h20, 0), "P "});

        $display("%s measured: tHD;STA %0.0f  tSU;STA %0.0f  tSU;STO %0.0f  tBUF %0.0f  tLOW %0.0f  tHIGH %0.0f ns",
                 name, m_hdsta, m_susta, m_susto, m_buf, m_low, m_high);
        $display("%s measured: tSU;DAT %0.0f  tHD;DAT(min) %0.0f  tVD;DAT slave(max) %0.0f ns  f_SCL(max) %0.1f kHz",
                 name, m_sudat, m_hddat, m_vd, 1.0e6 / m_per);
        $display("%s spec    : tHD;STA %0.0f  tSU;STA %0.0f  tSU;STO %0.0f  tBUF %0.0f  tLOW %0.0f  tHIGH %0.0f  tSU;DAT %0.0f  tVD %0.0f  f %0.0f kHz",
                 name, s_hdsta, s_susta, s_susto, s_buf, s_low, s_high, s_sudat, s_vd, s_fmax / 1e3);
        if (m_hddat < 300.0) begin
            $display("ERROR: %s: internal SDA hold tHD;DAT(min) = %0.0f ns < 300 ns", name, m_hddat);
            errors++;
        end
        if (n_viol != 0) begin
            $display("ERROR: %s: %0d timing violations", name, n_viol);
            errors += n_viol;
        end
    endtask

    logic [31:0] st0;
    initial begin
        $dumpfile("wave.vcd");
        $dumpvars(0, tb_dig_i2c_apb_interop);
        for (int i = 0; i < 128; i++) begin regs_a[i] = 8'(i ^ 8'h5a); regs_b[i] = 8'(8'hc0 + i); end
        s_hdsta = 0; s_susta = 0; s_susto = 0; s_buf = 0; s_low = 0; s_high = 0; s_sudat = 0;
        s_vd = 1e9; s_fmax = 1e9;
        reset_meas();
        repeat (3) @(posedge clk);
        #1 rst_n = 1;
        apb_read(R_PRE, st0);
        if (st0 !== 32'd124) begin $display("ERROR: PRESCALE reset %0d", st0); errors++; end
        apb_write(R_CTRL, 32'h1);

        run_speed(16'd124, 0, "SM100k(p=124)");
        run_speed(16'd32,  1, "FM400k(p=32)");

        if (errors == 0) $display("PASS tb_dig_i2c_apb_interop");
        else $error("FAIL tb_dig_i2c_apb_interop: %0d errors", errors);
        $finish;
    end

    initial begin
        #40ms $error("timeout"); $finish;
    end
endmodule
