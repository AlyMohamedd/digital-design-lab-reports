`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02/13/2024 10:19:44 AM
// Design Name: 
// Module Name: badder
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


module bin_adder (input a, input b,input ci,output co,output s);
assign s = a ^ b ^ ci ;
assign co = (a & b)|(a & ci)|(b & ci) ; 
endmodule
