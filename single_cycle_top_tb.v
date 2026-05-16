
module single_cycle_top_tb();

reg clk = 1'b1, rst;

Single_Cycle_Top Single_Cycle_Top(
    .clk(clk),
    .rst(rst)
);

initial begin
    $dumpfile("single_cycle.vcd");
    $dumpvars(0, Single_Cycle_Top);
end

always begin
    clk = ~clk;
    #50;
end

initial begin
    rst = 1'b0;
    #100;
    rst = 1'b1;
    #300;
    $finish;
end

endmodule