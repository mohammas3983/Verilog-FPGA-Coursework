`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/04/2026 01:54:39 PM
// Design Name: 
// Module Name: elevator_datapath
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


module elevator_datapath(
    input clk,
    input rst,
    input [7:0] target_flour,
    input req_valid,
    input ld_dest,      //load destenation
    input intercept_up,
    input intercept_down,
    input inc_flour,
    input dec_flour,
    input inc_timer,
    input clr_timer,
    output reg[7:0] current_flour,
    output reg[7:0] dest_flour,
    output flour_match,
    output timer_done,
    output should_intercept_up,
    output should_intercept_down
    );
    
    
    
    reg [3:0]door_timer;
    
    //combiational part
    assign flour_match=(current_flour==dest_flour);
    assign timer_done=(door_timer==4'd10);
    assign should_intercept_up=req_valid&&(target_flour>current_flour)&&(target_flour<dest_flour);
    assign should_intercept_down=req_valid&&(target_flour<current_flour)&&(target_flour>dest_flour);
    
    always @(posedge clk or posedge rst)
    begin
        if(rst)
        begin
            current_flour<=8'd0;
            dest_flour<=8'd0;
            door_timer<=8'd0;
            
            
            end
            
            else
            begin
                if(ld_dest ||intercept_up|| intercept_down)
                begin
                    dest_flour<=target_flour;
                end
                
                if(inc_flour)
                begin
                    current_flour<=current_flour+1'b1;
                end
                else if(dec_flour)
                begin
                    current_flour<=current_flour-1'b1;
                end
                
                if(clr_timer)
                begin
                    door_timer<=4'd0;
                end
                else if(inc_timer)
                begin
                    door_timer<=door_timer+1'b1;
                end
            end
            
            
            
        end
        
        
        
        
        
        
        
    
    
endmodule
