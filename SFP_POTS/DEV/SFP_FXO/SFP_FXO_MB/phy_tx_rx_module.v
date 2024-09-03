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
// CREATED		"Fri Mar 05 12:49:45 2021"

module phy_tx_rx_module(
	RX_CTRL,
	RX_CLK,
	tx_clk,
	tx_en,
	tx_er,
	clear,
	led1_mii_rxer,
	speed,
	gmii_tx_data,
	mii_tx_data,
	RGMII_IN,
	rxdv,
	rxer,
	mii_txer,
	tx_ctr,
	RGMII_OUT,
	rxdata
);


input wire	RX_CTRL;
input wire	RX_CLK;
input wire	tx_clk;
input wire	tx_en;
input wire	tx_er;
input wire	clear;
input wire	led1_mii_rxer;
input wire	speed;
input wire	[7:0] gmii_tx_data;
input wire	[3:0] mii_tx_data;
input wire	[3:0] RGMII_IN;
output wire	rxdv;
output wire	rxer;
output wire	mii_txer;
output wire	tx_ctr;
output wire	[3:0] RGMII_OUT;
output wire	[7:0] rxdata;

wire	[3:0] rgmii_phy_tx_data_;
wire	[7:0] rgmii_rx_data;
wire	rgmii_tx_ctr;
wire	rxer_ALTERA_SYNTHESIZED;
wire	SYNTHESIZED_WIRE_0;
wire	SYNTHESIZED_WIRE_1;
wire	[7:0] SYNTHESIZED_WIRE_2;

assign	mii_txer = tx_er;




phy_mii_rx_module	b2v_inst(
	.rxclk_i(RX_CLK),
	.rxdv_i(RX_CTRL),
	.rxd_i(RGMII_IN),
	.rxd_ready_o(SYNTHESIZED_WIRE_1),
	
	.rxd_buffer(SYNTHESIZED_WIRE_2));


rgmii_gmii	b2v_inst10(
	.aclr(clear),
	.rx_ctr(RX_CTRL),
	.rxclk(RX_CLK),
	.tx_clk(tx_clk),
	.tx_en(tx_en),
	.tx_er(tx_er),
	.data_in(RGMII_IN),
	.data_out(gmii_tx_data),
	.rxdv(SYNTHESIZED_WIRE_0),
	.rxer(rxer_ALTERA_SYNTHESIZED),
	.tx_ctr(rgmii_tx_ctr),
	.gmii_data_in(rgmii_rx_data),
	.tophy_data(rgmii_phy_tx_data_));


phy_mux_interface	b2v_inst5(
	.select(speed),
	.rgmii_tx_ctr(rgmii_tx_ctr),
	.mii_tx_en(tx_en),
	.gmii_rxdv(SYNTHESIZED_WIRE_0),
	.mii_rx_ready(SYNTHESIZED_WIRE_1),
	.gmii_rxer(rxer_ALTERA_SYNTHESIZED),
	.mii_er(led1_mii_rxer),
	.mii_rx_data(SYNTHESIZED_WIRE_2),
	.mii_tx_data(mii_tx_data),
	.rgmii_rx_data(rgmii_rx_data),
	.rgmii_tx_data(rgmii_phy_tx_data_),
	.tx_ctr(tx_ctr),
	.rxdv(rxdv),
	.rxer(rxer_ALTERA_SYNTHESIZED),
	.rx_data(rxdata),
	.tx_data(RGMII_OUT));

assign	rxer = rxer_ALTERA_SYNTHESIZED;

endmodule
