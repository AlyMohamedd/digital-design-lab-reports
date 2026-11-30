`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02/27/2024 11:19:19 AM
// Design Name: 
// Module Name: exp4TB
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


module exp4TB();

reg [1:0] ALUOp;
reg [2:0] inst_14_12;
reg inst_30;
wire [3:0] out;
exp4 test(.ALUOp(ALUOp), .out(out), .inst_14_12(inst_14_12), .inst_30(inst_30));

initial begin
ALUOp=0;
inst_14_12=0;
inst_30=0;
#(100);

if(out==2) $display ("correct operation");
else $display ("incorrect operation");

#(100);

ALUOp=2;
inst_14_12=0;
inst_30=0;
#(100);

if(out==2) $display ("correct operation");
else $display ("incorrect operation");


ALUOp=1;
inst_14_12=0;
inst_30=0;
#(100);

if(out==6) $display ("correct operation");
else $display ("incorrect operation");


ALUOp= 2;
inst_14_12=0;
inst_30=1;
#(100);

if(out==6) $display ("correct operation");
else $display ("incorrect operation");

ALUOp=2;
inst_14_12=7;
inst_30=1;
#(100);

if(out==0) $display ("correct operation");
else $display ("incorrect operation");


ALUOp=2;
inst_14_12=6;
inst_30=0;
#(100);

if(out==1) $display ("correct operation");
else $display ("incorrect operation");

$finish;

end
endmodule
