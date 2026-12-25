`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/09/2026 05:27:17 PM
// Design Name: 
// Module Name: ClockDivider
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


module ClockDivider(
    input clk_24M,
    input rst,
    output reg clk_12M,
    output reg clk_2_4M,
    output reg clk_9_6K

    );
    
    
  reg [2:0] cnt_2_4M;   //for 4 we need 3 bit
  reg [10:0] cnt_9_6K;  //for counting 11 we need 11 bit
  
  always @(posedge clk_24M or posedge rst) 
  begin
  
  if(rst)
    begin
        clk_12M  <= 1'b0;
            
        clk_2_4M<= 1'b0;
        cnt_2_4M<=3'd0;
            
        clk_9_6K <=1'b0;
        cnt_9_6K<=11'd0;
    end else 
    begin
       
       clk_12M<=~clk_12M; //devide 2 for create 12MHz clk
       
       if (cnt_2_4M==3'd4) 
       begin
          clk_2_4M<=~clk_2_4M;    //devide 10 for create clk 2.4MHz
          cnt_2_4M<=3'd0;
       end
        else
         begin
          cnt_2_4M<=cnt_2_4M+1'b1;
        end 
       

       if (cnt_9_6K == 11'd1249) begin
          clk_9_6K<=~clk_9_6K;
          cnt_9_6K<=11'd0;    //devide  2500 for creating clk 9.6KHz
       end else begin
          cnt_9_6K<=cnt_9_6K+1'b1;
       end
    end
    
   end
endmodule
