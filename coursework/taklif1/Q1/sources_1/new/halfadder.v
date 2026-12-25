`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/04/2026 05:56:07 PM
// Design Name: 
// Module Name: halfadder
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


module halfadder(
    input a,
    input b,
    output sum,
    output c_out
    );
    
    wire ap,bp,ab,apbp;
    //sum = a ^ b
    nor nor1(ap,a,a);
    nor nor2(bp,b,b);
    nor nor3(ab,ap,bp);
    nor nor4(apbp,a,b);
    nor nor5(sum,ab,apbp); 
    
    nor nor6(c_out,ap,bp);  
        
    
    
endmodule
