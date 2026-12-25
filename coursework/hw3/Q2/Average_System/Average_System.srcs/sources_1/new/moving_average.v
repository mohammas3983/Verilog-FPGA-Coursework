`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/03/2026 12:26:43 PM
// Design Name: 
// Module Name: moving_average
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


module moving_average(
    input clk,
    input rst,
    input valid_in,
    input [7:0] data_in,
    output reg[7:0] avg_out

    );
    
    reg [7:0] buffer [0:7];
    integer i;
    
    always @(posedge clk or posedge rst)
    begin
        if(rst)
        begin
            for(i=0;i<8;i=i+1)
                buffer[i]<=8'd0;
            avg_out<=8'd0;
        end
        else if(valid_in)
        begin
            buffer[0]<=data_in;
            for(i=1;i<8;i=i+1)
            begin
                buffer[i]<=buffer[i-1];
            end
            
            avg_out <= (11'd0 + data_in + buffer[0] + buffer[1] + buffer[2] + 
            buffer[3] + buffer[4] + buffer[5] + buffer[6]) >> 3;
        end
    
    end
    
endmodule
