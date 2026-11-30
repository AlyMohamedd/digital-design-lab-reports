`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02/13/2024 10:13:03 AM
// Design Name: 
// Module Name: BCD_2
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


module BCD_2(
input [12:0] numf,
output reg [3:0] Hundreds,
output reg [3:0] Tens,
output reg [3:0] Ones 
    );
    
    integer i;
always @(numf)
    begin
//initialization
        Hundreds = 4'd0;
        Tens = 4'd0;
        Ones = 4'd0;
     for (i = 12; i >= 0 ; i = i-1 )
      begin
        if(Hundreds >= 5 )
            Hundreds = Hundreds + 3;
        if (Tens >= 5 )
            Tens = Tens + 3;
        if (Ones >= 5)
            Ones = Ones +3;
//shift left one
        Hundreds = Hundreds << 1;
        Hundreds [0] = Tens [3];
        Tens = Tens << 1;
        Tens [0] = Ones[3];
        Ones = Ones << 1;
        Ones[0] = numf[i];
    end
end
endmodule
