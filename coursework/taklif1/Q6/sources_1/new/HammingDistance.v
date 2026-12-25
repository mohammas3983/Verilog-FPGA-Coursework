`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/10/2026 12:43:12 PM
// Design Name: 
// Module Name: HammingDistance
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


module HammingDistance(
    input clk,
    input rst_n,
    input start,
    input [15:0]Data1,
    input [15:0]Data2,
    output reg[4:0] Out,
    output reg Done
    
    );
    
    reg [15:0] xor_val; //register for save resual in each step
    reg [4:0]  bit_count;   //counter for checking each 16 bit
    
    always @(posedge clk or negedge rst_n) 
    begin
    if(!rst_n)      //checking rst active low input
        begin
            Out<= 5'b0;
            Done<= 1'b0;
            xor_val<= 16'b0;
            bit_count<= 5'b0; 
        
        end
    else 
        begin   
        if (start ==1'b1)
            begin
            xor_val <=Data1^Data2;      //clculate diffrent bits
            bit_count<=5'd16;           //rest bitcount value
            Out<=5'b0;  //reset output reg
            Done<=1'b0; //reset Done
            
            end
         else if(bit_count >5'b0)   // if start==0 but bitcount isnot 0 we contineo counting
            begin
                Out<=Out + xor_val[0];  // adding bit 1right and out
                xor_val<= xor_val>>1;   //shifting data to right 
                bit_count <=bit_count-1'b1;    //decreset one 
                
                if(bit_count == 5'd1)   // if the finaly bit done shold be 1
                begin
                    Done<= 1'b1;
                end
            end
        else
        begin
            Done <=1'b0;
        end
        end
    end
    
    
endmodule
