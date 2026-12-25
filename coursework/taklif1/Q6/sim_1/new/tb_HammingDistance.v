`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/10/2026 01:07:33 PM
// Design Name: 
// Module Name: tb_HammingDistance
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


module tb_HammingDistance(

    );
    
    
    
    reg clk;
    reg rst_n;
    reg start;
    reg [15:0] Data1;
    reg [15:0] Data2;
    wire [4:0] Out;
    wire Done;
    
    HammingDistance uut 
    (
        .clk(clk),
        .rst_n(rst_n),
        .start(start),
        .Data1(Data1),
        .Data2(Data2),
        .Out(Out),
        .Done(Done));
    always #5 clk = ~clk;
    
    initial begin
    
        clk = 0;
        rst_n = 0;     
        start = 0;
        Data1 = 16'b0;
        Data2 = 16'b0;
        #15;
        rst_n = 1;     
        #10;
       // ========================================================
       // test 1 max diffrence

        Data1 = 16'hFFFF; 
        Data2 = 16'h0000; 
        
        start = 1;
        #10;
        start = 0;

        @(posedge Done); 
        #10;
        $display("Test 1 - Data1: %h, Data2: %h | Out: %d (Expected: 16)", Data1, Data2, Out);
        
    
       // ========================================================
        // tetst2:      0000 0000 1111 1111 - 0000 0000 0000 0000        
        Data1 = 16'h00FF; 
        Data2 = 16'h0000; 
        
        start = 1;
        #10;
        start = 0;

        @(posedge Done);
        #10;
        $display("Test 2 - Data1: %h, Data2: %h | Out: %d (Expected: 8)", Data1, Data2, Out);
    
        // ========================================================
        //test 3

        Data1 = 16'hA5A5;
        Data2 = 16'hA5A5; 
        
        start = 1;
        #10;
        start = 0;

        @(posedge Done);
        #10;
        $display("Test 3 - Data1: %h, Data2: %h | Out: %d (Expected: 0)", Data1, Data2, Out);
        // ========================================================
        //test 4
            #20;
        Data1 = 16'h1234; 
        Data2 = 16'h1235; 
        
        start = 1;
        #10;
        start = 0;

        @(posedge Done);
        #10;
        $display("Test 4 - Data1: %h, Data2: %h | Out: %d (Expected: 1)", Data1, Data2, Out);

        #50;
        $finish;
    end
    
    
    
endmodule
