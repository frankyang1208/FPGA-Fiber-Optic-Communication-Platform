// Copyright (C) 2018  Intel Corporation. All rights reserved.
// Your use of Intel Corporation's design tools, logic functions 
// and other software and tools, and its AMPP partner logic 
// functions, and any output files from any of the foregoing 
// (including device programming or simulation files), and any 
// associated documentation or information are expressly subject 
// to the terms and conditions of the Intel Program License 
// Subscription Agreement, the Intel Quartus Prime License Agreement,
// the Intel FPGA IP License Agreement, or other applicable license
// agreement, including, without limitation, that your use is for
// the sole purpose of programming logic devices manufactured by
// Intel and sold by Intel or its authorized distributors.  Please
// refer to the applicable agreement for further details.

// PROGRAM		"Quartus Prime"
// VERSION		"Version 18.0.0 Build 614 04/24/2018 SJ Standard Edition"
// CREATED		"Fri Apr 23 14:03:33 2021"

module udp_send(
	rst,
	tx_data_clk,
	tx_output_clk,
	spi_rdy,
	pick_data_clk,
	board,
	data,
	input_status,
	ctl,
	test,
	spi_rd_req,
	rgmii
);


input wire	rst;
input wire	tx_data_clk;
input wire	tx_output_clk;
input wire	spi_rdy;
input wire	pick_data_clk;
input wire	[3:0] board;
input wire	[63:0] data;
input wire	[7:0] input_status;
output wire	ctl;
output wire	test;
output wire	spi_rd_req;
output wire	[3:0] rgmii;

wire	[7:0] appdataout;
wire	t;
wire	tx_en;
wire	SYNTHESIZED_WIRE_0;
wire	SYNTHESIZED_WIRE_1;
wire	[175:0] SYNTHESIZED_WIRE_2;
wire	SYNTHESIZED_WIRE_3;
wire	SYNTHESIZED_WIRE_4;
wire	SYNTHESIZED_WIRE_5;
wire	[175:0] SYNTHESIZED_WIRE_6;
wire	SYNTHESIZED_WIRE_10;
wire	SYNTHESIZED_WIRE_9;





fifo_tx	b2v_inst(
	.rdclk(tx_data_clk),
	.rdreq(SYNTHESIZED_WIRE_0),
	.wrclk(pick_data_clk),
	.wrreq(SYNTHESIZED_WIRE_1),
	.data(SYNTHESIZED_WIRE_2),
	.rdempty(SYNTHESIZED_WIRE_3),
	.wrfull(SYNTHESIZED_WIRE_4),
	.q(SYNTHESIZED_WIRE_6));

assign	SYNTHESIZED_WIRE_5 =  ~SYNTHESIZED_WIRE_3;


collect_app_data	b2v_inst14(
	.clk(pick_data_clk),
	.spi_rdy(spi_rdy),
	.gmii_full(SYNTHESIZED_WIRE_4),
	.board(board),
	.data(data),
	.dataio(input_status),
	.spi_rd_req(spi_rd_req),
	.gmii_wrreq(SYNTHESIZED_WIRE_1),
	.dataout(SYNTHESIZED_WIRE_2));
	defparam	b2v_inst14.st_collect = 2'b01;
	defparam	b2v_inst14.st_req = 2'b00;


ipsend	b2v_inst17(
	.rst(rst),
	.clk(tx_data_clk),
	.ready(SYNTHESIZED_WIRE_5),
	.datain(SYNTHESIZED_WIRE_6),
	.txen(tx_en),
	.txer(SYNTHESIZED_WIRE_9),
	.test(t),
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
	.outclock(tx_output_clk),
	.aclr(SYNTHESIZED_WIRE_10),
	.datain_h(appdataout[3:0]),
	.datain_l(appdataout[7:4]),
	.dataout(rgmii));


ddr_out_1	b2v_inst3(
	.outclock(tx_output_clk),
	.aclr(SYNTHESIZED_WIRE_10),
	.datain_h(tx_en),
	.datain_l(SYNTHESIZED_WIRE_9),
	.dataout(ctl));

assign	SYNTHESIZED_WIRE_10 =  ~rst;

assign	test = t;

endmodule
