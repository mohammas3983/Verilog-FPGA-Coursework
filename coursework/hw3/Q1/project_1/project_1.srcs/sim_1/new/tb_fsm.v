`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/02/2026 02:54:36 PM
// Design Name: 
// Module Name: tb_fsm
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


module tb_fsm(

    );
    
    reg clk;
    reg rst;
    reg din;
    
    wire out_11;
    wire out_111;
    wire out_10101;
    
multi_sequence_detector UUT (
        .clk(clk),
        .rst(rst),
        .din(din),
        .out_11(out_11),
        .out_111(out_111),
        .out_10101(out_10101)
    );
    
        
always #10 clk = ~clk;

    reg [0:29] input_seq = 30'b001010111010101110110110011110;
    
   
    reg [0:29] result_out1 = 30'b0;
    reg [0:29] result_out2 = 30'b0;
    reg [0:29] result_out3 = 30'b0;
        
    integer i; 

    initial begin
        clk = 0;
        rst = 1;
        din = 0;
        
        #25;
        rst = 0;
        
        #15; 
        
        for (i = 0; i < 30; i = i + 1) begin
            
            din = input_seq[i];
            
            @(posedge clk);
            
            #1; 
            
            result_out1[i] = out_11;
            result_out2[i] = out_111;
            result_out3[i] = out_10101;
            
            @(negedge clk);
        end
        $display("Input: %b", input_seq);
        $display("Out1 : %b (Exactly Two 1s)", result_out1);
        $display("Out2 : %b (Exactly Three 1s)", result_out2);
        $display("Out3 : %b (10101 Sequence Overlapped)", result_out3);

        $finish;
    end
endmodule
