`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/04/2026 02:11:30 PM
// Design Name: 
// Module Name: tb_elevator_datapath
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


module tb_elevator_datapath();


    reg clk;
    reg rst;
    reg [7:0] target_floor;
    reg req_valid;
    reg ld_dest;
    reg intercept_up;
    reg intercept_down;
    reg inc_floor;
    reg dec_floor;
    reg inc_timer;
    reg clr_timer;


    wire [7:0] current_floor;
    wire [7:0] dest_floor;
    wire floor_match;
    wire timer_done;
    wire should_intercept_up;
    wire should_intercept_down;



    elevator_datapath uut (
        .clk(clk), .rst(rst), .target_flour(target_floor), .req_valid(req_valid),
        .ld_dest(ld_dest), .intercept_up(intercept_up), .intercept_down(intercept_down),
        .inc_flour(inc_floor), .dec_flour(dec_floor), .inc_timer(inc_timer), .clr_timer(clr_timer),
        .current_flour(current_floor), .dest_flour(dest_floor), .flour_match(floor_match),
        .timer_done(timer_done), .should_intercept_up(should_intercept_up), .should_intercept_down(should_intercept_down)
    );
    always #5 clk = ~clk;

    initial begin
        clk = 0; rst = 1; target_floor = 0; req_valid = 0;
        ld_dest = 0; intercept_up = 0; intercept_down = 0;
        inc_floor = 0; dec_floor = 0; inc_timer = 0; clr_timer = 0;

        #20; rst = 0;
    @(posedge clk);
        target_floor = 8'd50; req_valid = 1; ld_dest = 1;
        @(posedge clk);
        ld_dest = 0; req_valid = 0;
 
        repeat(5) begin
            @(posedge clk);
            inc_floor = 1;
        end
        @(posedge clk); inc_floor = 0;

    @(posedge clk);
        target_floor = 8'd30; req_valid = 1;
        #1;
        if (should_intercept_up) begin
            $display("The above abduction condition was correctly detected.");
            intercept_up = 1;
        end
        @(posedge clk);
        intercept_up = 0; req_valid = 0;
        @(posedge clk);
        clr_timer = 1;
        @(posedge clk);
        clr_timer = 0; inc_timer = 1;
        repeat(10) @(posedge clk);
        inc_timer = 0;
        #1;
        if (timer_done) $display("The door timer correctly recorded the time of ten o'clock.");

        #50; $finish;
    end






endmodule
