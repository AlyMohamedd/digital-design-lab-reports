`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02/20/2024 09:07:07 AM
// Design Name: 
// Module Name: Register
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


module Register #( parameter N=8) (input clk, 
input rst, 
output [N-1:0]Q, 
input[N-1:0] input1, 
input load);

wire [N-1:0] out;

genvar i;
generate
for (i=0; i<N; i=i+1) begin: mygenloop
     mux mu (.a(input1[i]), .b(Q[i]), .sel(load), .Y(out[i]));
    FF Flip (.clk(clk), .rst(rst), .D(out[i]), .Q(Q[i]));
   
end
endgenerate

endmodule
