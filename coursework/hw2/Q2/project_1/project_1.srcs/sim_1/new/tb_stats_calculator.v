`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/05/2026 11:46:01 AM
// Design Name: 
// Module Name: tb_stats_calculator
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


module tb_stats_calculator(

    );
    
    reg clk;
    reg [7:0] data_in;

    wire [7:0] average;
    wire [13:0] variance;
    stats_calculator uut(
    .clk(clk),
    .data_in(data_in),
    .average(average),
    .variance(variance)
    );
    
    initial begin
        clk=0;
        forever #5 clk=~clk;
    
    end
    
    initial begin

    $display("                   Time  data  avg  var\n");

    data_in=0;
                
    #10 data_in=10;
    #10 data_in=20;
    #10 data_in=30;
    #10 data_in=40;
    #10 data_in=50;
    #10 data_in=60;
    #10 data_in=70;
    #10 data_in=80;
    #10 data_in=90;
    #10 data_in=100;
    #10 data_in=100;
    #10 data_in=100;
    #20
     $finish;
    end
    
    always @(posedge clk)
    begin
        #1
        $display("%d   %d   %d   %d",$time,data_in,average,variance);
    end           
endmodule
