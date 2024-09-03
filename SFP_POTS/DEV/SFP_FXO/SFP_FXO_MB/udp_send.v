// Copyright (C) 2020  Intel Corporation. All rights reserved.
// Your use of Intel Corporation's design tools, logic functions 
// and other software and tools, and any partner logic 
// functions, and any output files from any of the foregoing 
// (including device programming or simulation files), and any 
// associated documentation or information are expressly subject 
// to the terms and conditions of the Intel Program License 
// Subscription Agreement, the Intel Quartus Prime License Agreement,
// the Intel FPGA IP License Agreement, or other applicable license
// agreement, including, without limitation, that your use is for
// the sole purpose of programming logic devices manufactured by
// Intel and sold by Intel or its authorized distributors.  Please
// refer to the applicable agreement for further details, at
// https://fpgasoftware.intel.com/eula.

// PROGRAM		"Quartus Prime"
// VERSION		"Version 20.1.0 Build 711 06/05/2020 SJ Standard Edition"
// CREATED		"Mon Jun 10 08:54:29 2024"

module udp_send(
	rst,
	tx_data_clk,
	wrreq,
	wrclk,
	eth,
	ctl,
	rgmii_tx_clk,
	fifo_full,
	rgmii
);


input wire	rst;
input wire	tx_data_clk;
input wire	wrreq;
input wire	wrclk;
input wire	[175:0] eth;
output wire	ctl;
output wire	rgmii_tx_clk;
output wire	fifo_full;
output wire	[3:0] rgmii;

wire	[7:0] appdataout;
wire	t;
wire	tx_en;
wire	SYNTHESIZED_WIRE_0;
wire	SYNTHESIZED_WIRE_1;
wire	SYNTHESIZED_WIRE_2;
wire	[175:0] SYNTHESIZED_WIRE_3;
wire	SYNTHESIZED_WIRE_10;
wire	SYNTHESIZED_WIRE_6;
wire	SYNTHESIZED_WIRE_8;
wire	SYNTHESIZED_WIRE_9;

assign	SYNTHESIZED_WIRE_8 = 1;
assign	SYNTHESIZED_WIRE_9 = 0;




fifo_tx	b2v_inst(
	.rdclk(tx_data_clk),
	.rdreq(SYNTHESIZED_WIRE_0),
	.wrclk(wrclk),
	.wrreq(wrreq),
	.data(eth),
	.rdempty(SYNTHESIZED_WIRE_1),
	.wrfull(fifo_full),
	.q(SYNTHESIZED_WIRE_3));

assign	SYNTHESIZED_WIRE_2 =  ~SYNTHESIZED_WIRE_1;


ipsend	b2v_inst17(
	.rst(rst),
	.clk(tx_data_clk),
	.ready(SYNTHESIZED_WIRE_2),
	.datain(SYNTHESIZED_WIRE_3),
	.txen(tx_en),
	.txer(SYNTHESIZED_WIRE_6),
	
	.req(SYNTHESIZED_WIRE_0),
	.dataout(appdataout));
	defparam	b2v_inst17.idle = 4'b0000;
	defparam	b2v_inst17.make = 4'b0010;
	defparam	b2v_inst17.send55 = 4'b0011;
	defparam	b2v_inst17.sendcrc = 4'b0111;
	defparam	b2v_inst17.senddata = 4'b0110;
	defparam	b2v_inst17.sendheader = 4'b0101;
	defparam	b2v_inst17.sendmac = 4'b0100;
	defparam	b2v_inst17.start = 4'b0001;


ddr_out	b2v_inst2(
	.outclock(tx_data_clk),
	.aclr(SYNTHESIZED_WIRE_10),
	.datain_h(appdataout[3:0]),
	.datain_l(appdataout[7:4]),
	.dataout(rgmii));


ddr_out_1	b2v_inst3(
	.outclock(tx_data_clk),
	.aclr(SYNTHESIZED_WIRE_10),
	.datain_h(tx_en),
	.datain_l(SYNTHESIZED_WIRE_6),
	.dataout(ctl));

assign	SYNTHESIZED_WIRE_10 =  ~rst;


ddr_out_1	b2v_inst5(
	.outclock(tx_data_clk),
	.aclr(SYNTHESIZED_WIRE_10),
	.datain_h(SYNTHESIZED_WIRE_8),
	.datain_l(SYNTHESIZED_WIRE_9),
	.dataout(rgmii_tx_clk));




endmodule
