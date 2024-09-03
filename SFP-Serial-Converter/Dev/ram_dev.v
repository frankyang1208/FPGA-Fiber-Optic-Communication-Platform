`timescale 1ns / 1ps


module ram(
    output reg[7:0] dataout,
	input cs,
	input rd,
	input wr,
	input[10:0] addr,
	input [7:0] datain
);

reg[7:0] dataram[10:0]; //define ram space

//Write to RAM
always @(wr,cs,addr,dataram,datain)
begin
    if (cs == 0) begin
	    if (wr) begin
		    dataram[addr] = datain;
		end
		else begin
		    dataout = 'bz;
		end
	end
end

//Read from RAM
always @(rd,cs,addr,dataram)
begin
    if (cs == 0) begin
	    if (rd) begin
		    dataout = dataram[addr];
		end
		else begin
		    dataout = 'bz;
		end
	end
end

endmodule