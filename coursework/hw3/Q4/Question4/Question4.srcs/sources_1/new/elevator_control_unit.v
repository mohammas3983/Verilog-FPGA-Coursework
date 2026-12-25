`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/04/2026 03:14:45 PM
// Design Name: 
// Module Name: elevator_control_unit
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


module elevator_control_unit(
    input clk,
    input rst,
    input req_valid,
    input [7:0] target_floor,
    input [7:0] current_floor,
    input floor_match,
    input timer_done,
    input should_intercept_up,
    input should_intercept_down,
    output reg ld_dest,
    output reg intercept_up,
    output reg intercept_down,
    output reg inc_floor,
    output reg dec_floor,
    output reg inc_timer,
    output reg clr_timer,
    output reg motor_up,
    output reg motor_down,
    output reg door_open
    );
    
    //States
    localparam S_IDLE=2'b00;
    localparam S_MOVE_UP=2'b01;
    localparam S_MOVE_DOWN=2'b10;
    localparam S_DOOR_OPEN=2'b11;
    
    
    reg [1:0]current_state;
    reg [1:0]next_state;
    
    always @(posedge clk or posedge rst)
    begin
        if(rst)
            next_state<=S_IDLE;
        else
            current_state<=next_state;
       end
       
       
       always @(*)
       begin
        next_state=current_state;       //LATCH Protection in state machine
        case(current_state)
            S_IDLE:begin
                if(req_valid)
                begin
                    if(target_floor>current_floor)
                        next_state=S_MOVE_UP;
                    else if(target_floor)
                        next_state=S_MOVE_DOWN;
                    else
                        next_state=S_DOOR_OPEN;
                        
                end
            end
            S_MOVE_UP:   
                if(floor_match) 
                    next_state=S_DOOR_OPEN;
            S_MOVE_DOWN:
                if (floor_match)
                     next_state = S_DOOR_OPEN;
            S_DOOR_OPEN:
                if (timer_done)  
                    next_state = S_IDLE;
            default: next_state = S_IDLE;
            
            
        endcase
       
       end
       always @(*)
            begin
            ld_dest=0; 
            intercept_up=0; 
            intercept_down=0;
            inc_floor=0; 
            dec_floor=0; 
            inc_timer=0; 
            clr_timer=1;
            motor_up=0; 
            motor_down=0; 
            door_open=0;
            case(current_state)
            S_IDLE: begin
                clr_timer = 1;
                if (req_valid) ld_dest = 1;
            end
            S_MOVE_UP: 
                begin
                    clr_timer = 0;
                    motor_up = 1;
                    if(!floor_match) 
                        inc_floor=1;
                    if(should_intercept_up) 
                        intercept_up=1;
            end
            S_MOVE_DOWN: 
            begin
                    clr_timer=0; 
                    motor_down=1;
                    if(!floor_match) 
                        dec_floor=1;
                    if(should_intercept_down) 
                        intercept_down=1;
            end
            S_DOOR_OPEN: 
            begin
                   clr_timer=0; 
                   door_open=1; 
                   inc_timer=1;
            end
        endcase
            
        end
    

    
    
endmodule
