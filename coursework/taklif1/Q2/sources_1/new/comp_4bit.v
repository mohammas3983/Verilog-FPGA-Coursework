`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/08/2026 11:24:10 AM
// Design Name: 
// Module Name: comp_4bit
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


module comp_4bit(
    input [3:0] X,
    input [3:0] Y,
    output X_gt_Y,  //X>Y
    output X_eq_Y,  // X== Y
    output X_lt_Y   // X<Y
    );
    
    wire gt_LSB,lt_LSB,eq_LSB;      //
    wire gt_MSB,lt_MSB,eq_MSB;
    
    comp_2bit c1 (X[3:2],Y[3:2],gt_MSB,eq_MSB,lt_MSB);
    comp_2bit c2 (X[1:0],Y[1:0],gt_LSB,eq_LSB,lt_LSB);
    
    assign X_gt_Y=gt_MSB|(eq_MSB & gt_LSB);
    assign X_eq_Y=eq_MSB&eq_LSB;
    assign X_lt_Y=lt_MSB|(eq_MSB & lt_LSB);
    
endmodule
