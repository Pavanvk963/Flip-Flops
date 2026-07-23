`timescale 1ns/1ps

module sr_ff_tb;

reg S, R, clk;
wire Q;

sr_ff uut(.S(S), .R(R), .clk(clk), .Q(Q));

always #5 clk = ~clk;

initial begin
    clk = 0;
    S = 0; R = 0;
    #10 S = 1; R = 0;
    #10 S = 0; R = 1;
    #10 S = 1; R = 1;
    #10 S = 0; R = 0;
    #20 $stop;
end

endmodule