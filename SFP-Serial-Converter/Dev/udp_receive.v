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
// CREATED		"Mon Jan 29 13:12:17 2024"

module udp_receive(
	rxctrl,
	rxclk,
	rst_n,
	rx_data,
	tp,
	local_wr_req,
	rx_dv,
	rx_er,
	app_data
);


input wire	rxctrl;
input wire	rxclk;
input wire	rst_n;
input wire	[3:0] rx_data;
output wire	tp;
output wire	local_wr_req;
output wire	rx_dv;
output wire	rx_er;
output wire	[23:0] app_data;

wire	[7:0] data;
wire	rx_data_dv;
wire	rx_data_er;





ipreceive	b2v_inst(
	.i_rst_n(rst_n),
	.clk(rxclk),
	.rx_dv(rx_data_dv),
	.rx_err(rx_data_er),
	.datain(data),
	.fifo_wr_req(local_wr_req),
	.tp(tp),
	.data_app(app_data));


ddr_in	b2v_inst1(
	.inclock(rxclk),
	.datain(rx_data),
	.dataout_h(data[7:4]),
	.dataout_l(data[3:0]));


ddr_in_1	b2v_inst2(
	.inclock(rxclk),
	.datain(rxctrl),
	.dataout_h(rx_data_dv),
	.dataout_l(rx_data_er));

assign	rx_dv = rx_data_dv;
assign	rx_er = rx_data_er;

endmodule
