`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02/27/2024 10:39:15 AM
// Design Name: 
// Module Name: TB1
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


module TB1();

localparam N=32;
reg [N-1:0] A;
reg [N-1:0] B;
wire [N-1:0] out;
wire zeroflag;
reg [3:0] sel;

top #(.N(N)) topp (.sel(sel), .a(A), .b(B),.Y(out), .zeroflag(zeroflag));

initial begin
sel=2;
A=10;
B=16;
#(100);

if(out==26) $display ("correct operation");
else $display ("incorrect operation");

#(100);
sel=6;
A=32;
B=32;
#(100);

if(out==0) $display ("correct operation");
else $display ("incorrect operation");


#(100);
sel=0;
A=8;
B=12;
#(100);

if(out==8) $display ("correct operation");
else $display ("incorrect operation");

#(100);
sel=1;
A=8;
B=12;
#(100);

if(out==12) $display ("correct operation");
else $display ("incorrect operation");

#(100);
sel=0;
A=0;
B=0;
#(100);

if(zeroflag==12) $display ("correct operation");
else $display ("incorrect operation");

$finish;

end
endmodule
