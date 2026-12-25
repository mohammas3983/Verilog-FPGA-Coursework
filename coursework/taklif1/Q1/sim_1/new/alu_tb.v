`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/05/2026 12:43:18 PM
// Design Name: 
// Module Name: alu_tb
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


module alu_tb(

       );
    reg [3:0] A;
    reg [3:0] B;
    reg s1;
    reg s0;
    
    wire [3:0] OUT;
    alu tb_alu(
        .A(A),
        .B(B),
        .s1(s1),
        .s0(s0),
        .OUT(OUT)
    );
    initial begin
     $display("Time(ns) | s1 s0 |  A  |  B  | OUT | Operation \n");
     $display("__________________________________________________");
     $display("%4t     |  %b  %b | %3d | %3d | %3d |  ", $time, s1, s0, A, B, OUT);
     
     // Checking A+B
     s1=0;
     s0=0;
     A = 4'd5;  
     B = 4'd3;
     #10;
     $display("%4t     |  %b  %b | %3d | %3d | %3d |A+B", $time, s1, s0, A, B, OUT);
     
     A = 4'd10; 
     B = 4'd4;
    #10;
     $display("%4t     |  %b  %b | %3d | %3d | %3d |A+B", $time, s1, s0, A, B, OUT);

     
     //Checking A-B
     s1=0;
     s0=1;
     A = 4'd9;  
     B = 4'd4;
     #100;     
     $display("%4t     |  %b  %b | %3d | %3d | %3d |A-B", $time, s1, s0, A, B, OUT);

     A = 4'd12; 
     B = 4'd7;
          #100;
     $display("%4t     |  %b  %b | %3d | %3d | %3d |A-B", $time, s1, s0, A, B, OUT);

     
     //Checking A+1
     s1 = 1;
     s0 = 0;
     A = 4'd7;  
     B = 4'd0;     
     #100;
     $display("%4t     |  %b  %b | %3d | %3d | %3d |A+1", $time, s1, s0, A, B, OUT);

     A = 4'd15; 
     B = 4'd0;    
     #100;
     $display("%4t     |  %b  %b | %3d | %3d | %3d |A+1", $time, s1, s0, A, B, OUT);
 
     
     //Checking A-1
     s1=1;
     s0=1;
     A = 4'd6;  B = 4'd0; 
          #100;
     $display("%4t     |  %b  %b | %3d | %3d | %3d |A-1", $time, s1, s0, A, B, OUT);   

     A = 4'd0;  B = 4'd0; 
     #100;
     $display("%4t     |  %b  %b | %3d | %3d | %3d |A-1", $time, s1, s0, A, B, OUT);
  
     $display("-------------------------------------------------");
     $display("Simulation Finished Successfully.");
     $finish;
    end
    
endmodule
