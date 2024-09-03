// Copyright (C) 1991-2011 Altera Corporation
// Your use of Altera Corporation's design tools, logic functions 
// and other software and tools, and its AMPP partner logic 
// functions, and any output files from any of the foregoing 
// (including device programming or simulation files), and any 
// associated documentation or information are expressly subject 
// to the terms and conditions of the Altera Program License 
// Subscription Agreement, Altera MegaCore Function License 
// Agreement, or other applicable license agreement, including, 
// without limitation, that your use is for the sole purpose of 
// programming logic devices manufactured by Altera and sold by 
// Altera or its authorized distributors.  Please refer to the 
// applicable agreement for further details.

// PROGRAM		"Quartus II 64-Bit"
// VERSION		"Version 11.0 Build 208 07/03/2011 Service Pack 1 SJ Full Version"
// CREATED		"Tue Mar 02 16:17:02 2021"

module rgmii_gmii(
	aclr,
	rx_ctr,
	rxclk,
	tx_clk,
	tx_en,
	tx_er,
	data_in,
	data_out,
	rxdv,
	rxer,
	tx_ctr,
	gmii_data_in,
	tophy_data
);


input wire	aclr;
input wire	rx_ctr;
input wire	rxclk;
input wire	tx_clk;
input wire	tx_en;
input wire	tx_er;
input wire	[3:0] data_in;
input wire	[7:0] data_out;
output wire	rxdv;
output wire	rxer;
output wire	tx_ctr;
output wire	[7:0] gmii_data_in;
output wire	[3:0] tophy_data;

wire	[7:0] data;
wire	[7:0] tx;





ddr_out	b2v_inst(
	.outclock(tx_clk),
	.aclr(aclr),
	.datain_h(tx[3:0]),
	.datain_l(tx[7:4]),
	.dataout(tophy_data));


ddr_out_1	b2v_inst2(
	.outclock(tx_clk),
	.aclr(aclr),
	.datain_h(tx_en),
	.datain_l(tx_er),
	.dataout(tx_ctr));


ddr_in	b2v_inst21(
	.inclock(rxclk),
	.datain(data_in),
	.dataout_h(data[3:0]),
	.dataout_l(data[7:4]));


ddr_in_1	b2v_inst23(
	.inclock(rxclk),
	.datain(rx_ctr),
	.dataout_h(rxer),
	.dataout_l(rxdv));

assign	gmii_data_in = data;
assign	tx = data_out;

endmodule
