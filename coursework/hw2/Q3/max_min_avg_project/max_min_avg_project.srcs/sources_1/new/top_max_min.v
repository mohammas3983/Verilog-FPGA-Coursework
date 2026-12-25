`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/05/2026 02:28:37 PM
// Design Name: 
// Module Name: top_max_min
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



module top_max_min(
    input clk,
    input reset,
    output reg[8:0]max_val,
    output reg[8:0]min_val,
    output reg[16:0]sum,
    output done
);


wire [8:0] douta;
reg [7:0] addra;

data_memory u_data_memory (
    .clka(clk),
    .addra(addra),
    .douta(douta),
    .wea(1'b0),
    .dina(9'b0)
);


reg [7:0] counter;
reg [16:0] sum_reg;
reg [8:0] max_reg, min_reg;
reg done_reg;
reg reading;            //flag => reading =0 , finish read=1

always @(posedge clk or posedge reset)
begin
    if(reset)
    begin
        counter<=0;
        addra<=0;
        min_reg<=511;
        max_reg<=0;
        sum_reg<=0;
        done_reg<=0;
        reading<=1;
        max_val<=0;
        min_val<=0;
        sum<=0;
    end
    else
    begin
            if(reading)
            begin
                sum_reg<=sum_reg+douta;
                if(douta>max_reg)   max_reg<=douta;
                if(douta<min_reg)   min_reg<=douta;
                if(counter<199)
                begin
                   counter<=counter+1;
                   addra<=addra+1; 
                end
                else
                begin
                reading<=0;     //flag finish reading from memory
                done_reg<=1;
                max_val<=max_reg;
                min_val<=min_reg;
                sum<=sum_reg;
                end
            end
    
    end
end

assign done = done_reg;

endmodule
