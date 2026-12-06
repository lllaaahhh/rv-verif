`timescale 1ns/1ps
module tb;
    reg clk = 0, reset = 1;
    wire [3:0] q;
    reg [3:0] expect_q;
    integer i, errors;

    cnt4 dut (.clk(clk), .reset(reset), .q(q));
    always #5 clk = ~clk;

    initial begin
        errors = 0;
        expect_q = 0;
        @(posedge clk); #1;
        reset = 0;
        for (i = 0; i < 40; i = i + 1) begin
            @(posedge clk); #1;
            expect_q = expect_q + 4'd1;
            if (q !== expect_q) begin
                $display("MISMATCH at %0d: q=%d expect=%d", i, q, expect_q);
                errors = errors + 1;
            end
        end
        if (errors == 0) $display("PASS");
        else             $display("FAIL: %0d errors", errors);
        $finish;
    end
endmodule
