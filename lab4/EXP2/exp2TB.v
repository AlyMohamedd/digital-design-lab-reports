`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02/27/2024 11:31:24 AM
// Design Name: 
// Module Name: exp2TB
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


module exp2TB();

localparam N=32;

reg  [4:0] read_1;
reg  [4:0] read_2;
reg clk;
reg reset;
reg  [4:0] write_S;
wire [N-1:0] read_reg1;
wire [N-1:0] read_reg2;
reg  [N-1:0] write_1;


exp2 #(.N(N)) exp_2 (.read_1(read_1), .read_2(read_2), .clk(clk), .reset(reset), .write_S(write_S), .read_reg1(read_reg1), .read_reg2(read_reg2)
, .write_1(write_1));

initial begin
reset=1;
clk=1;
#(100);

reset=0;
write_S=1;
write_1=24;
clk=0;
#(100);

reset=0;

if(read_reg1==0) $display ("correct operation");
else $display ("incorrect operation");

read_1=1;
#(100);

if(read_reg1==24) $display ("correct operation");
else $display ("incorrect operation");

$finish;

end
   



endmodule
