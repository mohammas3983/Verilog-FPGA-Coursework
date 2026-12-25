`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/05/2026 11:07:25 AM
// Design Name: 
// Module Name: stats_calculator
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


module stats_calculator(
    input clk,
    input [7:0]data_in,
    output reg[7:0]average,
    output reg[13:0]variance
    );
    
reg [7:0] data [0:7];
reg [2:0] ptr=0;      //pointer variable
reg [3:0] count=0;
reg [15:0] sum=0;

integer diff;
integer i;

reg [7:0] mean_tmp;
reg [15:0] var_acc;

reg buffer_full_reg = 0; 
reg update_ready = 0; 
    initial begin
        for(i = 0; i < 8; i = i + 1)
            data[i] = 0;
        average = 0; variance = 0;
        sum = 0; ptr = 0; count = 0;
        buffer_full_reg = 0; update_ready = 0;
    end
    
    
 always @(posedge clk)
    begin
        sum<=sum-data[ptr]+data_in;
        data[ptr]<=data_in;
        ptr<=ptr+1;
        
        if(count<8)
        begin
            count<=count+1;
            if(count==7)
            begin
                buffer_full_reg<=1;
            end
        end
        update_ready<=buffer_full_reg;
        if(update_ready) begin
            mean_tmp=(sum + 4) >> 3;
            average<=mean_tmp;

            var_acc = 0;
            for(i =0;i< 8;i=i+1) begin
                diff=data[i]-mean_tmp;
                var_acc=var_acc+(diff*diff);
            end
            variance<=(var_acc+4)>>3;
        end else begin
            average <= 0;
            variance <= 0;
        end
    end
    
endmodule