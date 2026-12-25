`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/04/2026 03:45:11 PM
// Design Name: 
// Module Name: elevator_top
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


module elevator_top(
    input clk,
    input rst,
    input req_valid,
    input [7:0] target_floor,
    output [7:0] current_floor,
    output motor_up,
    output motor_down,
    output door_open
    );
    wire [7:0] internal_dest;
    wire w_ld_dest, w_intercept_up, w_intercept_down, w_inc_floor, w_dec_floor;
    wire w_inc_timer, w_clr_timer, w_floor_match, w_timer_done;
    wire w_should_intercept_up, w_should_intercept_down;
    
    elevator_datapath datapath_inst (
        .clk(clk), .rst(rst), 
        .target_flour(target_floor), 
        .req_valid(req_valid),
        .ld_dest(w_ld_dest), 
        .intercept_up(w_intercept_up), 
        .intercept_down(w_intercept_down),
        .inc_flour(w_inc_floor), 
        .dec_flour(w_dec_floor), 
        .inc_timer(w_inc_timer), 
        .clr_timer(w_clr_timer),
        .current_flour(current_floor), 
        .dest_flour(internal_dest), 
        .flour_match(w_floor_match),
        .timer_done(w_timer_done), 
        .should_intercept_up(w_should_intercept_up), 
        .should_intercept_down(w_should_intercept_down)
    );

    elevator_control_unit control_unit_inst (
        .clk(clk), 
        .rst(rst), 
        .req_valid(req_valid), 
        .target_floor(target_floor),
        .current_floor(current_floor), 
        .floor_match(w_floor_match), 
        .timer_done(w_timer_done),
        .should_intercept_up(w_should_intercept_up), 
        .should_intercept_down(w_should_intercept_down),
        .ld_dest(w_ld_dest), 
        .intercept_up(w_intercept_up), 
        .intercept_down(w_intercept_down),
        .inc_floor(w_inc_floor), 
        .dec_floor(w_dec_floor), 
        .inc_timer(w_inc_timer), 
        .clr_timer(w_clr_timer),
        .motor_up(motor_up), 
        .motor_down(motor_down), 
        .door_open(door_open)
    );
    
endmodule
