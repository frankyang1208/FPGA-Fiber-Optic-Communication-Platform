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
// CREATED		"Tue Dec 19 13:26:14 2023"

module sfp_top(
	CLOCK,
	RX_CTRL,
	RX_CLK,
	TX232,
	INPUT2W,
	INPUT4W,
	MASTER_SLAVE,
	NORMAL_RING,
	SWITCH24,
	SWITCHPOLL,
	CONNECTION,
	RGMII_IN,
	FIBERLED,
	ALARM,
	RESET_N,
	TX_CLK,
	TX_CTRL,
	TP5,
	TP4,
	TX_LED,
	RX_LED,
	TP6,
	RX232,
	TP7,
	INPUT4W_EN,
	INPUT2W_EN,
	OUTPUT4W_EN,
	OUTPUT2W_EN,
	OUTPUT2W,
	OUTPUT4W,
	RGMII_OUT
);


input wire	CLOCK;
input wire	RX_CTRL;
input wire	RX_CLK;
input wire	TX232;
input wire	INPUT2W;
input wire	INPUT4W;
input wire	MASTER_SLAVE;
input wire	NORMAL_RING;
input wire	SWITCH24;
input wire	SWITCHPOLL;
input wire	CONNECTION;
input wire	[3:0] RGMII_IN;
output wire	FIBERLED;
output wire	ALARM;
output wire	RESET_N;
output wire	TX_CLK;
output wire	TX_CTRL;
output wire	TP5;
output wire	TP4;
output wire	TX_LED;
output wire	RX_LED;
output wire	TP6;
output wire	RX232;
output wire	TP7;
output wire	INPUT4W_EN;
output wire	INPUT2W_EN;
output wire	OUTPUT4W_EN;
output wire	OUTPUT2W_EN;
output wire	OUTPUT2W;
output wire	OUTPUT4W;
output wire	[3:0] RGMII_OUT;

wire	clk100m;
wire	clk2m;
wire	clk4m;
wire	clk_in;
wire	clk_scan;
wire	conn;
wire	empty;
wire	[31:0] eth_bit_per_pulse_data;
wire	eth_bit_per_pulse_empty;
wire	eth_bit_wr;
wire	eth_data;
wire	full;
wire	in_req;
wire	line_data_fifo_rd_req;
wire	local_data_fifo_rd_req;
wire	master_slave_mode;
wire	normal_ring_mode;
wire	out_req;
wire	pick_wr_req;
wire	rd_eth_bit_fifo_req;
wire	rd_serial_bit_fifo_req;
wire	recovery_req;
wire	reset_n_ALTERA_SYNTHESIZED;
wire	rx_data_clk;
wire	rx_dv;
wire	rx_er;
wire	[7:0] rx_id_data;
wire	rx_id_valid;
wire	rx_line_status;
wire	rx_tp;
wire	[31:0] serial_bit_per_pulse_data;
wire	serial_bit_per_pulse_empty;
wire	sig_input_2w;
wire	sig_input_4w;
wire	sw24;
wire	switch_poll;
wire	tp_en;
wire	tp_local_empty;
wire	tp_out_en;
wire	tp_wr_req;
wire	tx_data;
wire	tx_data_clock;
wire	[7:0] tx_id_data;
wire	tx_id_valid;
wire	[255:0] SYNTHESIZED_WIRE_0;
wire	SYNTHESIZED_WIRE_1;
wire	[255:0] SYNTHESIZED_WIRE_2;
wire	SYNTHESIZED_WIRE_15;
wire	[31:0] SYNTHESIZED_WIRE_16;
wire	[31:0] SYNTHESIZED_WIRE_17;
wire	SYNTHESIZED_WIRE_7;
wire	SYNTHESIZED_WIRE_8;
wire	[31:0] SYNTHESIZED_WIRE_9;
wire	[31:0] SYNTHESIZED_WIRE_10;
wire	[255:0] SYNTHESIZED_WIRE_11;
wire	[255:0] SYNTHESIZED_WIRE_12;

assign	TP5 = 0;



assign	tx_data = sig_input_2w & TX232 & TX232 & sig_input_2w & sig_input_4w & sig_input_4w;


uart_fifo	b2v_inst1(
	.rdclk(clk_scan),
	.rdreq(recovery_req),
	.wrclk(rx_data_clk),
	.wrreq(tp_wr_req),
	.data(SYNTHESIZED_WIRE_0),
	.rdempty(empty),
	
	.q(SYNTHESIZED_WIRE_12));


pll_rx	b2v_inst11(
	.inclk0(RX_CLK),
	.c0(rx_data_clk),
	.c1(clk4m)
	
	);

assign	FIBERLED = conn & SYNTHESIZED_WIRE_1;


udp_send	b2v_inst13(
	.rst(reset_n_ALTERA_SYNTHESIZED),
	.tx_data_clk(tx_data_clock),
	
	.local_empty(tp_local_empty),
	.rx_id_valid(rx_id_valid),
	.conn(conn),
	
	.local_data(SYNTHESIZED_WIRE_2),
	.rx_id_data(rx_id_data),
	.ctl(TX_CTRL),
	
	.local_rd_req(local_data_fifo_rd_req),
	
	
	.rgmii_tx_clk(TX_CLK),
	.rgmii(RGMII_OUT)
	);

assign	conn =  ~CONNECTION;


reset	b2v_inst15(
	.clk(clk2m),
	.rst(reset_n_ALTERA_SYNTHESIZED));
	defparam	b2v_inst15.FS_KEEP_RST = 2'b01;
	defparam	b2v_inst15.FS_RESET_START = 2'b00;
	defparam	b2v_inst15.FS_RST_END = 2'b10;


