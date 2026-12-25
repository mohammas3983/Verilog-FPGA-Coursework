`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/08/2026 11:38:25 AM
// Design Name: 
// Module Name: tb_comp_4bit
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


module tb_comp_4bit(

    );
    
    reg [3:0] X;
    reg [3:0] Y;
    
    wire X_gt_Y;
    wire X_eq_Y;
    wire X_lt_Y;
    integer i,j;
    
    comp_4bit copmTb(X,Y,X_gt_Y,X_eq_Y,X_lt_Y);
    initial begin
    
        $display(" X (Dec) | Y (Dec) || X > Y | X == Y | X < Y ");
        $display("-----------------------------------------------");
        
        for (i =0; i<16; i=i+1)
        begin
            for (j = 0;j<16;j=j+1)
            begin
            
            X=i;Y=j;
            #10;
            $display("   %2d    |   %2d    ||   %b   |    %b   |   %b   ", X,Y,X_gt_Y,X_eq_Y,X_lt_Y);
            
            
            end
        end
    $display("-----------------------------------------------");
    end
endmodule
