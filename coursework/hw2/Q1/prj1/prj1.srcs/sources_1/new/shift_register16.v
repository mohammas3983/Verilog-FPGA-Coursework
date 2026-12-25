`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/05/2026 09:33:55 AM
// Design Name: 
// Module Name: shift_register16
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


module shift_register16(
    input clk,
    input [7:0]data_in,
    output [7:0]data_out
    );
    
    reg [7:0] shift_reg[0:15];
    
    reg[7:0] last_data;     //this register saved the last input data for compute last data with new data in
    integer i;
     reg first_valid;
     assign data_out = shift_reg[15]; 

    
        initial begin   
        last_data   = 8'h00;
        first_valid = 1'b0;
        for (i = 0; i < 16; i = i + 1) begin
            shift_reg[i] = 8'h00;
        end
    end
    always @(posedge clk) begin
    
    if(data_in != last_data) 
        begin
        for(i=15;i>0;i=i-1)
            begin
                shift_reg[i]<=shift_reg[i-1];
                
            end
            shift_reg[0]<=data_in;
            last_data <=data_in;
            first_valid <= 1'b1;            
        
        end
    
    end
    
endmodule
