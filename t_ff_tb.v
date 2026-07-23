`timescale 1ns/1ps

module t_ff_tb;

reg T;
reg clk;
wire Q;

// Instantiate the T Flip-Flop
t_ff uut (
    .T(T),
    .clk(clk),
    .Q(Q)
);

// Clock generation (10 ns period)
always #5 clk = ~clk;

initial
begin
    clk = 0;
    T = 0;

    #10 T = 1;   // Toggle
    #20 T = 0;   // Hold
    #20 T = 1;   // Toggle
    #20 T = 1;   // Continue toggling
    #20 T = 0;   // Hold

    #20;
    $stop;
end

endmodule