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
// CREATED		"Tue Apr 20 14:25:48 2021"

module module_slave(
	clk,
	sclk,
	mosi,
	ssel,
	fifo_wr_req,
	rx_data_req,
	fifo_wr_data,
	rx_rdy,
	miso,
	fifo_rx_data
);


input wire	clk;
input wire	sclk;
input wire	mosi;
input wire	ssel;
input wire	fifo_wr_req;
input wire	rx_data_req;
input wire	[39:0] fifo_wr_data;
output wire	rx_rdy;
output wire	miso;
output wire	[39:0] fifo_rx_data;

wire	SYNTHESIZED_WIRE_0;
wire	[39:0] SYNTHESIZED_WIRE_1;
wire	SYNTHESIZED_WIRE_2;
wire	SYNTHESIZED_WIRE_3;
wire	SYNTHESIZED_WIRE_4;
wire	SYNTHESIZED_WIRE_5;
wire	[39:0] SYNTHESIZED_WIRE_6;





SPI_slave	b2v_inst(
	.clk(clk),
	.SCK(sclk),
	.MOSI(mosi),
	.SSEL(ssel),
	.fifo_rdy(SYNTHESIZED_WIRE_0),
	.fifo_data(SYNTHESIZED_WIRE_1),
	.MISO(miso),
	.fifo_rd_req(SYNTHESIZED_WIRE_2),
	.fifo_wr_req(SYNTHESIZED_WIRE_5),
	.recv_data(SYNTHESIZED_WIRE_6));


fifo_slave_1	b2v_inst1(
	.wrreq(fifo_wr_req),
	.wrclk(clk),
	.rdreq(SYNTHESIZED_WIRE_2),
	.rdclk(clk),
	.data(fifo_wr_data),
	
	.rdempty(SYNTHESIZED_WIRE_3),
	.q(SYNTHESIZED_WIRE_1));

assign	SYNTHESIZED_WIRE_0 =  ~SYNTHESIZED_WIRE_3;

assign	rx_rdy =  ~SYNTHESIZED_WIRE_4;


fifo_rx	b2v_inst60(
	.wrreq(SYNTHESIZED_WIRE_5),
	.wrclk(clk),
	.rdreq(rx_data_req),
	.rdclk(clk),
	.data(SYNTHESIZED_WIRE_6),
	
	.rdempty(SYNTHESIZED_WIRE_4),
	.q(fifo_rx_data));


endmodule
