`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/04/2026 07:45:12 PM
// Design Name: 
// Module Name: mux4x1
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


module mux4x1(
	input I0,
	input I1,
	input I2,
	input I3,
	input s1,
	input s0,
	output out
	 );
	 wire w1,w2;
	mux2x1 u0 (I0,I1,s0,w1);
	mux2x1 u1 (I2,I3,s0,w2);
	mux2x1 u2 (w1,w2,s1,out);
	

endmodule
