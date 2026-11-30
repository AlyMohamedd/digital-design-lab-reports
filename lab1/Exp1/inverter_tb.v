`timescale 1ns / 1ps

module inverter_tb();
parameter clk=10;
reg A;
wire B;

inverter test(.A(A), .B(B));

initial begin

A=1'b0;
#(clk);
if (B == -A)
    $display("correct");
else
    $display("incorrect");
    
A=1'b1;
#(clk);
if (B == -A)
    $display("correct");
else
    $display("incorrect");
    
A=1'b0;
#(clk);
if (B == -A)
    $display("correct");
else
    $display("incorrect");
$finish;
end

endmodule
