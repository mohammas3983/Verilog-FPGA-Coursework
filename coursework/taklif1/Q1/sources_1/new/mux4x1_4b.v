`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/04/2026 07:51:39 PM
// Design Name: 
// Module Name: mux4x1_4b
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


module mux4x1_4b(
    input [3:0]I0,
    input [3:0]I1,
    input [3:0]I2,
    input [3:0]I3,
    input s1,
    input s0,
    output [3:0] OUT
    );
    mux4x1 m0 ( I0[0] , I1[0] , I2[0] , I3[0] ,s1 , s0 , OUT[0]);
    mux4x1 m1 ( I0[1] , I1[1] , I2[1] , I3[1] ,s1 , s0 , OUT[1]);
    mux4x1 m2 ( I0[2] , I1[2] , I2[2] , I3[2] ,s1 , s0 , OUT[2]);
    mux4x1 m3 ( I0[3] , I1[3] , I2[3] , I3[3] ,s1 , s0 , OUT[3]);
endmodule
