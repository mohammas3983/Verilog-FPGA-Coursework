`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/09/2026 05:52:31 PM
// Design Name: 
// Module Name: tb_ClockDivider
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


module tb_ClockDivider(

    );
    reg clk_24M;
    reg rst;
    
    wire clk_12M;
    wire clk_2_4M;
    wire clk_9_6K;
    
    ClockDivider uut (
        .clk_24M(clk_24M),
        .rst(rst),
        .clk_12M(clk_12M),
        .clk_2_4M(clk_2_4M),
        .clk_9_6K(clk_9_6K)
    );
    
    always #20.833 clk_24M = ~clk_24M;
    
    initial begin
        clk_24M = 1'b0;
        rst = 1'b1;
        #100;
        rst = 1'b0;
        
        
        $display("Simulation Started...");
        
        #150000; 
        $display("Simulation Finished at Time = %0t ns", $time);
        $finish;        
     end
    
endmodule
