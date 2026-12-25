`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/03/2026 01:50:49 PM
// Design Name: 
// Module Name: tb_top_system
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


module tb_top_system(

    );
    
    
    
    reg IN_CLK;
    reg RESET;
    reg [7:0] Data_in;
    reg wr_en;
    wire [7:0] Data_out;
    
    top_system uut (
        .IN_CLK(IN_CLK),
        .RESET(RESET),
        .Data_in(Data_in),
        .wr_en(wr_en),
        .Data_out(Data_out)
    );
initial begin
        IN_CLK = 0;
        forever #3.225 IN_CLK = ~IN_CLK;
    end
    

    initial begin
        $display("\n[INFO] Waiting for DCM to lock... This may take several microseconds!");
        
        wait(uut.locked == 1'b1);
        
        #200; 
        
        $display("\n[INFO] DCM Locked! Starting Data Injection at 255 MHz");
        
        @(posedge uut.clk_255) begin wr_en = 1; Data_in = 8'd10; end
        @(posedge uut.clk_255) begin wr_en = 1; Data_in = 8'd20; end
        @(posedge uut.clk_255) begin wr_en = 1; Data_in = 8'd30; end
        @(posedge uut.clk_255) begin wr_en = 1; Data_in = 8'd40; end
        @(posedge uut.clk_255) begin wr_en = 1; Data_in = 8'd50; end
        @(posedge uut.clk_255) begin wr_en = 1; Data_in = 8'd60; end
        @(posedge uut.clk_255) begin wr_en = 1; Data_in = 8'd70; end
        @(posedge uut.clk_255) begin wr_en = 1; Data_in = 8'd80; end
        
        @(posedge uut.clk_255) begin wr_en = 0; Data_in = 8'd0; end
        
        $display("[INFO] Data Injection Finished! Waiting for processing...\n");
        
        #2000;
        
        $finish;
        end
always @(Data_out) begin
        if (Data_out !== 8'bx && Data_out > 0) begin
            $display("[Time:%0t ns] Current Moving Average (Data_out) = %d", $time, Data_out);
        end
    end
    endmodule
