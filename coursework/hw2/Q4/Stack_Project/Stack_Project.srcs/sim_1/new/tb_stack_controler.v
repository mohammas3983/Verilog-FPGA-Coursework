`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/08/2026 05:28:31 PM
// Design Name: 
// Module Name: tb_stack_controler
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

module tb_stack_controler;
    reg clk;
    reg en;
    reg [1:0] command;
    reg [7:0] din;
    wire [7:0] dout;
    wire [4:0] count;
    wire full;
    wire empty;
    wire ok;
    
    stack_controller uut (
        .clk(clk),
        .en(en),
        .command(command),
        .din(din),
        .dout(dout),
        .count(count),
        .full(full),
        .empty(empty),
        .ok(ok)
    );
    
    always #5 clk = ~clk;
    
    task push(input [7:0] data);
        @(posedge clk);
        command = 2'b01;
        din = data;
        @(posedge clk);
        command = 2'b00;
        wait(ok == 1);
        #5;
    endtask
    
    task pop;
        @(posedge clk);
        command = 2'b10;
        @(posedge clk);
        command = 2'b00;
        wait(ok == 1);
        #5;
        $display("T=%5t | Popped: %h", $time, dout);
    endtask
    
    task clear;
        @(posedge clk);
        command = 2'b11;
        @(posedge clk);
        command = 2'b00;
        wait(ok == 1);
        #5;
        $display("T=%5t | Stack cleared", $time);
    endtask
    
    initial begin
        clk = 0;
        en = 1;
        command = 2'b00;
        din = 8'd0;
        
        #12;
        
        $display("=== Test 1: PUSH three values ===");
        push(8'hA1);
        push(8'hB2);
        push(8'hC3);
        $display("Count = %d, Empty = %b, Full = %b", count, empty, full);
        
        #20;
        
        $display("=== Test 2: POP all values (LIFO check) ===");
        pop();  // ???? C3 ??????
        pop();  // ???? B2 ??????
        pop();  // ???? A1 ??????
        
        #20;
        
        $display("=== Test 3: POP from empty stack ===");
        pop();  // ???? ??? ????
        
        #20;
        
        $display("=== Test 4: Fill stack to full ===");
        // ????? ???? for - ???? ??????? ?? ++ ?? Verilog ?????
        repeat(32) begin
            push(8'h01);
            if (full) $display("Stack FULL at count = %d", count);
        end
        
        #20;
        
        $display("=== Test 5: PUSH to full stack ===");
        push(8'hFF);  // This should fail (stack is full)
        
        #20;
        
        $display("=== Test 6: Clear stack ===");
        clear();
        
        #20;
        
        $display("=== Test 7: Verify stack is empty ===");
        $display("Count = %d, Empty = %b", count, empty);
        
        #50;
        $finish;
    end
    
    initial begin
        $monitor("T=%5t | CMD=%2b | din=%h | dout=%h | cnt=%2d | F=%b E=%b | ok=%b",
                 $time, command, din, dout, count, full, empty, ok);
    end
    
endmodule