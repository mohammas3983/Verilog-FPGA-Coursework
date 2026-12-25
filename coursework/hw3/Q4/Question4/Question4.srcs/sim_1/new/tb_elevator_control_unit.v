`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/04/2026 03:40:43 PM
// Design Name: 
// Module Name: tb_elevator_control_unit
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


module tb_elevator_control_unit(

    );
    
    
    reg clk;
    reg rst;
    reg req_valid;
    reg [7:0] target_floor;
    reg [7:0] current_floor;
    reg floor_match;
    reg timer_done;
    reg should_intercept_up;
    reg should_intercept_down;

    wire ld_dest, intercept_up, intercept_down, inc_floor, dec_floor;
    wire inc_timer, clr_timer, motor_up, motor_down, door_open;

    elevator_control_unit uut (
        .clk(clk), .rst(rst), .req_valid(req_valid), .target_floor(target_floor),
        .current_floor(current_floor), .floor_match(floor_match), .timer_done(timer_done),
        .should_intercept_up(should_intercept_up), .should_intercept_down(should_intercept_down),
        .ld_dest(ld_dest), .intercept_up(intercept_up), .intercept_down(intercept_down),
        .inc_floor(inc_floor), .dec_floor(dec_floor), .inc_timer(inc_timer), .clr_timer(clr_timer),
        .motor_up(motor_up), .motor_down(motor_down), .door_open(door_open)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 0; rst = 1; req_valid = 0; target_floor = 0; current_floor = 0;
        floor_match = 0; timer_done = 0; should_intercept_up = 0; should_intercept_down = 0;

        #20; rst = 0;
        @(posedge clk);
        current_floor = 8'd0; target_floor = 8'd10; req_valid = 1;
        @(posedge clk);
        req_valid = 0;
        @(posedge clk);        
        should_intercept_up = 1;        
        #1;        
        if (intercept_up) $display("##>> Report: Control unit issued a destination change command.");        
        @(posedge clk);
        should_intercept_up = 0;
        @(posedge clk);        
        floor_match = 1;        
        @(posedge clk);        
        floor_match = 0;        
        #1;
        if (door_open && inc_timer) $display("##>> Report: Door open status was activated correctly.");

     
        @(posedge clk);
        timer_done = 1;
        @(posedge clk);
        timer_done = 0; 

        #50; $finish;
    end
        endmodule