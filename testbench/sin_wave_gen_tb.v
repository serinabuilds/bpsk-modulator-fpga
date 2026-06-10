`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10.06.2026 13:20:45
// Design Name: 
// Module Name: sin_wave_gen_tb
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
module sine_wave_gen_tb();

reg clk, reset ;
wire [12:0] sinout ;

initial begin 
    clk <= 0;
    reset <=0;
    #300 reset <= 1;
    #200 reset <= 0;
end 

always begin 
    #20 clk <= ~clk;   // 10 MHz clock banadi 
end 

sine_wave_gen sine_wave_gen_inst(.clk(clk), .reset(reset), .sinout(sinout)) ;
 
  
endmodule



