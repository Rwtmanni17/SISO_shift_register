`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 23.06.2026 11:19:17
// Design Name: 
// Module Name: siso_4bit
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


module siso_4bit(
input clk,rst,sin,output sout
    );
    
    reg [3:0] q;
    always@ (posedge clk)
    begin 
    if(rst)
    q <= 4'b0000;
    else
    q <= {q[2:0],sin};
    end
    
    assign sout = q[3];
    
    
endmodule
