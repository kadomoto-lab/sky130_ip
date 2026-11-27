`timescale 1ns/1ps
// Self-checking testbench for dig_comms_fifo (fill, overflow, drain, mixed, clr).
module tb_dig_comms_fifo;
    logic clk = 0, rst_n = 0, clr = 0, push = 0, pop = 0;
    logic [7:0] wdata = 0, rdata;
    logic full, empty;
    logic [3:0] count;
    int errors = 0;
    logic [7:0] model [$];

    dig_comms_fifo #(.WIDTH(8), .DEPTH(8)) dut (.*);

    always #5 clk = ~clk;

    task automatic step(input logic p, input logic q, input logic [7:0] d);
        push = p; pop = q; wdata = d;
        @(posedge clk);
        #1;
        push = 0; pop = 0;
    endtask

    task automatic check_head();
        if (model.size() == 0) begin
            if (!empty) begin $error("expected empty"); errors++; end
        end else begin
            if (empty) begin $error("unexpected empty"); errors++; end
            else if (rdata !== model[0]) begin
                $error("head %h expected %h", rdata, model[0]); errors++;
            end
        end
        if (count != model.size()) begin $error("count %0d expected %0d", count, model.size()); errors++; end
        if (full != (model.size() == 8)) begin $error("full flag wrong"); errors++; end
    endtask

    initial begin
        $dumpfile("wave.vcd");
        $dumpvars(0, tb_dig_comms_fifo);
        repeat (3) @(posedge clk);
        #1 rst_n = 1;
        check_head();
        // fill beyond full
        for (int i = 0; i < 10; i++) begin
            step(1, 0, 8'h10 + i[7:0]);
            if (model.size() < 8) model.push_back(8'h10 + i[7:0]);
            check_head();
        end
        // full: push + pop in the same clk is accepted (count stays 8)
        for (int i = 0; i < 3; i++) begin
            void'(model.pop_front()); model.push_back(8'hE0 + i[7:0]);
            step(1, 1, 8'hE0 + i[7:0]);
            check_head();
        end
        // drain beyond empty
        for (int i = 0; i < 10; i++) begin
            step(0, 1, 0);
            if (model.size() > 0) void'(model.pop_front());
            check_head();
        end
        // random mixed traffic
        for (int i = 0; i < 300; i++) begin
            logic p, q; logic [7:0] d;
            p = 1'($urandom); q = 1'($urandom); d = 8'($urandom);
            begin
                bit was_full, was_empty;
                was_full = (model.size() == 8); was_empty = (model.size() == 0);
                if (q && !was_empty) void'(model.pop_front());
                if (p && (!was_full || q)) model.push_back(d);
            end
            step(p, q, d);
            check_head();
        end
        // clear
        clr = 1; @(posedge clk); #1 clr = 0;
        model.delete();
        check_head();
        if (errors == 0) $display("PASS tb_dig_comms_fifo");
        else $error("FAIL tb_dig_comms_fifo: %0d errors", errors);
        $finish;
    end
endmodule
