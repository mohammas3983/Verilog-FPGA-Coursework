`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/04/2026 06:38:20 PM
// Design Name: 
// Module Name: fulladder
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


module fulladderOneBit(
    input a,
    input b,
    input c_in,
    output sum,
    output c_out
    ); 
    
    wire s1,c1,c2,c1pc2p;
    
    halfadder half1(a,b,s1,c1);
    halfadder half2(s1,c_in,sum,c2);
    
    nor nor1(c1pc2p,c1,c2);
    nor nor2(c_out,c1pc2p,c1pc2p);
    
    
endmodule