udp_receive	b2v_inst17(
	.rxctrl(RX_CTRL),
	.rxclk(rx_data_clk),
	.rst_n(reset_n_ALTERA_SYNTHESIZED),
	.rx_data(RGMII_IN),
	
	.local_wr_req(tp_wr_req),
	.rx_dv(rx_dv),
	
	.app_data(SYNTHESIZED_WIRE_0));


baud_fifo	b2v_inst18(
	.clock(clk100m),
	.rdreq(in_req),
	.wrreq(SYNTHESIZED_WIRE_15),
	.data(SYNTHESIZED_WIRE_16),
	.empty(SYNTHESIZED_WIRE_7),
	.q(SYNTHESIZED_WIRE_9));


baud_fifo	b2v_inst19(
	.clock(clk100m),
	.rdreq(out_req),
	.wrreq(eth_bit_wr),
	.data(SYNTHESIZED_WIRE_17),
	.empty(SYNTHESIZED_WIRE_8),
	.q(SYNTHESIZED_WIRE_10));


baud_fifo	b2v_inst2(
	.clock(clk100m),
	.rdreq(rd_eth_bit_fifo_req),
	.wrreq(eth_bit_wr),
	.data(SYNTHESIZED_WIRE_17),
	.empty(eth_bit_per_pulse_empty),
	.q(eth_bit_per_pulse_data));


count_min_pulse	b2v_inst20(
	.switch2w4w(sw24),
	.signal(tx_data),
	.clk(clk100m),
	.wr_req(SYNTHESIZED_WIRE_15),
	.min_cnts(SYNTHESIZED_WIRE_16));


pll	b2v_inst21(
	.inclk0(clk_in),
	.c0(tx_data_clock),
	.c1(clk2m),
	.c2(clk_scan),
	.c3(clk100m));


direction_rs485_state_machine	b2v_inst22(
	.in_bitrate_valid(SYNTHESIZED_WIRE_7),
	.out_bitrate_valid(SYNTHESIZED_WIRE_8),
	.sig_2w_line(tx_data),
	.sig_eth_line(eth_data),
	.switch2w4w(sw24),
	.clk(clk100m),
	.in_bitrate_data(SYNTHESIZED_WIRE_9),
	.out_bitrate_data(SYNTHESIZED_WIRE_10),
	.en_output_2w(OUTPUT2W_EN),
	.en_input_2w(tp_en),
	.output_2w(tp_out_en),
	.en_input_4w(INPUT4W_EN),
	.en_output_4w(OUTPUT4W_EN),
	.output_4w(OUTPUT4W),
	.in_bitrate_req(in_req),
	.out_bitrate_req(out_req));


collect_serial_data	b2v_inst28(
	.rst_n(reset_n_ALTERA_SYNTHESIZED),
	.i_serial_bit_per_pulse_empty(serial_bit_per_pulse_empty),
	.i_eth_bit_per_pulse_empty(eth_bit_per_pulse_empty),
	.line_idle(rx_line_status),
	.full(full),
	.tx_serial(tx_data),
	.scan_clk(clk_scan),
	.clk100m(clk100m),
	.i_eth_bit_data(eth_bit_per_pulse_data),
	.i_serial_bit_data(serial_bit_per_pulse_data),
	.o_rd_serial_bit_fifo_req(rd_serial_bit_fifo_req),
	.o_rd_eth_bit_fifo_req(rd_eth_bit_fifo_req),
	
	.wrreq(pick_wr_req),
	
	.eth_data(SYNTHESIZED_WIRE_11));


fifo_udp	b2v_inst29(
	.rdclk(tx_data_clock),
	.rdreq(local_data_fifo_rd_req),
	.wrclk(clk_scan),
	.wrreq(pick_wr_req),
	.data(SYNTHESIZED_WIRE_11),
	.rdempty(tp_local_empty),
	.wrfull(full),
	.q(SYNTHESIZED_WIRE_2));


recover_serial_data_1	b2v_inst3(
	.rst_n(reset_n_ALTERA_SYNTHESIZED),
	.clk(clk_scan),
	.empty(empty),
	.appdata(SYNTHESIZED_WIRE_12),
	.rx232(eth_data),
	.req(recovery_req));


baud_fifo	b2v_inst32(
	.clock(clk100m),
	.rdreq(rd_serial_bit_fifo_req),
	.wrreq(SYNTHESIZED_WIRE_15),
	.data(SYNTHESIZED_WIRE_16),
	.empty(serial_bit_per_pulse_empty),
	.q(serial_bit_per_pulse_data));


led	b2v_inst34(
	.sig(tx_data),
	.clk(clk4m),
	.o_led(TX_LED));


led	b2v_inst36(
	.sig(eth_data),
	.clk(clk4m),
	.o_led(RX_LED));



count_min_pulse	b2v_inst6(
	.switch2w4w(sw24),
	.signal(eth_data),
	.clk(clk100m),
	.wr_req(eth_bit_wr),
	.min_cnts(SYNTHESIZED_WIRE_17));


div_flash	b2v_inst7(
	.clk(clk2m),
	.div(SYNTHESIZED_WIRE_1));

assign	clk_in = CLOCK;
assign	ALARM = conn;
assign	RESET_N = reset_n_ALTERA_SYNTHESIZED;
assign	sw24 = SWITCH24;
assign	sig_input_2w = INPUT2W;
assign	sig_input_4w = INPUT4W;
assign	TP4 = recovery_req;
assign	TP6 = empty;
assign	RX232 = eth_data;
assign	TP7 = rx_dv;
assign	INPUT2W_EN = tp_en;
assign	OUTPUT2W = tp_out_en;

endmodule
