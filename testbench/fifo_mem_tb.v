`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10.06.2026 15:52:53
// Design Name: 
// Module Name: fifo_mem_tb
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

module fifo_mem_tb();
reg clk;
reg reset;
reg [31:0] din;
reg wr_en;
wire almost_full; 
wire bitout ;
wire [31:0] dout;

initial begin
    clk = 0;
    reset = 1;
    din = 0;
    wr_en = 0;
    #500;
    reset = 0;
end

// Generation of clk/40
wire clk_div20_en;
reg [4:0] countClock; ///////should count till 20 and then refresh

always@(posedge clk) begin
    if(reset) begin
        countClock <= 5'd0;
    end
    else if (countClock == 5'd19) begin 
        countClock <= 5'd0;
    end 
    else begin
        countClock <= countClock + 5'd1;
    end
end
assign clk_div20_en = (countClock == 5'd1);

// Writing into FIFO
// wr_en and dina have a timing relation
always @ (posedge clk) begin
    if (reset) begin
        din <= 32'd0;
        wr_en <= 1'b0;
    end
    else if (clk_div20_en && !almost_full) begin 
        din <= $random();
        wr_en <= 1'b1;
    end  
    else begin
        wr_en <= 1'd0;
        din <= din;
    end
end
always #2.5 clk <= ~clk;

fifo_mem fifo_mem_inst (
    .clk(clk),
    .reset(reset),
    .din(din),
    .wr_en(wr_en),
    .bitout(bitout),
    .dout(dout),
    .almost_full(almost_full)
    );
endmodule

