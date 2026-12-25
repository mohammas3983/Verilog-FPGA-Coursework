`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/04/2026 03:51:43 PM
// Design Name: 
// Module Name: tb_elevator_top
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


module tb_elevator_top(

    );

    reg clk;
    reg rst;
    reg req_valid;
    reg [7:0] target_floor;
    
    wire [7:0] current_floor;
    wire motor_up;
    wire motor_down;
    wire door_open;

    elevator_top uut (
        .clk(clk), 
        .rst(rst), 
        .req_valid(req_valid),
        .target_floor(target_floor), 
        .current_floor(current_floor),
        .motor_up(motor_up), 
        .motor_down(motor_down), 
        .door_open(door_open)
    );

    always #5 clk = ~clk;

    initial begin
        $display("   TIME (ns)   | CURRENT FLOOR | MOTOR UP | MOTOR DOWN | DOOR OPEN");
        $monitor("      %8t       |    %3d    |     %b     |      %b      |       %b", 
                 $time, current_floor, motor_up, motor_down, door_open);

        clk = 0; rst = 1; req_valid = 0; target_floor = 0;
        #20; rst = 0;

        $display("\n---> SCENARIO 1: Standard Move Up (0 to 15) <---");
        @(posedge clk); target_floor = 8'd15; req_valid = 1;
        @(posedge clk); req_valid = 0;
        wait(door_open == 1'b1);
        wait(door_open == 1'b0);
        #150;

        $display("\n---> SCENARIO 2: Request Current Floor (15) while IDLE <---");
        @(posedge clk); target_floor = 8'd15; req_valid = 1;
        @(posedge clk); req_valid = 0;
        wait(door_open == 1'b1);
        wait(door_open == 1'b0);
        #150;

        $display("\n---> SCENARIO 3: Standard Move Down (15 to 5) <---");
        @(posedge clk); target_floor = 8'd5; req_valid = 1;
        @(posedge clk); req_valid = 0;
        wait(door_open == 1'b1);
        wait(door_open == 1'b0);
        #150;

        $display("\n---> SCENARIO 4: Move Up with Valid Intercept (5 to 30, preemption at 12) <---");
        @(posedge clk); target_floor = 8'd30; req_valid = 1;
        @(posedge clk); req_valid = 0;
        repeat(4) @(posedge clk); 
        @(posedge clk); target_floor = 8'd12; req_valid = 1;
        @(posedge clk); req_valid = 0;
        wait(door_open == 1'b1);
        wait(door_open == 1'b0);
        #150;

        $display("\n---> SCENARIO 5: Move Down with Valid Intercept (12 to 2, preemption at 6) <---");
        @(posedge clk); target_floor = 8'd2; req_valid = 1;
        @(posedge clk); req_valid = 0;
        repeat(3) @(posedge clk); 
        @(posedge clk); target_floor = 8'd6; req_valid = 1;
        @(posedge clk); req_valid = 0;
        wait(door_open == 1'b1);
        wait(door_open == 1'b0);
        #150; 

        $display("\n---> SCENARIO 6: Move Up with Invalid Intercept (6 to 20, invalid request 40) <---");
        @(posedge clk); target_floor = 8'd20; req_valid = 1;
        @(posedge clk); req_valid = 0;
        repeat(5) @(posedge clk); 
        @(posedge clk); target_floor = 8'd40; req_valid = 1;
        @(posedge clk); req_valid = 0;
        wait(door_open == 1'b1);
        wait(door_open == 1'b0);
        #150;

        $display("\n---> SCENARIO 7: Move Down with Invalid Intercept (20 to 10, invalid request 5) <---");
        @(posedge clk); target_floor = 8'd10; req_valid = 1;
        @(posedge clk); req_valid = 0;
        repeat(5) @(posedge clk); 
        @(posedge clk); target_floor = 8'd5; req_valid = 1;
        @(posedge clk); req_valid = 0;
        wait(door_open == 1'b1);
        wait(door_open == 1'b0);
        
        $finish;
    end
endmodule