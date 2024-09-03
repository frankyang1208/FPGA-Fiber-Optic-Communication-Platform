//////////////////////////////////////////////////////////////////////
// File Downloaded from http://www.nandland.com
//////////////////////////////////////////////////////////////////////
// This file contains the UART Receiver.  This receiver is able to
// receive 8 bits of serial data, one start bit, one stop bit,
// and no parity bit.  When receive is complete o_rx_dv will be
// driven high for one clock cycle.
// 
// Set Parameter CLKS_PER_BIT as follows:
// CLKS_PER_BIT = (Frequency of i_Clock)/(Frequency of UART)
// Example: 10 MHz Clock, 115200 baud UART
// (10000000)/(115200) = 87

`define YES  1
`define NO   0
  
module set_node_id 
(
 input             i_conn,
 input             i_rst_n,
 input             i_rx_set,
 input  [7:0]      i_rx_id_data,
 
 input             i_local_set,
 //input  [7:0]      i_local_id_data,
				   
 output reg [7:0]  o_id,
 output reg        o_valid,
 output reg        tp
 );
 
initial
begin
    o_id = 8'h80;
	o_valid = 1'b0;
end
 
always @(*)
begin
	//if (!i_conn) begin
	//    o_id = 8'h00;
	//    o_valid = 1'b0;
	//end
	//else begin
	if (!i_rst_n) begin
	    o_valid = 1'b0;
		o_id = 8'h80;
	end
	else begin
	    if (i_rx_set) begin
		    o_id = i_rx_id_data;
		end
		
		if (i_local_set) begin
		    o_id = 8'h80;
		end
		
		if (i_rx_set || i_local_set) begin
		    o_valid = 1'b1;
		end
		else begin
		    o_valid = 1'b0;
		end
	end
end
   
endmodule 