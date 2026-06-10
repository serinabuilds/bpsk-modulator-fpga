`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10.06.2026 13:38:12
// Design Name: 
// Module Name: fifo_mem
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

module fifo_mem(
    input clk,
    input reset,
    input [31:0] din,
    input wr_en,
    output reg bitout,
    output almost_full,
    output [31:0] dout);
    
wire almost_empty;
wire full;
wire empty;
reg rd_en;
localparam FACTOR = 200000;
localparam FW = $clog2(FACTOR);                  //factor width 
reg [FW-1: 0] countclk;                          //counts till 200000 clock cycles 
reg [4:0] count;                                 //counter which counts till 32 to get 32 bits of data from dout to bitout 
reg [4:0] count_d;                              //single unit delay                            
reg [4:0] count_2d;                             //second order delay 
wire biten;                                      //enable signal for producing bitwise output 
wire clk_div40_en;           
reg [5:0] countClock_r; 

tranmitFIFO transmitFIFO_inst (
  .clk(clk),                              // input wire clk
  .srst(reset),                            // input wire srst
  .din(din),                              // input wire [31 : 0] din
  .wr_en(wr_en),                          // input wire wr_en
  .rd_en(rd_en),                          // input wire rd_en
  .prog_empty_thresh(10'd8),  // input wire [9 : 0] prog_empty_thresh
  .prog_full_thresh(10'd15),    // input wire [9 : 0] prog_full_thresh
  .dout(dout),                            // output wire [31 : 0] dout
  .full(full),                            // output wire full
  .empty(empty),                          // output wire empty
  .prog_full(almost_full),                  // output wire prog_full
  .prog_empty(almost_empty)                // output wire prog_empty
);
/// read enable conditions
wire rd_en_int;
always @ (posedge clk) begin 
     if (reset) begin 
       rd_en <= 1'd0;
    end
    else if (rd_en_int && !empty) begin          // when enable triggered and FIFO is not empty, then make read_en = 1 
        rd_en <= 1'd1;
    end
    else begin 
        rd_en <= 1'b0;  
    end   
end
wire rd_sig;
assign rd_sig = (count==5'd0); 
reg rd_sig_d;
always @ (posedge clk) begin 
    if (reset) begin 
        rd_sig_d <= 0;
    end  
    else begin 
        rd_sig_d <= rd_sig; 
    end 
end
assign rd_en_int = (rd_sig && (!rd_sig_d));

/// counting clock cycles 
always @ (posedge clk) begin 
    if (reset) begin 
        countclk <= 0;
    end 
    else if (countclk == 200000) begin 
        countclk <= 0;
    end 
    else begin 
        countclk <= countclk + 1; 
    end 
end 
/// create an enable signal for bitout 1KHz
assign biten = (countclk==200000);

/// sequential output logic for bitout 
always @ (posedge clk) begin 
    if (reset) begin 
        bitout <= 1'd0;
    end 
    else begin 
        bitout <= dout [count_2d];
    end 
end 

// inducing counter delay
always @ (posedge clk) begin
    if (reset) begin 
        count_d <= 0;
        count_2d <= 0;
    end
    else begin
        count_d <= count;
        count_2d <= count_d;
    end 
end 
////// 5 bit counter which counts till and then goes back to zero
always @ (posedge clk) begin 
    if (reset) begin
        count <= 5'd0;
    end 
    else if(biten) begin 
        count <= count +5'd1;
    end 
end 
endmodule
