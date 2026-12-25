`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/02/2026 01:36:49 PM
// Design Name: 
// Module Name: multi_sequence_detector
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


module multi_sequence_detector(
    input clk,
    input rst,
    input din,
    output reg out_11,
    output reg out_111,
    output reg out_10101

    );
    
    
    reg[3:0] present_state;
    reg[3:0] next_state;
     
    localparam S_RESET=4'b0000,
               S_1=4'b0001,
               S_11=4'b0010,
               S_111=4'b0011,
               S_MANY=4'b0100,
               S_10=4'b0101,
               S_101=4'b0110,
               S_1010=4'b0111,
               S_10101_OUT3=4'b1000,
               S_110_OUT2=4'b1001,
               S_1110_OUT3NES=4'b1010;
    
   always @(posedge clk)    //sequntioal part
   begin
    if(rst==1'b1)
    begin
        present_state<=S_RESET;
        
    end
    else
    begin
        present_state<=next_state;
    end
   
   end
    
   always @(*)  //combentioal parrt
   begin
        next_state=present_state;   //latch protection
        
        case(present_state)
        S_RESET:begin
        if(din==1'b1)next_state=S_1;
        else next_state=S_RESET;
        end
        
        S_1:begin
        if(din==1'b1)next_state=S_11;
        else next_state=S_10;
        end
        
        S_11:begin
        if(din==1'b1)next_state=S_111;
        else next_state=S_110_OUT2;
        end  
        
        S_111:begin
        if(din==1'b1)next_state=S_MANY;
        else next_state=S_1110_OUT3NES;
        end        
        
        S_MANY:begin
        if(din==1'b1)next_state=S_MANY;
        else next_state=S_10;
        end            
        
        S_10:begin
        if(din==1'b1)next_state=S_101;
        else next_state=S_RESET;
        end         
        
        S_101:begin
        if(din==1'b1)next_state=S_11;
        else next_state=S_1010;
        end   
        
        
        S_1010:begin
        if(din==1'b1)next_state=S_10101_OUT3;
        else next_state=S_RESET;
        end  
        
        S_10101_OUT3:begin
        if(din==1'b1)next_state=S_11;
        else next_state=S_1010;
        end          

        S_110_OUT2:begin
        if(din==1'b1)next_state=S_101;
        else next_state=S_RESET;
        end    
      
        S_1110_OUT3NES:begin
        if(din==1'b1)next_state=S_101;
        else next_state=S_RESET;
        end       
      
      default:begin
        next_state=S_RESET;
      end
          
        endcase
   end
    
   always @(*)
   begin
    out_11=1'b0;
    out_111=1'b0;
    out_10101=1'b0;
    
    case(present_state)
         S_110_OUT2:begin
           out_11=1'b1;
        end
        S_10101_OUT3:begin
             out_10101=1'b1;
        end
        S_1110_OUT3NES:begin
            out_111=1'b1;
        end
        
        default:begin
            out_11=1'b0;
            out_111=1'b0;
            out_10101=1'b0;
        end
   
       endcase
       end
    
    
endmodule
