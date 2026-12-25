`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/05/2026 09:46:23 AM
// Design Name: 
// Module Name: tb_shift_register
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


module tb_shift_register(

    );
    
    
    reg clk;
    reg [7:0] data_in;
    wire [7:0] data_out;
    
    shift_register16 uut(
         .clk(clk),
        .data_in(data_in),
        .data_out(data_out));
        
        always #5 clk = ~clk;   //clk generatour
        
        initial begin
        clk = 0;
        data_in = 8'b00;


        
        #10 data_in = 8'h50;   
        #10 data_in = 8'h51;   
        #10 data_in = 8'h52;   
        #10 data_in = 8'h53;
        
        #10 data_in = 8'h53;
        #10 data_in = 8'h53;
        
        #10 data_in = 8'h54;
        #10 data_in = 8'h55;
        #10 data_in = 8'h56;     
        #10 data_in = 8'h50;   
        #10 data_in = 8'h51;   
        #10 data_in = 8'h52;   
        #10 data_in = 8'h53;
        
        #10 data_in = 8'h53;
        #10 data_in = 8'h53;
        
        #10 data_in = 8'h54;
        #10 data_in = 8'h55;
        #10 data_in = 8'h56;    
                #10 data_in = 8'h50;   
        #10 data_in = 8'h51;   
        #10 data_in = 8'h52;   
        #10 data_in = 8'h53;
        
        #10 data_in = 8'h53;
        #10 data_in = 8'h53;
        
        #10 data_in = 8'h54;
        #10 data_in = 8'h55;
        #10 data_in = 8'h56;            
            
        
        #100
        $finish;

        end




endmodule
