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
// CREATED		"Fri Nov 17 12:24:49 2023"

module baudrate_clks(
	clk100m,
	empty,
	rst_n,
	ratedata,
	req,
	txClk,
	rxClk
);


input wire	clk100m;
input wire	empty;
input wire	rst_n;
input wire	[4:0] ratedata;
output wire	req;
output wire	txClk;
output wire	rxClk;

wire	[4:0] data;
wire	rxClk_115k;
wire	rxClk_230k;
wire	rxClk_2400;
wire	rxClk_4800;
wire	rxClk_600;
wire	txClk_115k;
wire	txClk_230k;
wire	txClk_2400;
wire	txClk_4800;
wire	txClk_600;
wire	SYNTHESIZED_WIRE_0;
wire	SYNTHESIZED_WIRE_1;
wire	SYNTHESIZED_WIRE_2;
wire	SYNTHESIZED_WIRE_3;
wire	SYNTHESIZED_WIRE_4;
wire	SYNTHESIZED_WIRE_5;
wire	SYNTHESIZED_WIRE_6;
wire	SYNTHESIZED_WIRE_7;
wire	SYNTHESIZED_WIRE_8;
wire	SYNTHESIZED_WIRE_9;





BaudRateGenerator_1200	b2v_inst(
	.clk(clk100m),
	.rxClk(SYNTHESIZED_WIRE_0),
	.txClk(SYNTHESIZED_WIRE_1));
	defparam	b2v_inst.BAUD_RATE = 1200;
	defparam	b2v_inst.CLOCK_RATE = 100000000;


switch_baudrate_clk	b2v_inst110(
	.rst_n(rst_n),
	.clk(clk100m),
	.empty(empty),
	.rxclk_600(rxClk_600),
	.txclk_600(txClk_600),
	.rxclk_1200(SYNTHESIZED_WIRE_0),
	.txclk_1200(SYNTHESIZED_WIRE_1),
	.rxclk_2400(rxClk_2400),
	.txclk_2400(txClk_2400),
	.rxclk_4800(rxClk_4800),
	.txclk_4800(txClk_4800),
	.rxclk_9600(SYNTHESIZED_WIRE_2),
	.txclk_9600(SYNTHESIZED_WIRE_3),
	.rxclk_19k(SYNTHESIZED_WIRE_4),
	.txclk_19k(SYNTHESIZED_WIRE_5),
	.rxclk_38k(SYNTHESIZED_WIRE_6),
	.txclk_38k(SYNTHESIZED_WIRE_7),
	.rxclk_56k(SYNTHESIZED_WIRE_8),
	.txclk_56k(SYNTHESIZED_WIRE_9),
	.rxclk_115k(rxClk_115k),
	.txclk_115k(txClk_115k),
	.rxclk_230k(rxClk_230k),
	.txclk_230k(txClk_230k),
	.data(data),
	.rxclk(rxClk),
	.txclk(txClk),
	.rd_req(req));


BaudRateGenerator	b2v_inst24(
	.clk(clk100m),
	.rxClk(rxClk_600),
	.txClk(txClk_600));
	defparam	b2v_inst24.BAUD_RATE = 600;
	defparam	b2v_inst24.CLOCK_RATE = 100000000;


BaudRateGenerator	b2v_inst32(
	.clk(clk100m),
	.rxClk(rxClk_2400),
	.txClk(txClk_2400));
	defparam	b2v_inst32.BAUD_RATE = 2400;
	defparam	b2v_inst32.CLOCK_RATE = 100000000;


BaudRateGenerator	b2v_inst38(
	.clk(clk100m),
	.rxClk(rxClk_4800),
	.txClk(txClk_4800));
	defparam	b2v_inst38.BAUD_RATE = 4800;
	defparam	b2v_inst38.CLOCK_RATE = 100000000;


BaudRateGenerator	b2v_inst39(
	.clk(clk100m),
	.rxClk(SYNTHESIZED_WIRE_2),
	.txClk(SYNTHESIZED_WIRE_3));
	defparam	b2v_inst39.BAUD_RATE = 9600;
	defparam	b2v_inst39.CLOCK_RATE = 100000000;


BaudRateGenerator	b2v_inst41(
	.clk(clk100m),
	.rxClk(SYNTHESIZED_WIRE_4),
	.txClk(SYNTHESIZED_WIRE_5));
	defparam	b2v_inst41.BAUD_RATE = 19200;
	defparam	b2v_inst41.CLOCK_RATE = 100000000;


BaudRateGenerator	b2v_inst42(
	.clk(clk100m),
	.rxClk(SYNTHESIZED_WIRE_6),
	.txClk(SYNTHESIZED_WIRE_7));
	defparam	b2v_inst42.BAUD_RATE = 38400;
	defparam	b2v_inst42.CLOCK_RATE = 100000000;


BaudRateGenerator	b2v_inst43(
	.clk(clk100m),
	.rxClk(SYNTHESIZED_WIRE_8),
	.txClk(SYNTHESIZED_WIRE_9));
	defparam	b2v_inst43.BAUD_RATE = 56000;
	defparam	b2v_inst43.CLOCK_RATE = 100000000;


BaudRateGenerator	b2v_inst44(
	.clk(clk100m),
	.rxClk(rxClk_115k),
	.txClk(txClk_115k));
	defparam	b2v_inst44.BAUD_RATE = 115200;
	defparam	b2v_inst44.CLOCK_RATE = 100000000;


BaudRateGenerator	b2v_inst45(
	.clk(clk100m),
	.rxClk(rxClk_230k),
	.txClk(txClk_230k));
	defparam	b2v_inst45.BAUD_RATE = 230400;
	defparam	b2v_inst45.CLOCK_RATE = 100000000;

assign	data = ratedata;

endmodule
