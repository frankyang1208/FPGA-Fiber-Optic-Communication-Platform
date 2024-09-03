`timescale 1ns / 1ps
`define board_input  0
`define board_output 1
`define board_adc    2
`define board_dac    3
`define board_4wire  4
`define board_fxs    5
`define board_fxo    6
`define board_serial 7

module collect_io_states( 
             output reg        wrreq,
			 output reg[47:0]  eth_data,
             
             input rst_n,
             input full,			 
			 input [7:0] io,
             input clk          
             ); 
           


always @(posedge clk or negedge rst_n)  
begin
    if (!rst_n) begin
	    eth_data[47:0] <= 48'b0;
	    wrreq <= 1'b0;
	end
	else begin
		if (!full) begin
		    wrreq <= 1'b1;
		    eth_data[47:0] <= {36'b0, 8'h55, 4'b01}; 
		end
		else begin
		    wrreq <= 1'b0;
		end
    end	
end


endmodule                     

