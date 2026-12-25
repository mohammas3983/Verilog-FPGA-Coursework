`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/04/2026 07:31:59 PM
// Design Name: 
// Module Name: muc2x1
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


module mux2x1(
    input a,
    input b,
    input s,
    output out
    );
    //logic function out = s'a+sb
    wire ns,na,nb,nsa,sb,nout;
    
    nor nor1 (ns,s,s);   //s'
    nor nor2 (na , a ,a); //a'
    nor nor3 (nb, b,b); //b'
    nor nor4 (nsa,s,na);    //s'a
    nor nor5 (sb,ns,nb);    //sb
    nor nor6(nout , sb,nsa); //
    nor nor7(out,nout,nout);
    
    
endmodule
