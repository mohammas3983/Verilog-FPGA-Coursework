`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/03/2026 03:28:48 PM
// Design Name: 
// Module Name: tb_vending_machine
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


module tb_vending_machine(

    );
    
    reg clk;
    reg rst;
    reg coin_5;
    reg coin_10;
    
    
    wire dispense;
    wire change;
    
vending_machine uut (
        .clk(clk), 
        .rst(rst), 
        .coin5(coin_5), 
        .coin10(coin_10), 
        .dispense(dispense), 
        .change(change)
    );   
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end
    
    initial begin
        rst = 1;
        coin_5 = 0;
        coin_10 = 0;
        #15;
        rst = 0; 
        @(posedge clk) coin_5 = 1; @(posedge clk) coin_5 = 0;
        #10; 
        @(posedge clk) coin_5 = 1; @(posedge clk) coin_5 = 0;
        #10;
        @(posedge clk) coin_5 = 1; @(posedge clk) coin_5 = 0;
        #30;    
        
        
        $display("\n[Scenario 2]Inserting 10, 5...");
        @(posedge clk) coin_10 = 1; @(posedge clk) coin_10 = 0;
        #10;
        @(posedge clk) coin_5 = 1;  @(posedge clk) coin_5 = 0;
        #30;
        
        $display("\n[Scenario 3]Inserting 5, 10...");
        @(posedge clk) coin_5 = 1;  @(posedge clk) coin_5 = 0;
        #10;
        @(posedge clk) coin_10 = 1; @(posedge clk) coin_10 = 0;
        #30;
        
        $display("\n[Scenario 4]Inserting 10, 10...");
        @(posedge clk) coin_10 = 1; @(posedge clk) coin_10 = 0;
        #10;
        @(posedge clk) coin_10 = 1; @(posedge clk) coin_10 = 0;
        #30;
        
        $finish;
        
        
    end
    
    
    always @(posedge clk) begin
        if (dispense) begin
            if (change)
                $display("RESULT:Item Dispensed! AND 5 units returned as Change");
            else
                $display("RESULT:Item Dispensed! No change returned");
        end
    end
endmodule
