`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02/27/2024 09:15:08 AM
// Design Name: 
// Module Name: RCA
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


module RCA #(parameter N = 8) ( input[N-1:0] B, input[N-1:0] A, input cin,
    output[N:0] S);
   
    wire[N:0] C;
    
assign C[0] = cin;
assign S[N] = C[N];

genvar i;
generate
for (i=0; i<N; i=i+1) begin: mygenloop
    bin_adder FA (.a(A[i]), .b(B[i]), .ci(C[i]), .co(C[i+1]), .s(S[i]));
end
endgenerate
endmodule
