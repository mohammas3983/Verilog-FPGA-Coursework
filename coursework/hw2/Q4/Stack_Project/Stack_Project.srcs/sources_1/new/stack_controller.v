`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/08/2026 01:29:27 PM
// Design Name: 
// Module Name: stack_controller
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
module stack_controller(
    input clk,
    input en,
    input [1:0] command,
    input [7:0] din,
    output reg [7:0] dout,
    output reg [4:0] count,
    output reg full,
    output reg empty,
    output reg ok
);
    
    localparam NOP = 2'b00;
    localparam PUSH = 2'b01;
    localparam POP = 2'b10;
    localparam CLEAR = 2'b11;
    
    reg [5:0] sp_reg;
    reg write_en;
    wire [7:0] data_from_ram;
    reg [4:0] read_addr;
    reg pop_pending;
    reg [7:0] pop_data;
    
    // ???? ?????? ???? POP
    always @(*) begin
        if (sp_reg > 0)
            read_addr = sp_reg[4:0] - 5'd1;
        else
            read_addr = 5'd0;
    end
    
    stack_ram u_ram (
        .clka(clk),
        .wea(write_en),
        .addra(sp_reg[4:0]),
        .dina(din),
        .clkb(clk),
        .addrb(read_addr),
        .doutb(data_from_ram)
    );
    
    initial begin
        sp_reg = 6'd0;
        dout = 8'd0;
        write_en = 1'b0;
        ok = 1'b0;
        pop_pending = 1'b0;
        pop_data = 8'd0;
    end
    
    always @(posedge clk) begin
        write_en <= 1'b0;
        ok <= 1'b0;
        
        // ??? POP ????? ??????? ??? ???? ???? ???? ????? ???
        if (pop_pending) begin
            dout <= pop_data;
            ok <= 1'b1;
            pop_pending <= 1'b0;
        end
        else if (en) begin
            case (command)
                PUSH: begin
                    if (sp_reg < 31) begin
                        write_en <= 1'b1;
                        sp_reg <= sp_reg + 1;
                        ok <= 1'b1;
                    end
                end
                
                POP: begin
                    if (sp_reg > 0) begin
                        pop_data <= data_from_ram;  // ???? ?? ??? ?? ???? SP ????
                        sp_reg <= sp_reg - 1;
                        pop_pending <= 1'b1;
                    end
                end
                
                CLEAR: begin
                    sp_reg <= 6'd0;
                    dout <= 8'd0;
                    ok <= 1'b1;
                end
                
                NOP: begin
                    ok <= 1'b1;
                end
            endcase
        end
    end
    
    always @(*) begin
        count = sp_reg[4:0];
        empty = (sp_reg == 0);
        full = (sp_reg == 31);
    end
endmodule