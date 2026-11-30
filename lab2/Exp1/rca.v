`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02/13/2024 10:19:53 AM
// Design Name: 
// Module Name: rca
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


module rca #(parameter N = 8) ( input[N-1:0] B, input[N-1:0] A,
    output[N:0] S);
   
    wire[N:0] C;
    
assign C[0] = 0;
assign S[N] = C[N];

genvar i;
generate
for (i=0; i<N; i=i+1) begin: mygenloop
    badder FA (.a(A[i]), .b(B[i]), .ci(C[i]), .co(C[i+1]), .s(S[i]));
end
endgenerate
endmodule

