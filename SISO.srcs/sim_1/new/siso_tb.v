`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 23.06.2026 12:30:43
// Design Name: 
// Module Name: siso_tb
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


module siso_tb(

    );
    reg clk,rst,sin;
    wire sout;
    
    siso_4bit dut(clk,rst,sin,sout);
    
    initial
    begin
    {clk} = 0;
    end
    
    always #5 clk = ~clk;
    
    initial 
    begin
    $monitor("vlaue of clk is %b,rst is %b,sin is %b,q is %b,sout is %b",clk,rst,sin,dut.q,sout);
    rst = 1;
    sin = 0;
    
    #10;
    
    rst = 0;
    sin = 1; #10;
    sin = 0; #10;
    sin = 1; #10;
    sin = 1; #10;
    #30;
    $finish;
    
    end
    
endmodule
