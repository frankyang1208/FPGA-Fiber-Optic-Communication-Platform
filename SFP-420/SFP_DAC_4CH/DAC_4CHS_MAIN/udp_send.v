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
// CREATED		"Wed Feb 14 13:37:40 2024"

module udp_send(
	rst,
	tx_data_clk,
	line_empty,
	line_data,
	ctl,
	tp,
	rgmii_tx_clk,
	rd_req,
	rgmii
);


input wire	rst;
input wire	tx_data_clk;
input wire	line_empty;
input wire	[175:0] line_data;
output wire	ctl;
output wire	tp;
output wire	rgmii_tx_clk;
output wire	rd_req;
output wire	[3:0] rgmii;

wire	[7:0] appdataout;
wire	[31:0] crc_next;
wire	crcen;
wire	crcre;
wire	tx_en;
wire	SYNTHESIZED_WIRE_7;
wire	SYNTHESIZED_WIRE_1;
wire	SYNTHESIZED_WIRE_2;
wire	[31:0] SYNTHESIZED_WIRE_3;
wire	SYNTHESIZED_WIRE_6;

assign	SYNTHESIZED_WIRE_1 = 1;
assign	SYNTHESIZED_WIRE_2 = 0;




crc	b2v_inst(
	.Clk(tx_data_clk),
	.Reset(crcre),
	.Enable(crcen),
	.Data_in(appdataout),
	.Crc(SYNTHESIZED_WIRE_3)
	);


ddr_out_1	b2v_inst1(
	.outclock(tx_data_clk),
	.aclr(SYNTHESIZED_WIRE_7),
	.datain_h(SYNTHESIZED_WIRE_1),
	.datain_l(SYNTHESIZED_WIRE_2),
	.dataout(rgmii_tx_clk));


ipsend	b2v_inst17(
	.rst_n(rst),
	.clk(tx_data_clk),
	.empty(line_empty),
	.crc(SYNTHESIZED_WIRE_3),
	.datain(line_data),
	.txen(tx_en),
	.txer(SYNTHESIZED_WIRE_6),
	.crcen(crcen),
	.crcre(crcre),
	.rd_req(rd_req),
	.tp(tp),
	.dataout(appdataout));


ddr_out	b2v_inst2(
	.outclock(tx_data_clk),
	.aclr(SYNTHESIZED_WIRE_7),
	.datain_h(appdataout[3:0]),
	.datain_l(appdataout[7:4]),
	.dataout(rgmii));


ddr_out_1	b2v_inst3(
	.outclock(tx_data_clk),
	.aclr(SYNTHESIZED_WIRE_7),
	.datain_h(tx_en),
	.datain_l(SYNTHESIZED_WIRE_6),
	.dataout(ctl));

assign	SYNTHESIZED_WIRE_7 =  ~rst;




endmodule
