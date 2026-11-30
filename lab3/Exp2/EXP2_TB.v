`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02/20/2024 10:17:45 AM
// Design Name: 
// Module Name: EXP2_TB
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


module EXP2_TB();

localparam period=10;
localparam N=5;
reg [N-1:0] a;
reg [N-1:0] b;
reg sel;
wire [N-1:0] Y;
NMUX #(.N(N)) TB2(.a(a), .b(b), .sel(sel), .Y(Y));

initial begin
a=15;
b=23;
sel=0;
#(period*2);

if(Y==a) $display ("correct operation");
else $display ("incorrect operation");

#(period);

sel=1;
if (Y == b)$display ("correct operation");
else $display ("incorrect operation");

#(period*3);
$finish;

end

endmodule
