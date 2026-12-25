`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/04/2026 07:10:56 PM
// Design Name: 
// Module Name: fulladder4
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


module fulladder4(
    input [3:0]a,
    input [3:0]b,
    input c_in,
    output [3:0]sum,
    output c_out

    );
     wire c1,c2,c3;
     
     fulladderOneBit FA0 ( a[0] , b[0] , c_in , sum[0] , c1);
     fulladderOneBit FA1 ( a[1] , b[1] , c1 , sum[1] , c2);
     fulladderOneBit FA2 ( a[2] , b[2] , c2 , sum[2] , c3);
     fulladderOneBit FA3 ( a[3] , b[3] , c3 , sum[3] , c_out);
     
endmodule
