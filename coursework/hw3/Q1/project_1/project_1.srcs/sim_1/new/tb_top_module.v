`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/02/2026 03:08:33 PM
// Design Name: 
// Module Name: tb_top_module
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


module tb_top_module(

    );
    
    reg tb_clk_100MHz;  
    reg tb_rst_btn;     
    reg tb_din_switch;
    
    wire tb_out_11_led;
    wire tb_out_111_led;
    wire tb_out_10101_led;
    top_module UUT (
        .clk_100MHz_in(tb_clk_100MHz),
        .rst_btn_in(tb_rst_btn),
        .din_switch(tb_din_switch),
        .out_11_led(tb_out_11_led),
        .out_111_led(tb_out_111_led),
        .out_10101_led(tb_out_10101_led)
    );
    always #5 tb_clk_100MHz = ~tb_clk_100MHz;
    
    initial begin
      
        tb_clk_100MHz = 0;
        tb_rst_btn = 1;    
        tb_din_switch = 0;

      
        #100;               
        tb_rst_btn = 0;
        
        $display("Waiting for DCM/PLL to lock... This takes a while!");
        wait(UUT.dcm_is_lock == 1'b1);
        $display("DCM Locked! FSM is now running safely at 50MHz.");
        
        #100;
        #20; tb_din_switch = 1;
        #20; tb_din_switch = 1;
        #20; tb_din_switch = 0;
        
        
#40;
        
      
        #20; tb_din_switch = 1;
        #20; tb_din_switch = 0;
        #20; tb_din_switch = 1;
        #20; tb_din_switch = 0;
        #20; tb_din_switch = 1; 
        
        #20; tb_din_switch = 0;
        #20; tb_din_switch = 1; 

      
        #200;
        $display("Simulation Completed Successfully.");
        $finish;
    end        
        
        
        
    
endmodule
