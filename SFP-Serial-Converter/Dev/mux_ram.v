`timescale 1ns / 1ps


module mux_ram(
	output reg [7:0] dataout,
	
	input cs_r1,
	input rd_1,
	input[10:0] addr_r1,
	
	input cs_w1,
	input wr_1,
	input[10:0] addr_w1,
	input [7:0] data_1,
	
	input cs_r2,
	input rd_2,
	input[10:0] addr_r2,
	
	input cs_w2,
	input wr_2,
	input[10:0] addr_w2,
	input [7:0] data_2,
	
	input cs_r3,
	input rd_3,
	input[10:0] addr_r3,

	input cs_w3,	
	input wr_3,
	input[10:0] addr_w3,
	input [7:0] data_3	
	
	
);

reg[7:0] dataram[10:0]; //define ram space


always @(*)
begin
    if (cs_w1 == 1'b0) begin
	    if (wr_1 == 1'b1) begin
		    dataram[addr_w1] = data_1;
		end
		else begin
		    dataout = 'bz;
		end
	end
end

always @(*)
begin
    if (cs_w2 == 1'b0) begin
	    if (wr_2 == 1'b1) begin
		    dataram[addr_w2] = data_2;
		end
		else begin
		    dataout = 'bz;
		end
	end
end

always @(*)
begin
    if (cs_w3 == 1'b0) begin
	    if (wr_3 == 1'b1) begin
		    dataram[addr_w3] = data_1;
		end
		else begin
		    dataout = 'bz;
		end
	end
end

always @(*)
begin
	if (cs_r1 == 1'b0) begin
	    if (rd_1 == 1'b1) begin
		    dataout = dataram[addr_r1];
		end
		else begin
		    dataout = 'bz;
		end
	end
end

always @(*)
begin
	if (cs_r2 == 1'b0) begin
	    if (rd_2 == 1'b1) begin
		    dataout = dataram[addr_r2];
		end
		else begin
		    dataout = 'bz;
		end
	end
end

always @(*)
begin
	if (cs_r3 == 1'b0) begin
	    if (rd_3 == 1'b1) begin
		    dataout = dataram[addr_r3];
		end
		else begin
		    dataout = 'bz;
		end
	end
end

endmodule