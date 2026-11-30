`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02/20/2024 10:44:28 AM
// Design Name: 
// Module Name: EXP3_TB
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module EXP3_TB();


localparam period=10;
localparam N=5;
reg [N-1:0] x;
wire [N-1:0] y;
shift_left #(.N(N)) TB2(.x(x), .y(y));

initial begin
x=5;
#(period*2);

if(y==10) $display ("correct operation");
else $display ("incorrect operation");

#(period);

x=9;
if (y == 18)$display ("correct operation");
else $display ("incorrect operation");

#(period*3);
$finish;

end

endmodule
