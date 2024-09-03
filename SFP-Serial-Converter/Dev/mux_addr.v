`timescale 1ns / 1ps


module mux_addr(
	output reg [10:0] addr,
	
	input rd,
	input wr,
	input[10:0] addr_r,
	input[10:0] addr_w
);

always @(*)
begin
    if (rd == 1'b1 && wr == 1'b0) 
        addr = addr_r;
    else if (rd == 1'b0 && wr == 1'b1) 		
        addr = addr_w;
	else 
	    addr = 'bz;
end

endmodule