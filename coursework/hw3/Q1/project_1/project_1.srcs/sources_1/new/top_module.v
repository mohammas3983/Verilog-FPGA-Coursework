`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/02/2026 01:41:56 PM
// Design Name: 
// Module Name: top_module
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


module top_module(
    input clk_100MHz_in,
    input rst_btn_in,
    input din_switch,
    output out_11_led,
    output out_111_led,
    output out_10101_led

    );
    
    wire clk_50MHz;
    wire dcm_is_lock;
    wire system_rst;
    
    
    dcm_clk my_clock_manager(
        .clk_in1(clk_100MHz_in),
        .reset(rst_btn_in),
        .clk_out1(clk_50MHz),
        .locked(dcm_is_lock)
    );
    
    assign system_rst= rst_btn_in|(~dcm_is_lock);
    
    multi_sequence_detector my_FSM(
    .clk(clk_50MHz)
    ,.rst(system_rst)
    ,.din(din_switch)
    ,.out_11(out_11_led)
    ,.out_111(out_111_led)
    ,.out_10101(out_10101_led)
    
    );
    
    
    
    
    
    
endmodule
