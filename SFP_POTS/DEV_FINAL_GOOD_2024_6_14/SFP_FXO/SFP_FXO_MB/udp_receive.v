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
// CREATED		"Fri Aug 04 10:55:07 2023"

module udp_receive(
	rxctrl,
	rxclk,
	clk_rd,
	fifo_full,
	rx_data,
	dv,
	datat,
	wrreq,
	app_data,
	sender
);


input wire	rxctrl;
input wire	rxclk;
input wire	clk_rd;
input wire	fifo_full;
input wire	[3:0] rx_data;
output wire	dv;
output wire	datat;
output wire	wrreq;
output wire	[39:0] app_data;
output wire	[3:0] sender;

wire	[7:0] data;
wire	rx_data_dv;
wire	SYNTHESIZED_WIRE_0;
wire	[0:0] SYNTHESIZED_WIRE_1;
wire	SYNTHESIZED_WIRE_2;





ipreceive	b2v_inst(
	.clk(SYNTHESIZED_WIRE_0),
	.rx_dv(rx_data_dv),
	.rx_err(SYNTHESIZED_WIRE_1),
	.fifo_full(fifo_full),
	.datain(data),
	.fifo_wr_req(wrreq),
	.data_app(app_data),
	.sender(sender));


ddr_in	b2v_inst1(
	.inclock(rxclk),
	.datain(rx_data),
	.dataout_h(data[7:4]),
	.dataout_l(data[3:0]));


ddr_in_1	b2v_inst2(
	.inclock(rxclk),
	.datain(rxctrl),
	.dataout_h(rx_data_dv),
	.dataout_l(SYNTHESIZED_WIRE_1));


lcell	b2v_inst4(
	.in(clk_rd),
	.out(SYNTHESIZED_WIRE_2));


lcell	b2v_inst5(
	.in(SYNTHESIZED_WIRE_2),
	.out(SYNTHESIZED_WIRE_0));

assign	dv = rx_data_dv;
assign	datat = data[0];

endmodule
