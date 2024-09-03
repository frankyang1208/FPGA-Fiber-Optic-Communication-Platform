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
// CREATED		"Mon Mar 08 08:45:52 2021"

module phy_init(
	clk,
	rst,
	copper,
	mdc,
	mdio,
	link_status,
	init_done,
	test_data
);


input wire	clk;
input wire	rst;
input wire	copper;
output wire	mdc;
output wire	mdio;
output wire	link_status;
output wire	init_done;
output wire	[7:0] test_data;

wire	SYNTHESIZED_WIRE_0;
wire	[1:0] SYNTHESIZED_WIRE_1;
wire	[4:0] SYNTHESIZED_WIRE_2;
wire	[4:0] SYNTHESIZED_WIRE_3;
wire	[1:0] SYNTHESIZED_WIRE_4;
wire	[1:0] SYNTHESIZED_WIRE_5;
wire	[15:0] SYNTHESIZED_WIRE_6;
wire	SYNTHESIZED_WIRE_7;
wire	[15:0] SYNTHESIZED_WIRE_8;
wire	SYNTHESIZED_WIRE_9;
wire	SYNTHESIZED_WIRE_10;
wire	SYNTHESIZED_WIRE_11;

assign	init_done = SYNTHESIZED_WIRE_11;




MDIO_CONTROL	b2v_inst(
	.clk(clk),
	.reset(rst),
	.enable(SYNTHESIZED_WIRE_0),
	.mdio(mdio),
	.op(SYNTHESIZED_WIRE_1),
	.phyad(SYNTHESIZED_WIRE_2),
	.regad(SYNTHESIZED_WIRE_3),
	.st(SYNTHESIZED_WIRE_4),
	.ta(SYNTHESIZED_WIRE_5),
	.wr_data(SYNTHESIZED_WIRE_6),
	.mdc(SYNTHESIZED_WIRE_9),
	.done(SYNTHESIZED_WIRE_7),
	
	.rd_data(SYNTHESIZED_WIRE_8));
	defparam	b2v_inst.idle = 3'b000;
	defparam	b2v_inst.pre_st = 3'b001;
	defparam	b2v_inst.st_op_addr = 3'b010;
	defparam	b2v_inst.st_rd_data = 3'b100;
	defparam	b2v_inst.st_wr_data = 3'b011;


dp83869hm_init	b2v_inst1(
	.clk(clk),
	.reset(rst),
	.busy(SYNTHESIZED_WIRE_7),
	.copper(copper),
	.rd_data(SYNTHESIZED_WIRE_8),
	.enable(SYNTHESIZED_WIRE_0),
	.link(link_status),
	.done(SYNTHESIZED_WIRE_11),
	.op(SYNTHESIZED_WIRE_1),
	.phyad(SYNTHESIZED_WIRE_2),
	.regad(SYNTHESIZED_WIRE_3),
	.st(SYNTHESIZED_WIRE_4),
	.ta(SYNTHESIZED_WIRE_5),
	.test_data(test_data),
	.wr_data(SYNTHESIZED_WIRE_6));
	defparam	b2v_inst1.copper_eth_link = 1;
	defparam	b2v_inst1.fiber_link = 2;
	defparam	b2v_inst1.init_done = 2'b11;
	defparam	b2v_inst1.mii_2_100base_x_mode = 0;
	defparam	b2v_inst1.mii_2_copper_eth_mode = 0;
	defparam	b2v_inst1.operate_mdio = 2'b00;
	defparam	b2v_inst1.rgmii_2_1000base_x_mode = 0;
	defparam	b2v_inst1.rgmii_2_copper_eth_mode = 0;
	defparam	b2v_inst1.set_rgmii_ctrl = 3;
	defparam	b2v_inst1.wait_mdio_done = 2'b01;
	defparam	b2v_inst1.wait_second = 4;

assign	mdc = SYNTHESIZED_WIRE_10 ? SYNTHESIZED_WIRE_9 : 1'bz;

assign	SYNTHESIZED_WIRE_10 =  ~SYNTHESIZED_WIRE_11;


endmodule
