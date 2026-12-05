`timescale 1ns/1ps
module tb;
    reg clk = 0, rst_n = 0;
    wire [3:0] cnt;

    counter dut (.clk(clk), .rst_n(rst_n), .cnt(cnt));

    always #5 clk = ~clk;

    initial begin
        $dumpfile("wave.vcd");
        $dumpvars(0, tb);
        #20 rst_n = 1;
        #200 $finish;
    end
endmodule
