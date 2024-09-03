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
// CREATED		"Mon Mar 22 11:32:52 2021"

module rgmii_mii(
	tx_en,
	txclk,
	data_out,
	tx_ctr,
	RGMII
);


input wire	tx_en;
input wire	txclk;
input wire	[3:0] data_out;
output wire	tx_ctr;
output wire	[3:0] RGMII;






ddr_out	b2v_inst(
	.outclock(txclk),
	
	.datain_l(data_out),
	.dataout(RGMII));


ddr_out_1	b2v_inst2(
	.outclock(txclk),
	.datain_h(tx_en),
	
	.dataout(tx_ctr));


endmodule
