`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/05/2026 02:43:52 PM
// Design Name: 
// Module Name: tb_top_max_min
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


module tb_top_max_min();
reg clk;
reg reset;
wire [8:0] max_val;
wire [8:0] min_val;
wire [16:0] sum;
wire done;


top_max_min uut (
    .clk(clk),
    .reset(reset),
    .max_val(max_val),
    .min_val(min_val),
    .sum(sum),
    .done(done)
);


always #5 clk = ~clk;   //clock

initial begin
    clk = 0;
    reset=1;
    #20;             
    reset = 0;       
    wait(done == 1);
    
    #10;
    
    $display("? Results:");
    $display("   Max = %0d", max_val);
    $display("   Min = %0d", min_val);
    $display("   Sum  = %0d", sum);
    $display("   Average  = %0.2f", sum / 200.0);
    

    #100;
    $finish;
end


initial begin
    #50;
    $display("Simulation is running... waiting for done signal.");
end

endmodule

    