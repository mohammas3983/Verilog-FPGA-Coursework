`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/04/2026 09:02:06 PM
// Design Name: 
// Module Name: alu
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


module alu(
    input [3:0]A,
    input [3:0]B,
    input s1,
    input s0,
    output [3:0]OUT

    );
    wire [3:0]r0;
    wire [3:0]r1;
    wire [3:0]r2;
    wire [3:0]r3;
    wire [3:0]NB;
    wire carry0,carry1,carry2,carry3;
    //--------------------------
    //s1 =0 , s0 =0     => function A+B
    fulladder4 f1(A,B,1'b0,r0,carry0);    //A+B
    //_____________________________
    //s1 =0 , s0 =1     => function A-B
    // B Compliment
    nor nor1 (NB[0] , B[0] , B[0] );
    nor nor2 (NB[1] , B[1] , B[1] );
    nor nor3 (NB[2] , B[2] , B[2] );
    nor nor4 (NB[3] , B[3] , B[3] );
     
     //SUB
     fulladder4 sb(A,NB,1'b1,r1,carry1);  //   A-B = A + B' +1
     //------------------------
    //s1 =1 , s0 =0     => function A+1
     fulladder4 f2(A,4'b0001,1'b0,r2,carry2);  //  A+1
     
     //___________________________
     //s1 =0 , s0 =0     => function A-1
    parameter OneCompiliment = 4'b1111;
    fulladder4 sub1 (A,OneCompiliment,1'b0,r3,carry3);   //A-1
    //
    //-------------------------
    //MUX
    mux4x1_4b mux1(r0,r1,r2,r3,s1,s0,OUT);
    
endmodule
