`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02/20/2024 10:55:07 AM
// Design Name: 
// Module Name: EXP4_TB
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


module EXP4_TB();
wire [31:0] gen_out;
reg [31:0] inst;

ImmGen exp4 (.gen_out(gen_out), .inst(inst));

initial begin
//testing load word
inst = 32'b00000000000000000000000000000000;
#100
if(gen_out==0) $display ("correct operation");
else $display ("incorrect operation");
//testing store word
inst = 32'b00000000000000000000000000100000;
#100
if(gen_out==0) $display ("correct operation");
else $display ("incorrect operation");
//testing beq
inst = 32'b00000000000000000000000001000000;
#100
if(gen_out==0) $display ("correct operation");
else $display ("incorrect operation");
end
endmodule
