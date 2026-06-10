`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 28.04.2026 16:32:34
// Design Name: 
// Module Name: cosine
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


module sine_wave_gen #(parameter WIDTH=15)
    (input clk,reset,
     output reg signed [WIDTH-1:0] sinout);
localparam DEPTH=6;
localparam ADDR_WIDTH = $clog2(DEPTH);
reg signed [WIDTH-1:0] sinLUT [DEPTH-1:0];
reg [19:0] address;      

always@(posedge clk) begin
    sinLUT[	0	]	<=	0            ;
    sinLUT[	1	]	<=	1265	;
    sinLUT[	2	]	<=	2407	;
    sinLUT[	3	]	<=	3313	;
    sinLUT[	4	]	<=	3895	;
    sinLUT[	5	]	<=	4095	;
end


always @ (posedge clk) begin 
    if (reset) begin
        sinout <= 15'd0;
    end 
    else if ( address < 6) begin 
        sinout <= sinLUT [address];
    end 
   else if ( (address >= 6) && (address <= 10)) begin 
        sinout <= sinLUT [5'd10 - address];
    end 
    else if  ((address >= 11) && (address <= 15)) begin 
        sinout <= - (sinLUT [address- 5'd10]);
        end 
    else if ((address >= 16) && (address <= 19)) begin 
        sinout <= - (sinLUT [5'd20 - address]);
    end 
end 

always @ (posedge clk) begin 
    if (reset) begin 
        address <= 5'd0;
    end 
    else if (address == 5'd19) begin 
        address <= 5'd0;
    end 
    else begin 
        address <= address + {{(ADDR_WIDTH-1){1'b0}},1'b1}; 
    end 
end 
endmodule










