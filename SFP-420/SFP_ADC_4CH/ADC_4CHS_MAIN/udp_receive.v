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
// CREATED		"Wed Feb 14 14:08:53 2024"

module udp_receive(
	rxctrl,
	rxclk,
	rst_n,
	rx_data,
	dv,
	wrreq,
	app_data,
	sender
);


input wire	rxctrl;
input wire	rxclk;
input wire	rst_n;
input wire	[3:0] rx_data;
output wire	dv;
output wire	wrreq;
output wire	[39:0] app_data;
output wire	[3:0] sender;

wire	[7:0] data;
wire	rx_data_dv;
wire	[0:0] SYNTHESIZED_WIRE_0;





ipreceive	b2v_inst(
	.i_rst_n(rst_n),
	.clk(rxclk),
	.rx_dv(rx_data_dv),
	.rx_err(SYNTHESIZED_WIRE_0),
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
	.dataout_l(SYNTHESIZED_WIRE_0));

assign	dv = rx_data_dv;

endmodule
