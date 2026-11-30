`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02/27/2024 11:06:31 AM
// Design Name: 
// Module Name: exp_TB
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


module exp_TB();

reg  [4:0] inst;
wire Branch, MemRead, MemtoReg, MemWrite, ALUSrc, RegWrite;
wire [1:0] ALUOp;
exp3 exp_tb3 (.inst(inst), .Branch(Branch), .MemRead(MemRead), .MemtoReg(MemtoReg), .ALUOp(ALUOp), .MemWrite(MemWrite), .ALUSrc(ALUSrc), .RegWrite(RegWrite));

initial begin
inst=12;
#(100);

if(ALUOp==2) $display ("correct operation");
else $display ("incorrect operation");

#(100);

inst=0;
#(100);

if(MemRead==1) $display ("correct operation");
else $display ("incorrect operation");


inst=8;
#(100);

if(ALUSrc==1) $display ("correct operation");
else $display ("incorrect operation");


inst=24;
#(100);

if(Branch==1) $display ("correct operation");
else $display ("incorrect operation");

$finish;

end
   

endmodule
