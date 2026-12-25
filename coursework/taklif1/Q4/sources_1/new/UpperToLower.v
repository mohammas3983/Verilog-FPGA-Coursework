`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/09/2026 04:58:23 PM
// Design Name: 
// Module Name: UpperToLower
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


module UpperToLower(
    input [7:0]char_in,
    output reg[7:0] char_out

    );
    
    always @(*)
    begin
    
    char_out =char_in+ 8'd32;
    
    end
endmodule
