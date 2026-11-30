`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02/20/2024 10:54:41 AM
// Design Name: 
// Module Name: ImmGen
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


module ImmGen(output reg [31:0] gen_out, input [31:0] inst);

wire [6:0]op;
assign op = inst[6:0];

always @(*)
    begin

       if (op[6]==0) begin 
       if (op[5]==0) begin
       gen_out={inst[31:20],20'd0};
       end
       else begin
       gen_out={inst[31:25],13'd0 ,inst[11:7],7'd0};
       end 
       
       end
       else begin
       gen_out={inst[31],inst[30:25], 13'd0,inst[11:8],inst[7], 7'd0};
       end
    end
endmodule
