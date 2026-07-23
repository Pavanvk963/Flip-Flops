`timescale 1ns/1ps

module d_ff_tb;

reg D, clk;
wire Q;

d_ff uut(.D(D), .clk(clk), .Q(Q));

always #5 clk = ~clk;

initial begin
    clk = 0;
    D = 0;
    #10 D = 1;
    #10 D = 0;
    #10 D = 1;
    #20 $stop;
end

endmodule