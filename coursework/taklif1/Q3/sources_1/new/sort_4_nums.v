`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/08/2026 12:57:17 PM
// Design Name: 
// Module Name: sort_4_nums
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


module sort_4_nums(
    input [3:0] a,
    input [3:0] b,
    input [3:0] c,
    input [3:0] d,
    output [3:0]out1,
    output [3:0]out2,
    output [3:0]out3,
    output [3:0]out4

    );
    
    wire [3:0] max_ab,min_ab,max_cd,min_cd;
    wire [3:0] mid_h,mid_l;
    //step1: find max,min ab and max,min cd
    assign max_ab = (a>b)?a:b;
    assign min_ab =(a>b)?b:a;
    assign max_cd = (c>d)?c:d;
    assign min_cd =(c>d)?d:c;
    //step 2 : find the max and min totla
    assign out1 = (max_ab>max_cd)? max_ab:max_cd;
    assign out4 = (min_ab<min_cd)? min_ab:min_cd;
    //sstep3 find midel high and midel low
    assign mid_h = (max_ab>max_cd)? max_cd:max_ab;
    assign mid_l =(min_ab>min_cd)? min_ab:min_cd;
    //stpe 4: sort midle high and midle low
    assign out2= (mid_h>mid_l)?mid_h:mid_l;
    assign out3= (mid_h>mid_l)?mid_l:mid_h;
    
endmodule
