`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/03/2026 01:15:32 PM
// Design Name: 
// Module Name: top_system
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


module top_system(
    input IN_CLK,
    input RESET,
    input [7:0] Data_in,
    input wr_en,
    output [7:0] Data_out

    );
    
    
    wire clk_255,clk_55,locked;
    wire[7:0] fifo_dout;
    wire empty,full,rd_en;
    
    
    
    clk_wiz_0 dcm(
        .clk_in1(IN_CLK),
        .reset(RESET),
        .clk_out1(clk_255),
        .clk_out2(clk_55),
        .locked(locked)
    );
    
    reg [3:0] rst_sync = 4'b1111;
    always @(posedge clk_55 or negedge locked) begin
        if (!locked)
            rst_sync <= 4'b1111;
        else
            rst_sync <= {rst_sync[2:0], 1'b0};
    end
    wire sys_rst = rst_sync[3];
    
    
    fifo_generator_0 myFIFO(
        .rst(sys_rst),
        .wr_clk(clk_255),
        .rd_clk(clk_55),
        .din(Data_in),
        .wr_en(wr_en &(~full)),
        .rd_en(rd_en),
        .dout(fifo_dout),
        .full(full),
        .empty(empty)
        );
     assign rd_en=~empty;
     reg valid_data;
     always@(posedge clk_55)
     begin
        if(sys_rst)
            valid_data <=1'b0;
            else
                valid_data<=rd_en;
     
     end
     
     moving_average avg(
        .clk(clk_55),
        .rst(sys_rst),
        .valid_in(valid_data),
        .data_in(fifo_dout),
        .avg_out(Data_out)
     );
    
endmodule
