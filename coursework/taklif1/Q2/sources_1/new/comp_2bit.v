`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/08/2026 10:52:22 AM
// Design Name: 
// Module Name: comp_2bit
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


module comp_2bit(
    input [1:0] A,
    input [1:0] B,
    output A_gt_B,  //A>B
    output A_eq_B,  //A==B
    output A_lt_B   //A<B

    );
    
    assign A_gt_B = (A>B);
    assign A_eq_B = (A==B);
    assign A_lt_B = (A<B);
endmodule
