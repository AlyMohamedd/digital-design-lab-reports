`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02/27/2024 11:18:58 AM
// Design Name: 
// Module Name: exp4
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


module exp4(input [1:0] ALUOp, output reg [3:0] out, input [2:0] inst_14_12, input inst_30);


always @(*)
    begin
       if (ALUOp==0) begin
       out=2;
       end
       else if (ALUOp==1) begin
        out=6;
       end
       else if (ALUOp==2) begin
       if (inst_14_12==0) begin
          if (inst_30==0) begin
            out=2;
       end
          else begin
            out=6;
          end
       end
        else if (inst_14_12==7) begin
        out=0;
       end
       else begin
       out=1;
       end
       end
    end
endmodule
