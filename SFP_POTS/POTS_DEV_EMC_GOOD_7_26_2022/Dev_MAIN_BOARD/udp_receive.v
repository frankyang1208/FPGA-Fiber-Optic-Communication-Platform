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
// CREATED		"Mon Jun 13 12:16:00 2022"

module udp_receive(
	rxctrl,
	rxclk,
	clk_rd,
	fifo_full,
	board,
	rx_data,
	valid,
	test,
	head,
	dv,
	datat,
	app_data,
	io_data,
	rxdata,
	sender
);


input wire	rxctrl;
input wire	rxclk;
input wire	clk_rd;
input wire	fifo_full;
input wire	[3:0] board;
input wire	[3:0] rx_data;
output wire	valid;
output wire	test;
output wire	head;
output wire	dv;
output wire	datat;
output wire	[63:0] app_data;
output wire	[7:0] io_data;
output wire	[7:0] rxdata;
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
	.board(board),
	.datain(data),
	.fifo_wr_req(valid),
	.headdone(head),
	.test(test),
	.data_app(app_data),
	.io_data(io_data),
	.rxdata(rxdata),
	.sender(sender));
	defparam	b2v_inst.get_app_data = 4'b0011;
	defparam	b2v_inst.idle = 4'b0000;
	defparam	b2v_inst.rx_data = 4'b0111;
	defparam	b2v_inst.rx_finish = 4'b1000;
	defparam	b2v_inst.rx_IP_layer = 4'b0101;
	defparam	b2v_inst.rx_IP_Protocol = 4'b0100;
	defparam	b2v_inst.rx_UDP_layer = 4'b0110;
	defparam	b2v_inst.six_55 = 4'b0001;
	defparam	b2v_inst.spd_d5 = 4'b0010;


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
