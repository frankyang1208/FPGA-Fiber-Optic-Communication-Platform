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
// CREATED		"Wed Nov 22 11:05:57 2023"

module udp_send(
	rst,
	tx_data_clk,
	tx_output_clk,
	wr_clk,
	wr_req,
	polling,
	uart_fifo_empty,
	line_status,
	bits_valid,
	bits_per_pulse,
	eth_data,
	uart_fifo_data,
	ctl,
	fifo_full,
	uart_rd_req,
	uart_fifo_clr,
	tp,
	rgmii
);


input wire	rst;
input wire	tx_data_clk;
input wire	tx_output_clk;
input wire	wr_clk;
input wire	wr_req;
input wire	polling;
input wire	uart_fifo_empty;
input wire	line_status;
input wire	bits_valid;
input wire	[31:0] bits_per_pulse;
input wire	[47:0] eth_data;
input wire	[7:0] uart_fifo_data;
output wire	ctl;
output wire	fifo_full;
output wire	uart_rd_req;
output wire	uart_fifo_clr;
output wire	tp;
output wire	[3:0] rgmii;

wire	[7:0] appdataout;
wire	tx_en;
wire	SYNTHESIZED_WIRE_0;
wire	SYNTHESIZED_WIRE_1;
wire	SYNTHESIZED_WIRE_7;
wire	SYNTHESIZED_WIRE_4;
wire	SYNTHESIZED_WIRE_5;
wire	[47:0] SYNTHESIZED_WIRE_6;





fifo_udp	b2v_inst(
	.rdclk(tx_data_clk),
	.rdreq(SYNTHESIZED_WIRE_0),
	.wrclk(wr_clk),
	.wrreq(wr_req),
	.data(eth_data),
	.rdempty(SYNTHESIZED_WIRE_1),
	.wrfull(fifo_full),
	.q(SYNTHESIZED_WIRE_6));

assign	SYNTHESIZED_WIRE_5 =  ~SYNTHESIZED_WIRE_1;


ddr_out	b2v_inst2(
	.outclock(tx_output_clk),
	.aclr(SYNTHESIZED_WIRE_7),
	.datain_h(appdataout[3:0]),
	.datain_l(appdataout[7:4]),
	.dataout(rgmii));


ddr_out_1	b2v_inst3(
	.outclock(tx_output_clk),
	.aclr(SYNTHESIZED_WIRE_7),
	.datain_h(tx_en),
	.datain_l(SYNTHESIZED_WIRE_4),
	.dataout(ctl));

assign	SYNTHESIZED_WIRE_7 =  ~rst;


ipsend_ring	b2v_inst5(
	.polling(polling),
	.rst(rst),
	.clk(tx_data_clk),
	.ready(SYNTHESIZED_WIRE_5),
	.uart_line_status(line_status),
	.uart_fifo_empty(uart_fifo_empty),
	.bits_valid(bits_valid),
	.bits_data(bits_per_pulse),
	.datain(SYNTHESIZED_WIRE_6),
	.i_uart_data(uart_fifo_data),
	.txen(tx_en),
	.txer(SYNTHESIZED_WIRE_4),
	.req(SYNTHESIZED_WIRE_0),
	.uart_fifo_rd_req(uart_rd_req),
	.uart_fifo_clr(uart_fifo_clr),
	.tp(tp),
	.dataout(appdataout));


endmodule
