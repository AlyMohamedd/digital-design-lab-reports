`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02/19/2024 01:06:02 PM
// Design Name: 
// Module Name: new_main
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


module new_main(input [7:0] A, input[7:0] B, input clk, output [3:0] Anode, output [6:0] LED_out);

wire [8:0] S;    

rca #(8) rc (.B(B), .A(A), .S(S));   
new_seg sev (.clk(clk), .num({4'd0,S}), .Anode(Anode), .LED_out(LED_out));

endmodule
