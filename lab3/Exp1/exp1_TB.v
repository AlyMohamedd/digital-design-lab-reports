`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02/20/2024 09:32:44 AM
// Design Name: 
// Module Name: exp1_TB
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


module exp1_TB();

localparam period=10;
localparam N=32;
wire [N-1:0] Q;
reg clk;
reg rst;
reg [N-1:0] input1;
reg load;
Register #(.N(N)) inst(.input1(input1), .clk(clk), .rst(rst), .load(load), .Q(Q));

initial begin 
clk = 0;
forever #(period/2) clk= ~clk;
end

initial begin

rst=1'b1;
#(period*2);
 rst=1'b0;
 load= 1'b1;
input1=20;
#(period);
if(Q==input1) $display ("correct operation");
else $display ("incorrect operation");

load= 1'b0;
input1=30;
#(period);
if (Q == 20)$display ("correct operation");
else $display ("incorrect operation");

#(period*3);
if (Q == 30)$display ("correct operation");
else $display ("incorrect operation");
$finish;

end

endmodule
