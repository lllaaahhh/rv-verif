module vec;
    reg [7:0] x;
    initial begin
        x = 8'b1010_0110;
        $display("x[0]       = %b", x[0]);
        $display("x[7]       = %b", x[7]);
        $display("x[3:0]     = %b", x[3:0]);
        $display("x[7:4]     = %b", x[7:4]);
        $display("{lo,hi}    = %b", {x[3:0], x[7:4]});
    end
endmodule
