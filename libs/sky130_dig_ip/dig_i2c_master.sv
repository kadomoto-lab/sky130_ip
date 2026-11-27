`timescale 1ns/1ps
// dig_i2c_master: I2C master core with a byte-level command interface.
//
// Pins are open-drain style: the pad pulls the line low while *_o_en = 1 and
// releases it (external pull-up) while *_o_en = 0; *_i read the line.
//
// Timing: one quarter of an SCL period lasts (prescale + 1) clk, so
//   f_SCL ~= f_clk / (4 * (prescale + 1))   (plus synchronizer / stretching)
//   e.g. f_clk = 50 MHz: prescale = 124 -> ~99 kHz (Standard-mode),
//   prescale = 32 -> ~360 kHz (Fast-mode). The SCL low time is exactly 2
//   quarters, so Fast-mode (tLOW >= 1.3 us) needs (prescale + 1) / f_clk
//   >= 0.65 us, i.e. prescale >= 32 at 50 MHz; 400 kHz itself is not reachable
//   in spec (the high time is 2 quarters + input latency).
// Inputs: scl_i / sda_i go through 2-FF synchronizers and a glitch filter (a
// level change is accepted only after it was stable for FILT clk), so spikes
// shorter than FILT clk are suppressed (UM10204 tSP = 50 ns: FILT * T_clk must
// be >= 50 ns, e.g. FILT = 4 at 50 MHz = 80 ns). Input latency 2..3 + FILT clk.
// Clock stretching: after releasing SCL the master waits until SCL reads high
// before it times the high phase, so a slave holding SCL low stretches it.
// prescale may be changed at any time (a lower value ends the current quarter
// at once); the quarter in progress uses the new value.
//
// Command interface: when busy = 0, a cmd_valid pulse latches the flags and
// tx_data and runs, in this order:
//   cmd_start : START (a repeated START if the master already owns the bus)
//   cmd_write : send tx_data (MSB first), then read the ACK bit -> rx_nack
//   cmd_read  : receive a byte -> rx_data, then send ACK (cmd_nack = 0) or
//               NACK (cmd_nack = 1)
//   cmd_stop  : STOP
// (cmd_write and cmd_read together: write wins.) done pulses one clk at the
// end. arb_lost is set with done when a 1 driven by the master (data bit or
// START) reads back 0; the master then releases both lines and stops.
// Between commands the master holds SCL low (it owns the bus) unless the last
// command ended with STOP.
module dig_i2c_master #(
    parameter int FILT = 4      // input glitch filter length (clk), >= 1
) (
    input  logic        clk,
    input  logic        rst_n,
    input  logic [15:0] prescale,
    // command interface
    input  logic        cmd_valid,
    input  logic        cmd_start,
    input  logic        cmd_stop,
    input  logic        cmd_write,
    input  logic        cmd_read,
    input  logic        cmd_nack,
    input  logic [7:0]  tx_data,
    output logic [7:0]  rx_data,
    output logic        rx_nack,
    output logic        busy,
    output logic        done,
    output logic        arb_lost,
    // open-drain pins
    input  logic        scl_i,
    output logic        scl_o_en,
    input  logic        sda_i,
    output logic        sda_o_en
);
    typedef enum logic [1:0] {S_IDLE, S_START, S_BIT, S_STOP} state_t;
    state_t      state;
    logic [2:0]  phase;
    logic [15:0] cnt;
    logic [3:0]  bitn;           // 0..7 data bits, 8 = ACK bit
    logic [7:0]  sr;
    logic        rbit;           // SDA sampled at the end of the SCL high time
    logic        f_stop, f_write, f_read, f_nack;
    localparam int CW = $clog2(FILT + 1);
    logic [1:0]  scl_q, sda_q;
    logic        scl_s, sda_s;   // synchronized + filtered SCL / SDA
    logic [CW-1:0] scl_cnt, sda_cnt;
    logic        tick, wait_scl, drive_bit, last_phase;
    logic        scl_d, sda_d;   // desired "pull low" values

    // 2-FF synchronizers + glitch filters (same scheme as dig_i2c_slave)
    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            scl_q   <= 2'b11;
            sda_q   <= 2'b11;
            scl_s   <= 1'b1;
            sda_s   <= 1'b1;
            scl_cnt <= '0;
            sda_cnt <= '0;
        end else begin
            scl_q <= {scl_q[0], scl_i};
            sda_q <= {sda_q[0], sda_i};
            if (scl_q[1] == scl_s) scl_cnt <= '0;
            else if (scl_cnt == CW'(FILT - 1)) begin scl_s <= scl_q[1]; scl_cnt <= '0; end
            else scl_cnt <= scl_cnt + 1'b1;
            if (sda_q[1] == sda_s) sda_cnt <= '0;
            else if (sda_cnt == CW'(FILT - 1)) begin sda_s <= sda_q[1]; sda_cnt <= '0; end
            else sda_cnt <= sda_cnt + 1'b1;
        end
    end

    // bit value driven in S_BIT (1 = release)
    always_comb begin
        if (bitn == 4'd8) drive_bit = f_write ? 1'b1 : f_nack;
        else              drive_bit = f_write ? sr[7] : 1'b1;
    end

    // phase tables: phase 1 of every operation waits for SCL high
    always_comb begin
        scl_d      = scl_o_en;
        sda_d      = sda_o_en;
        wait_scl   = 1'b0;
        last_phase = 1'b0;
        case (state)
            S_START: begin
                case (phase)
                    3'd0:    begin sda_d = 1'b0; scl_d = scl_o_en; end
                    3'd1:    begin sda_d = 1'b0; scl_d = 1'b0; wait_scl = 1'b1; end
                    3'd2:    begin sda_d = 1'b0; scl_d = 1'b0; end
                    3'd3,
                    3'd4:    begin sda_d = 1'b1; scl_d = 1'b0; end
                    default: begin sda_d = 1'b1; scl_d = 1'b1; last_phase = 1'b1; end
                endcase
            end
            S_STOP: begin
                case (phase)
                    3'd0:    begin sda_d = 1'b1; scl_d = 1'b1; end
                    3'd1:    begin sda_d = 1'b1; scl_d = 1'b0; wait_scl = 1'b1; end
                    3'd2:    begin sda_d = 1'b1; scl_d = 1'b0; end
                    3'd3:    begin sda_d = 1'b0; scl_d = 1'b0; end
                    default: begin sda_d = 1'b0; scl_d = 1'b0; last_phase = 1'b1; end
                endcase
            end
            S_BIT: begin
                sda_d = ~drive_bit;
                case (phase)
                    3'd0:    scl_d = 1'b1;
                    3'd1:    begin scl_d = 1'b0; wait_scl = 1'b1; end
                    3'd2:    scl_d = 1'b0;
                    default: begin scl_d = 1'b1; last_phase = 1'b1; end
                endcase
            end
            default: ;
        endcase
    end

    // quarter-period timer, held while waiting for SCL to read high
    // (>= so that lowering prescale mid-quarter cannot run cnt up to the wrap)
    assign tick = (cnt >= prescale) && !(wait_scl && !scl_s);

    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state    <= S_IDLE;
            phase    <= '0;
            cnt      <= '0;
            bitn     <= '0;
            sr       <= '0;
            rbit     <= 1'b0;
            f_stop   <= 1'b0;
            f_write  <= 1'b0;
            f_read   <= 1'b0;
            f_nack   <= 1'b0;
            rx_data  <= '0;
            rx_nack  <= 1'b0;
            busy     <= 1'b0;
            done     <= 1'b0;
            arb_lost <= 1'b0;
            scl_o_en <= 1'b0;
            sda_o_en <= 1'b0;
        end else begin
            done     <= 1'b0;
            scl_o_en <= scl_d;
            sda_o_en <= sda_d;
            if (state == S_IDLE) begin
                cnt   <= '0;
                phase <= '0;
                if (cmd_valid) begin
                    busy     <= 1'b1;
                    arb_lost <= 1'b0;
                    f_stop   <= cmd_stop;
                    f_write  <= cmd_write;
                    f_read   <= cmd_read && !cmd_write;
                    f_nack   <= cmd_nack;
                    sr       <= tx_data;
                    bitn     <= '0;
                    if (cmd_start)                  state <= S_START;
                    else if (cmd_write || cmd_read) state <= S_BIT;
                    else if (cmd_stop)              state <= S_STOP;
                    else begin busy <= 1'b0; done <= 1'b1; end
                end
            end else if (!tick) begin
                if (!(wait_scl && !scl_s)) cnt <= cnt + 1'b1;
                else                        cnt <= '0;
            end else begin
                cnt   <= '0;
                phase <= phase + 1'b1;
                // sample at the end of the SCL high time
                if (state == S_BIT && phase == 3'd2) begin
                    if (bitn == 4'd8) begin
                        if (f_write) rx_nack <= sda_s;
                    end
                    rbit <= sda_s;
                end
                // arbitration: a released (1) SDA that reads 0 while SCL is high
                if ((state == S_START && phase == 3'd2 && !sda_s) ||
                    (state == S_BIT && phase == 3'd2 && bitn != 4'd8 && f_write &&
                     sr[7] && !sda_s)) begin
                    arb_lost <= 1'b1;
                    state    <= S_IDLE;
                    busy     <= 1'b0;
                    done     <= 1'b1;
                    scl_o_en <= 1'b0;
                    sda_o_en <= 1'b0;
                end else if (last_phase) begin
                    phase <= '0;
                    case (state)
                        S_START: begin
                            if (f_write || f_read) state <= S_BIT;
                            else if (f_stop)       state <= S_STOP;
                            else begin state <= S_IDLE; busy <= 1'b0; done <= 1'b1; end
                        end
                        S_BIT: begin
                            // shift only now, so SDA cannot change in the same
                            // clk as SCL is pulled low (hold time)
                            if (bitn != 4'd8) sr <= {sr[6:0], rbit};
                            if (bitn == 4'd7 && f_read) rx_data <= {sr[6:0], rbit};
                            if (bitn == 4'd8) begin
                                bitn <= '0;
                                if (f_stop) state <= S_STOP;
                                else begin state <= S_IDLE; busy <= 1'b0; done <= 1'b1; end
                            end else begin
                                bitn <= bitn + 1'b1;
                            end
                        end
                        default: begin   // S_STOP
                            state <= S_IDLE;
                            busy  <= 1'b0;
                            done  <= 1'b1;
                        end
                    endcase
                end
            end
        end
    end
endmodule
