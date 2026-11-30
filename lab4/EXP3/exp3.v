`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02/27/2024 11:06:01 AM
// Design Name: 
// Module Name: exp3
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

module exp3(input [4:0] inst, output reg Branch, MemRead, MemtoReg, MemWrite, ALUSrc, RegWrite, output reg [1:0] ALUOp);

wire [4:0]ins;
assign ins = inst[4:0];

always @(*)
    begin
       if (ins==12) begin
           Branch=0;
           MemRead=0;
           MemtoReg=0;
           ALUOp=2;
           MemWrite=0;
           ALUSrc=0;
           RegWrite=1;
       end
       else if (ins==0) begin
           Branch=0;
           MemRead=1;
           MemtoReg=1;
           ALUOp=0;
           MemWrite=0;
           ALUSrc=1;
           RegWrite=1;
       end
       else if (ins==8) begin
           Branch=0;
           MemRead=0;
           MemtoReg=0;
           ALUOp=0;
           MemWrite=1;
           ALUSrc=1;
           RegWrite=0;
       end
      else if (ins==24) begin
           Branch=1;
           MemRead=0;
           MemtoReg=0;
           ALUOp=1;
           MemWrite=0;
           ALUSrc=0;
           RegWrite=0;
       end
    end
endmodule
  
