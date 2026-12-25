`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/08/2026 11:04:35 AM
// Design Name: 
// Module Name: tb_comp_2bit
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


module tb_comp_2bi();

    reg [1:0] A;
    reg [1:0] B;
    
    wire A_gt_B;  //A>B
    wire A_eq_B;  //A==B
    wire A_lt_B;
    comp_2bit uut (
        .A(A), 
        .B(B), 
        .A_gt_B(A_gt_B), 
        .A_eq_B(A_eq_B), 
        .A_lt_B(A_lt_B)
    );
    initial begin
    
        $display("A  | B  || A>B | A==B | A<B");
        $display("---------------------------");
        $display("%b | %b ||  %b  |   %b  |  %b", A, B, A_gt_B, A_eq_B, A_lt_B);
        
        A=0;B=0;#10;        
        $display("%b | %b ||  %b  |   %b  |  %b", A, B, A_gt_B, A_eq_B, A_lt_B);
        #10;

            A=0;B=1;#10;        
        $display("%b | %b ||  %b  |   %b  |  %b", A, B, A_gt_B, A_eq_B, A_lt_B);
        #10;
                A=0;B=2;#10;        
        $display("%b | %b ||  %b  |   %b  |  %b", A, B, A_gt_B, A_eq_B, A_lt_B);
        #10;
                A=0;B=3;#10;        
        $display("%b | %b ||  %b  |   %b  |  %b", A, B, A_gt_B, A_eq_B, A_lt_B);
        #10;
                A=1;B=0;#10;        
        $display("%b | %b ||  %b  |   %b  |  %b", A, B, A_gt_B, A_eq_B, A_lt_B);
        #10;
                A=2;B=0;#10;        
        $display("%b | %b ||  %b  |   %b  |  %b", A, B, A_gt_B, A_eq_B, A_lt_B);
        #10;
                A=3;B=0;#10;        
        $display("%b | %b ||  %b  |   %b  |  %b", A, B, A_gt_B, A_eq_B, A_lt_B);
        #10;
                A=1;B=1;#10;        
        $display("%b | %b ||  %b  |   %b  |  %b", A, B, A_gt_B, A_eq_B, A_lt_B);
        #10;
                A=1;B=2;#10;        
        $display("%b | %b ||  %b  |   %b  |  %b", A, B, A_gt_B, A_eq_B, A_lt_B);
        #10;
                A=1;B=3;#10;        
        $display("%b | %b ||  %b  |   %b  |  %b", A, B, A_gt_B, A_eq_B, A_lt_B);
        #10;
                A=2;B=1;#10;        
        $display("%b | %b ||  %b  |   %b  |  %b", A, B, A_gt_B, A_eq_B, A_lt_B);
        #10;
                A=2;B=2;#10;        
        $display("%b | %b ||  %b  |   %b  |  %b", A, B, A_gt_B, A_eq_B, A_lt_B);
        #10;
                A=2;B=3;#10;        
        $display("%b | %b ||  %b  |   %b  |  %b", A, B, A_gt_B, A_eq_B, A_lt_B);
        #10;
                A=3;B=1;#10;        
        $display("%b | %b ||  %b  |   %b  |  %b", A, B, A_gt_B, A_eq_B, A_lt_B);
        #10;
                A=3;B=2;#10;        
        $display("%b | %b ||  %b  |   %b  |  %b", A, B, A_gt_B, A_eq_B, A_lt_B);
        #10;
                A=3;B=3;#10;        
        $display("%b | %b ||  %b  |   %b  |  %b", A, B, A_gt_B, A_eq_B, A_lt_B);
        #10;
        $display("Simulation Finished.");
    
    end


endmodule
