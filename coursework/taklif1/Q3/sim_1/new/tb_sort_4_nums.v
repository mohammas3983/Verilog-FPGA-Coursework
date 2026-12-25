`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/08/2026 01:16:28 PM
// Design Name: 
// Module Name: tb_sort_4_nums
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


module tb_sort_4_nums(

    );
    
    reg [3:0] a,b,c,d;
    wire [3:0] out1,out2,out3,out4;
    
    sort_4_nums TBSort(a,b,c,d,out1,out2,out3,out4);
    
    integer i;
    integer error_count;
    
        initial begin
        error_count=0;
        $display("---------------------------------------------------------");
        $display("Starting simulation for all 65,536 combinations...");
        $display("---------------------------------------------------------");
        for (i = 0; i < 65536; i = i + 1) begin
        {a, b, c, d} = i[15:0];
        #1;
        
        if (!(out1 >= out2 && out2 >= out3 && out3 >= out4)) begin
                $display("ERROR at time %0t ns!", $time);
                $display("Inputs : a=%d, b=%d, c=%d, d=%d", a, b, c, d);
                $display("Outputs: out1=%d, out2=%d, out3=%d, out4=%d", out1, out2, out3, out4);
                error_count = error_count + 1;
            end
        end
        
        #1;
        $display("---------------------------------------------------------");
        if (error_count == 0) begin
            $display("SUCCESS: All 65,536 combinations were tested correctly!");
            $display("The module sorts the numbers properly in all cases.");
        end 
        else begin
        $display("FAILED: Found %d sorting errors during simulation.", error_count);
        end
        $display("---------------------------------------------------------");
        
        $finish;
        
        
        end
    
endmodule
