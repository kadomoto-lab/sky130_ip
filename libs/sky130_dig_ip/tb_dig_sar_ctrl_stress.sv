`timescale 1ns/1ps
// Stress testbench for dig_sar_ctrl, N = 4..12 with SAMPLE_CYCLES 1..5 (N = 8
// uses the default SAMPLE_CYCLES = 2). Every instance gets an ideal
// comparator for an integer input code X (Vin = X + 0.5 LSB, cmp = X >= dac),
// and is checked cycle by cycle against the documented sequence:
//   start sampled in idle -> sample = 1 for SAMPLE_CYCLES cycles, dac = MID;
//   N convert cycles, dac = binary-search trial code (MSB first);
//   done pulses one cycle SAMPLE_CYCLES + N cycles after the start edge,
//   dout = X, dac holds X (single shot), busy = 1 from start to done;
//   continuous mode (start held): next conversion at once, period SC + N.
// Stress: exhaustive sweep of every code for every N (single shot, and
// continuous mode with a new code each conversion), comparator glitches
// between clock edges, start pulses while busy (ignored), start in the last
// convert cycle and in the done cycle.
// Mismatches print "ERROR: ..." and are counted; a final $error fails the run.
module tb_dig_sar_ctrl_stress;
    localparam int NI = 9;
    logic clk = 0, rst_n = 0;
    int errors = 0, finished = 0;
    int nconv [NI];
    always #5 clk = ~clk;

    for (genvar g = 0; g < NI; g++) begin : g_inst
        localparam int N  = 4 + g;
        localparam int SC = (N == 8) ? 2 : (g % 5) + 1;
        localparam logic [N-1:0] MID = {1'b1, {(N-1){1'b0}}};
        logic start = 0, glitch = 0;
        int   X = 0;
        logic sample, done, busy, cmp;
        logic [N-1:0] dac, dout;
        assign cmp = (X >= int'(dac)) ^ glitch;
        dig_sar_ctrl #(.N(N), .SAMPLE_CYCLES(SC)) dut (
            .clk, .rst_n, .start, .cmp, .sample, .dac, .dout, .done, .busy);

        // random comparator glitches between edges (negedge + 1 .. + 3 ns; posedge at + 5)
        bit glitch_en = 0;
        always @(negedge clk) if (glitch_en && ($urandom % 3 == 0)) begin
            #1 glitch = 1; #2 glitch = 0;
        end

        task automatic chk(input bit c, input string what, input int x, input int cyc);
            if (!c) begin
                $display("ERROR: N=%0d SC=%0d X=%0d cycle %0d: %s (sample=%b busy=%b done=%b dac=%0d dout=%0d)",
                         N, SC, x, cyc, what, sample, busy, done, dac, dout);
                errors++;
            end
        endtask

        // One conversion of code x. Called at a negedge with the controller
        // idle (chained = 0: start is raised now and sampled at the next edge),
        // or (chained = 1) at the negedge of the done cycle of a continuous
        // conversion, which is already sample cycle 0 of the next one.
        // Returns at the negedge of the done cycle.
        // cont: keep start = 1 afterwards (continuous mode).
        // busy_pulse >= 0: pulse start at that cycle index while busy (single mode).
        task automatic conv(input int x, input bit cont, input int busy_pulse, input bit chained = 0);
            logic [N-1:0] tr, acc;
            int cyc;
            X = x;
            if (!chained) begin
                start = 1;
                @(negedge clk);
            end
            cyc = 0;
            if (!cont) start = 0;
            // SAMPLE phase
            for (int c = 0; c < SC; c++) begin
                chk(sample === 1'b1, "sample not 1 in sample phase", x, cyc);
                chk(busy === 1'b1, "busy not 1 in sample phase", x, cyc);
                if (!(chained && c == 0))   // chained: sample cycle 0 is the previous done cycle
                    chk(done === 1'b0, "done in sample phase", x, cyc);
                chk(dac === MID, "dac != midscale in sample phase", x, cyc);
                if (busy_pulse == cyc) start = 1;
                @(negedge clk); cyc++;
                if (!cont) start = 0;
            end
            // CONVERT phase
            acc = '0;
            for (int k = N - 1; k >= 0; k--) begin
                tr = acc | (N'(1) << k);
                chk(sample === 1'b0, "sample in convert phase", x, cyc);
                chk(busy === 1'b1, "busy not 1 in convert phase", x, cyc);
                chk(done === 1'b0, "done early", x, cyc);
                chk(dac === tr, $sformatf("dac trial code %0d, expected %0d", dac, tr), x, cyc);
                if (x >= int'(tr)) acc = tr;
                if (busy_pulse == cyc && k != 0) start = 1;
                @(negedge clk); cyc++;
                if (!cont) start = 0;
            end
            // done cycle (cyc == SC + N)
            chk(done === 1'b1, "done not 1 SC+N cycles after start", x, cyc);
            chk(dout === N'(x), $sformatf("dout %0d, expected %0d", dout, x), x, cyc);
            if (cont) begin
                chk(sample === 1'b1 && busy === 1'b1, "continuous: next conversion did not start", x, cyc);
                chk(dac === MID, "continuous: dac != midscale", x, cyc);
            end else begin
                chk(busy === 1'b0, "busy still 1 in done cycle (single shot)", x, cyc);
                chk(sample === 1'b0, "sample in done cycle", x, cyc);
                chk(dac === N'(x), "dac does not hold result", x, cyc);
            end
            nconv[g]++;
        endtask

        initial begin
            int x;
            nconv[g] = 0;
            @(posedge rst_n);
            @(negedge clk); @(negedge clk);
            chk(!busy && !done && !sample, "not idle after reset", 0, 0);

            // 1. exhaustive single-shot sweep, no glitches
            for (int v = 0; v < (1 << N); v++) begin
                conv(v, 0, -1);
                @(negedge clk);
                // idle for a cycle: done must drop, dac / dout hold
                chk(done === 1'b0 && busy === 1'b0, "done longer than one cycle / busy", v, -1);
                chk(dout === N'(v) && dac === N'(v), "result not held in idle", v, -1);
            end

            // 2. exhaustive sweep with comparator glitches and start pulses while busy
            glitch_en = 1;
            for (int v = 0; v < (1 << N); v++) begin
                conv(v, 0, $urandom_range(0, SC + N - 2));
                @(negedge clk);    // idle gap (start pulse in the last convert cycle excluded here)
            end

            // 3. continuous mode: start held, new code every conversion (exhaustive), glitches on
            x = $urandom_range(0, (1 << N) - 1);
            conv(x, 1, -1);
            for (int v = 0; v < (1 << N); v++) conv((v * 37 + 11) % (1 << N), 1, -1, 1);
            conv((1 << N) - 1, 0, -1, 1);  // last one: start released at once
            @(negedge clk);
            chk(!busy && !sample, "did not return to idle after continuous mode", 0, -1);

            // 4. start in the done cycle (controller idle again): accepted at once
            glitch_en = 0;
            for (int i = 0; i < 20; i++) begin
                X = $urandom_range(0, (1 << N) - 1);
                conv(X, 0, -1);           // returns at the done cycle negedge
                conv((X * 5 + 3) % (1 << N), 0, -1);
                @(negedge clk);
            end

            // 5. reset in the middle of a conversion: all instances start together,
            //    the top-level block resets them 4 cycles later
            finished++;
            wait (finished == NI);
            @(negedge clk);
            X = 3; start = 1; @(negedge clk); start = 0;
        end
    end

    // async reset mid-conversion, after every instance finished its sequence
    initial begin
        $dumpfile("wave.vcd");
        $dumpvars(0, tb_dig_sar_ctrl_stress);
        #23 rst_n = 1;
        wait (finished == NI);
        repeat (5) @(negedge clk);
        if (g_inst[4].busy !== 1'b1 || g_inst[8].busy !== 1'b1) begin $display("ERROR: not converting before reset"); errors++; end
        #2 rst_n = 0;
        #1;
        if (g_inst[4].busy !== 1'b0 || g_inst[4].dac !== '0 || g_inst[4].dout !== '0 || g_inst[4].done !== 1'b0 ||
            g_inst[4].sample !== 1'b0) begin
            $display("ERROR: async reset did not clear N=8 outputs"); errors++;
        end
        for (int i = 0; i < NI; i++) $display("N=%0d: %0d conversions checked", 4 + i, nconv[i]);
        if (errors == 0) $display("PASS tb_dig_sar_ctrl_stress");
        else $error("FAIL tb_dig_sar_ctrl_stress: %0d errors", errors);
        $finish;
    end
    initial begin #10ms; $error("timeout (finished %0d of %0d)", finished, NI); $finish; end
endmodule
