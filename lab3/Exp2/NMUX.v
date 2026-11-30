`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02/20/2024 10:23:46 AM
// Design Name: 
// Module Name: NMUX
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


module NMUX #( parameter N=8) (input sel, input [N-1:0]a, input [N-1:0]b, output [N-1:0]Y);

genvar i;
generate
for (i=0; i<N; i=i+1) begin: mygenloop
     mux Nmux (.a(a[i]), .b(b[i]), .sel(sel), .Y(Y[i]));
   
end
endgenerate

endmodule
