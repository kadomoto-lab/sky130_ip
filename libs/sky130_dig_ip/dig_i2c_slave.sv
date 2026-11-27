`timescale 1ns/1ps
// dig_i2c_slave: I2C slave (7-bit address) that gives an I2C master access to
// a register bank through the same register bus as dig_spi_slave.
//
// Pins are open-drain style (pull low while *_o_en = 1). SCL and SDA go
// through 2-FF synchronizers and a glitch filter: a level change is accepted
// only after it was stable for FILT clk (spikes shorter than that are
// ignored, e.g. FILT = 4 at 50 MHz rejects < 80 ns). The slave never
// stretches SCL (scl_o_en is always 0): read data is fetched during the ACK
// bit.
// SDA hold: the slave changes SDA (2..3 + FILT + 1 + HOLD) clk after SCL
// falls, so it provides the internal hold time of UM10204 (>= 300 ns after
// SCL, to bridge a slow SCL fall). Choose (3 + FILT + HOLD) / f_clk >= 300 ns
// and < tVD;DAT (0.9 us Fast-mode): the defaults FILT = 4, HOLD = 8 give
// 300 ns at 50 MHz.
// Requirements: SCL high time >= FILT + 6 clk, SCL low time >= FILT + HOLD
// + 6 clk (defaults: f_clk >= ~ 50 x f_SCL in Standard / Fast-mode).
//
// Protocol (register pointer, auto-increment, 7-bit pointer, wraps 7F -> 00):
//   write: S {dev_addr,0} A  PTR A  D0 A  D1 A ... P   (D0 -> reg[PTR], D1 -> reg[PTR+1], ...)
//          a write with only PTR just sets the pointer.
//   read : S {dev_addr,1} A  D0 A  D1 A ... Dn N P    (D0 = reg[PTR], PTR+1, ...)
//          usually after setting PTR: S {addr,0} A PTR A Sr {addr,1} A D0 ...
//   A wrong device address is not acknowledged and the slave ignores the bus
//   until the next START. Bit 7 of PTR is ignored. The pointer is kept
//   between transactions.
//
// Register bus (clk domain): reg_we pulses one clk with reg_addr / reg_wdata;
// reg_re pulses one clk with reg_addr and reg_rdata is captured on the next
// clk edge. One read is issued per transmitted byte (no prefetch past the
// last byte acknowledged by the master).
// addressed = 1 from the address ACK until STOP / START; in a read it drops
// already when the master NACKs a byte (end of the read).
module dig_i2c_slave #(
    parameter int FILT = 4,     // input glitch filter (clk), >= 1
    parameter int HOLD = 8      // extra SDA hold delay after SCL falls (clk), >= 0
) (
    input  logic       clk,
    input  logic       rst_n,
    input  logic [6:0] dev_addr,
    // open-drain pins
    input  logic       scl_i,
    output logic       scl_o_en,
    input  logic       sda_i,
    output logic       sda_o_en,
    // register bus
    output logic [6:0] reg_addr,
    output logic [7:0] reg_wdata,
    output logic       reg_we,
    output logic       reg_re,
    input  logic [7:0] reg_rdata,
    // status
    output logic       addressed     // 1 from address ACK until STOP / START (read: until the master NACKs)
);
    localparam int CW = $clog2(FILT + 1);
    localparam int HW = $clog2(HOLD + 2);

    // ---------------- synchronizers + glitch filters ----------------
    logic [1:0]    scl_q, sda_q;
    logic          scl_f, sda_f, scl_p, sda_p;
    logic [CW-1:0] scl_cnt, sda_cnt;

    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            scl_q   <= 2'b11;
            sda_q   <= 2'b11;
            scl_f   <= 1'b1;
            sda_f   <= 1'b1;
            scl_p   <= 1'b1;
            sda_p   <= 1'b1;
            scl_cnt <= '0;
            sda_cnt <= '0;
        end else begin
            scl_q <= {scl_q[0], scl_i};
            sda_q <= {sda_q[0], sda_i};
            scl_p <= scl_f;
            sda_p <= sda_f;
            if (scl_q[1] == scl_f) scl_cnt <= '0;
            else if (scl_cnt == CW'(FILT - 1)) begin scl_f <= scl_q[1]; scl_cnt <= '0; end
            else scl_cnt <= scl_cnt + 1'b1;
            if (sda_q[1] == sda_f) sda_cnt <= '0;
            else if (sda_cnt == CW'(FILT - 1)) begin sda_f <= sda_q[1]; sda_cnt <= '0; end
            else sda_cnt <= sda_cnt + 1'b1;
        end
    end

    logic start_c, stop_c, scl_rise, scl_fall, scl_fall_f;
    assign start_c    = scl_f && scl_p && sda_p && !sda_f;
    assign stop_c     = scl_f && scl_p && !sda_p && sda_f;
    assign scl_rise   = scl_f && !scl_p;
    assign scl_fall_f = !scl_f && scl_p;

    // SDA hold delay: the protocol acts on SCL falling HOLD clk late
    logic [HW-1:0] hold_cnt;
    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n)                  hold_cnt <= '0;
        else if (start_c || stop_c)  hold_cnt <= '0;
        else if (scl_fall_f)         hold_cnt <= HW'(HOLD);
        else if (hold_cnt != '0)     hold_cnt <= hold_cnt - 1'b1;
    end
    assign scl_fall = (HOLD == 0) ? scl_fall_f : (hold_cnt == HW'(1));

    // ---------------- protocol ----------------
    typedef enum logic [2:0] {M_IDLE, M_ADDR, M_PTR, M_WDATA, M_READ, M_IGNORE} mode_t;
    mode_t      mode;
    logic [3:0] bitcnt;        // rising SCL edges in this byte (9 = ACK bit seen)
    logic [7:0] rx_sr, tx_sr, rd_buf;
    logic [6:0] ptr;
    logic       rd_pend;

    assign scl_o_en  = 1'b0;
    assign addressed = (mode == M_PTR) || (mode == M_WDATA) || (mode == M_READ);

    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            mode      <= M_IDLE;
            bitcnt    <= '0;
            rx_sr     <= '0;
            tx_sr     <= '0;
            rd_buf    <= '0;
            ptr       <= '0;
            rd_pend   <= 1'b0;
            sda_o_en  <= 1'b0;
            reg_addr  <= '0;
            reg_wdata <= '0;
            reg_we    <= 1'b0;
            reg_re    <= 1'b0;
        end else begin
            reg_we  <= 1'b0;
            reg_re  <= 1'b0;
            rd_pend <= reg_re;
            if (rd_pend) rd_buf <= reg_rdata;
            if (start_c) begin
                mode     <= M_ADDR;
                bitcnt   <= '0;
                sda_o_en <= 1'b0;
            end else if (stop_c) begin
                mode     <= M_IDLE;
                bitcnt   <= '0;
                sda_o_en <= 1'b0;
            end else if (mode != M_IDLE && mode != M_IGNORE) begin
                if (scl_rise) begin
                    if (bitcnt < 4'd8) begin
                        rx_sr  <= {rx_sr[6:0], sda_f};
                        bitcnt <= bitcnt + 1'b1;
                    end else if (bitcnt == 4'd8) begin
                        bitcnt <= 4'd9;
                        if (mode == M_READ) begin
                            if (sda_f) mode <= M_IGNORE;       // NACK: end of read
                            else begin
                                reg_addr <= ptr;
                                reg_re   <= 1'b1;
                            end
                        end
                    end
                end else if (scl_fall) begin
                    if (bitcnt == 4'd8) begin
                        case (mode)
                            M_ADDR: begin
                                if (rx_sr[7:1] == dev_addr) begin
                                    sda_o_en <= 1'b1;
                                    mode     <= rx_sr[0] ? M_READ : M_PTR;
                                end else begin
                                    mode     <= M_IGNORE;
                                end
                            end
                            M_PTR: begin
                                ptr      <= rx_sr[6:0];
                                sda_o_en <= 1'b1;
                                mode     <= M_WDATA;
                            end
                            M_WDATA: begin
                                reg_addr  <= ptr;
                                reg_wdata <= rx_sr;
                                reg_we    <= 1'b1;
                                ptr       <= ptr + 1'b1;
                                sda_o_en  <= 1'b1;
                            end
                            default: sda_o_en <= 1'b0;         // M_READ: master ACKs
                        endcase
                    end else if (bitcnt == 4'd9) begin
                        bitcnt <= '0;
                        if (mode == M_READ) begin
                            tx_sr    <= {rd_buf[6:0], 1'b0};
                            sda_o_en <= ~rd_buf[7];
                            ptr      <= ptr + 1'b1;
                        end else begin
                            sda_o_en <= 1'b0;
                        end
                    end else if (mode == M_READ && bitcnt != 4'd0) begin
                        sda_o_en <= ~tx_sr[7];
                        tx_sr    <= {tx_sr[6:0], 1'b0};
                    end
                end
            end else begin
                sda_o_en <= 1'b0;
            end
        end
    end
endmodule
