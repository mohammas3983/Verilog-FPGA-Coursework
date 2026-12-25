`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/03/2026 03:03:38 PM
// Design Name: 
// Module Name: vending_machine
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


module vending_machine(
    input clk,
    input rst,
    input coin5,
    input coin10,
    output reg dispense,
    output reg change
    );

    localparam S0=3'b000;
    localparam S5=3'b001;
    localparam S10=3'b010;
    localparam S15=3'b011;
    localparam S20=3'b100;

    reg [2:0]current_state,next_state;
    always @(posedge clk or posedge rst)    //sequentiolal always
    begin
        if(rst)
            current_state<=S0;
        else
            current_state<=next_state;
            
    
    end
    
    always @(*) //combinantiolal part
    begin
        next_state=current_state;   //latch protection
        case(current_state)
        S0:begin
            if(coin10)
                next_state=S10;
            else if(coin5)
                next_state=S5;
       end
        S5:begin
            if(coin10)
                next_state=S15;
            else if(coin5)
                next_state=S10;
       end
       
        S10:begin
            if(coin10)
                next_state=S20;
            else if(coin5)
                next_state=S15;
       end
       S15:begin
               next_state=S0;
       end
       S20:begin
               next_state=S0;
       end       
    
    endcase
    end

    always @(*)
        begin
        dispense=1'b0;
        change=1'b0;
        
        if(current_state==S15)
        begin
            dispense=1'b1;  //Tahvil Kala faghat
        end
        else if(current_state==S20)
        begin
            dispense=1'b1;
            change =1'b1;
        end
        
        
        end

endmodule
