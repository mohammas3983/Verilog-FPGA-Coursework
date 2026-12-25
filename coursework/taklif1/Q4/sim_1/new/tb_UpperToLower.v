`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/09/2026 05:03:12 PM
// Design Name: 
// Module Name: tb_UpperToLower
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


module tb_UpperToLower(

    );
    
    reg [7:0] char_in;
    wire [7:0] char_out;
    UpperToLower uut (
        .char_in(char_in),
        .char_out(char_out)
    );
    
    initial begin
    
   $display("Time = %0t ns | Input = %c (ASCII: %0d) | Output = %c (ASCII: %0d)", $time, char_in, char_in, char_out, char_out);
    
    char_in ="M";
    #10;
    $display("Time = %0t ns | Input = %c (ASCII: %0d) | Output = %c (ASCII: %0d)", $time, char_in, char_in, char_out, char_out);
    
    char_in ="O";
    #10;
    $display("Time = %0t ns | Input = %c (ASCII: %0d) | Output = %c (ASCII: %0d)", $time, char_in, char_in, char_out, char_out);
    
    char_in ="H";
    #10;
    $display("Time = %0t ns | Input = %c (ASCII: %0d) | Output = %c (ASCII: %0d)", $time, char_in, char_in, char_out, char_out);
    
    
    char_in ="A";
    #10;
    $display("Time = %0t ns | Input = %c (ASCII: %0d) | Output = %c (ASCII: %0d)", $time, char_in, char_in, char_out, char_out);
    
    char_in ="M";
    #10;
    $display("Time = %0t ns | Input = %c (ASCII: %0d) | Output = %c (ASCII: %0d)", $time, char_in, char_in, char_out, char_out);
    
    char_in ="M";
    #10;
    $display("Time = %0t ns | Input = %c (ASCII: %0d) | Output = %c (ASCII: %0d)", $time, char_in, char_in, char_out, char_out);
    char_in ="A";
    #10;
    $display("Time = %0t ns | Input = %c (ASCII: %0d) | Output = %c (ASCII: %0d)", $time, char_in, char_in, char_out, char_out);
    
    char_in ="D";
    #10;
    $display("Time = %0t ns | Input = %c (ASCII: %0d) | Output = %c (ASCII: %0d)", $time, char_in, char_in, char_out, char_out);
    
    char_in ="S";
    #10;
    $display("Time = %0t ns | Input = %c (ASCII: %0d) | Output = %c (ASCII: %0d)", $time, char_in, char_in, char_out, char_out);
    
    
    char_in ="A";
    #10;
    $display("Time = %0t ns | Input = %c (ASCII: %0d) | Output = %c (ASCII: %0d)", $time, char_in, char_in, char_out, char_out);
    
    char_in ="D";
    #10;
    $display("Time = %0t ns | Input = %c (ASCII: %0d) | Output = %c (ASCII: %0d)", $time, char_in, char_in, char_out, char_out);
    
    char_in ="E";
    #10;
    $display("Time = %0t ns | Input = %c (ASCII: %0d) | Output = %c (ASCII: %0d)", $time, char_in, char_in, char_out, char_out);
    
    char_in ="G";
    #10;
    $display("Time = %0t ns | Input = %c (ASCII: %0d) | Output = %c (ASCII: %0d)", $time, char_in, char_in, char_out, char_out);
    
    char_in ="H";
    #10;
    $display("Time = %0t ns | Input = %c (ASCII: %0d) | Output = %c (ASCII: %0d)", $time, char_in, char_in, char_out, char_out);
    
    $finish;
    end
endmodule
