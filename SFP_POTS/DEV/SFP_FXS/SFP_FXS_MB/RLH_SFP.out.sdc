## Generated SDC file "RLH_SFP.out.sdc"

## Copyright (C) 2020  Intel Corporation. All rights reserved.
## Your use of Intel Corporation's design tools, logic functions 
## and other software and tools, and any partner logic 
## functions, and any output files from any of the foregoing 
## (including device programming or simulation files), and any 
## associated documentation or information are expressly subject 
## to the terms and conditions of the Intel Program License 
## Subscription Agreement, the Intel Quartus Prime License Agreement,
## the Intel FPGA IP License Agreement, or other applicable license
## agreement, including, without limitation, that your use is for
## the sole purpose of programming logic devices manufactured by
## Intel and sold by Intel or its authorized distributors.  Please
## refer to the applicable agreement for further details, at
## https://fpgasoftware.intel.com/eula.


## VENDOR  "Altera"
## PROGRAM "Quartus Prime"
## VERSION "Version 20.1.0 Build 711 06/05/2020 SJ Standard Edition"

## DATE    "Wed Jun 12 10:28:52 2024"

##
## DEVICE  "10CL006ZE144I8G"
##


#**************************************************************
# Time Information
#**************************************************************

set_time_format -unit ns -decimal_places 3



#**************************************************************
# Create Clock
#**************************************************************

create_clock -name {CLOCK} -period 40.000 -waveform { 0.000 20.000 } [get_ports {CLOCK}]
create_clock -name {RX_CLK} -period 8.000 -waveform { 0.000 4.000 } [get_ports {RX_CLK}]
create_clock -name {CLK_RX_FROM_DB} -period 500.000 -waveform { 0.000 250.000 } [get_ports {CLK_RX_FROM_DB}]


#**************************************************************
# Create Generated Clock
#**************************************************************

create_generated_clock -name {inst|altpll_component|auto_generated|pll1|clk[0]} -source [get_pins {inst|altpll_component|auto_generated|pll1|inclk[0]}] -duty_cycle 50/1 -multiply_by 5 -master_clock {CLOCK} [get_pins {inst|altpll_component|auto_generated|pll1|clk[0]}] 
create_generated_clock -name {inst|altpll_component|auto_generated|pll1|clk[1]} -source [get_pins {inst|altpll_component|auto_generated|pll1|inclk[0]}] -duty_cycle 50/1 -multiply_by 2 -divide_by 25 -master_clock {CLOCK} [get_pins {inst|altpll_component|auto_generated|pll1|clk[1]}] 


#**************************************************************
# Set Clock Latency
#**************************************************************



#**************************************************************
# Set Clock Uncertainty
#**************************************************************

set_clock_uncertainty -rise_from [get_clocks {inst|altpll_component|auto_generated|pll1|clk[1]}] -rise_to [get_clocks {inst|altpll_component|auto_generated|pll1|clk[1]}]  0.020  
set_clock_uncertainty -rise_from [get_clocks {inst|altpll_component|auto_generated|pll1|clk[1]}] -fall_to [get_clocks {inst|altpll_component|auto_generated|pll1|clk[1]}]  0.020  
set_clock_uncertainty -rise_from [get_clocks {inst|altpll_component|auto_generated|pll1|clk[1]}] -rise_to [get_clocks {CLK_RX_FROM_DB}] -setup 0.110  
set_clock_uncertainty -rise_from [get_clocks {inst|altpll_component|auto_generated|pll1|clk[1]}] -rise_to [get_clocks {CLK_RX_FROM_DB}] -hold 0.090  
set_clock_uncertainty -rise_from [get_clocks {inst|altpll_component|auto_generated|pll1|clk[1]}] -fall_to [get_clocks {CLK_RX_FROM_DB}] -setup 0.110  
set_clock_uncertainty -rise_from [get_clocks {inst|altpll_component|auto_generated|pll1|clk[1]}] -fall_to [get_clocks {CLK_RX_FROM_DB}] -hold 0.090  
set_clock_uncertainty -rise_from [get_clocks {inst|altpll_component|auto_generated|pll1|clk[1]}] -rise_to [get_clocks {inst|altpll_component|auto_generated|pll1|clk[0]}]  0.020  
set_clock_uncertainty -rise_from [get_clocks {inst|altpll_component|auto_generated|pll1|clk[1]}] -fall_to [get_clocks {inst|altpll_component|auto_generated|pll1|clk[0]}]  0.020  
set_clock_uncertainty -rise_from [get_clocks {inst|altpll_component|auto_generated|pll1|clk[1]}] -rise_to [get_clocks {RX_CLK}] -setup 0.110  
set_clock_uncertainty -rise_from [get_clocks {inst|altpll_component|auto_generated|pll1|clk[1]}] -rise_to [get_clocks {RX_CLK}] -hold 0.090  
set_clock_uncertainty -rise_from [get_clocks {inst|altpll_component|auto_generated|pll1|clk[1]}] -fall_to [get_clocks {RX_CLK}] -setup 0.110  
set_clock_uncertainty -rise_from [get_clocks {inst|altpll_component|auto_generated|pll1|clk[1]}] -fall_to [get_clocks {RX_CLK}] -hold 0.090  
set_clock_uncertainty -fall_from [get_clocks {inst|altpll_component|auto_generated|pll1|clk[1]}] -rise_to [get_clocks {inst|altpll_component|auto_generated|pll1|clk[1]}]  0.020  
set_clock_uncertainty -fall_from [get_clocks {inst|altpll_component|auto_generated|pll1|clk[1]}] -fall_to [get_clocks {inst|altpll_component|auto_generated|pll1|clk[1]}]  0.020  
set_clock_uncertainty -fall_from [get_clocks {inst|altpll_component|auto_generated|pll1|clk[1]}] -rise_to [get_clocks {CLK_RX_FROM_DB}] -setup 0.110  
set_clock_uncertainty -fall_from [get_clocks {inst|altpll_component|auto_generated|pll1|clk[1]}] -rise_to [get_clocks {CLK_RX_FROM_DB}] -hold 0.090  
set_clock_uncertainty -fall_from [get_clocks {inst|altpll_component|auto_generated|pll1|clk[1]}] -fall_to [get_clocks {CLK_RX_FROM_DB}] -setup 0.110  
set_clock_uncertainty -fall_from [get_clocks {inst|altpll_component|auto_generated|pll1|clk[1]}] -fall_to [get_clocks {CLK_RX_FROM_DB}] -hold 0.090  
set_clock_uncertainty -fall_from [get_clocks {inst|altpll_component|auto_generated|pll1|clk[1]}] -rise_to [get_clocks {inst|altpll_component|auto_generated|pll1|clk[0]}]  0.020  
set_clock_uncertainty -fall_from [get_clocks {inst|altpll_component|auto_generated|pll1|clk[1]}] -fall_to [get_clocks {inst|altpll_component|auto_generated|pll1|clk[0]}]  0.020  
set_clock_uncertainty -fall_from [get_clocks {inst|altpll_component|auto_generated|pll1|clk[1]}] -rise_to [get_clocks {RX_CLK}] -setup 0.110  
set_clock_uncertainty -fall_from [get_clocks {inst|altpll_component|auto_generated|pll1|clk[1]}] -rise_to [get_clocks {RX_CLK}] -hold 0.090  
set_clock_uncertainty -fall_from [get_clocks {inst|altpll_component|auto_generated|pll1|clk[1]}] -fall_to [get_clocks {RX_CLK}] -setup 0.110  
set_clock_uncertainty -fall_from [get_clocks {inst|altpll_component|auto_generated|pll1|clk[1]}] -fall_to [get_clocks {RX_CLK}] -hold 0.090  
set_clock_uncertainty -rise_from [get_clocks {CLK_RX_FROM_DB}] -rise_to [get_clocks {CLK_RX_FROM_DB}]  0.020  
set_clock_uncertainty -rise_from [get_clocks {CLK_RX_FROM_DB}] -fall_to [get_clocks {CLK_RX_FROM_DB}]  0.020  
set_clock_uncertainty -rise_from [get_clocks {CLK_RX_FROM_DB}] -rise_to [get_clocks {inst|altpll_component|auto_generated|pll1|clk[0]}] -setup 0.090  
set_clock_uncertainty -rise_from [get_clocks {CLK_RX_FROM_DB}] -rise_to [get_clocks {inst|altpll_component|auto_generated|pll1|clk[0]}] -hold 0.110  
set_clock_uncertainty -rise_from [get_clocks {CLK_RX_FROM_DB}] -fall_to [get_clocks {inst|altpll_component|auto_generated|pll1|clk[0]}] -setup 0.090  
set_clock_uncertainty -rise_from [get_clocks {CLK_RX_FROM_DB}] -fall_to [get_clocks {inst|altpll_component|auto_generated|pll1|clk[0]}] -hold 0.110  
set_clock_uncertainty -fall_from [get_clocks {CLK_RX_FROM_DB}] -rise_to [get_clocks {CLK_RX_FROM_DB}]  0.020  
set_clock_uncertainty -fall_from [get_clocks {CLK_RX_FROM_DB}] -fall_to [get_clocks {CLK_RX_FROM_DB}]  0.020  
set_clock_uncertainty -fall_from [get_clocks {CLK_RX_FROM_DB}] -rise_to [get_clocks {inst|altpll_component|auto_generated|pll1|clk[0]}] -setup 0.090  
set_clock_uncertainty -fall_from [get_clocks {CLK_RX_FROM_DB}] -rise_to [get_clocks {inst|altpll_component|auto_generated|pll1|clk[0]}] -hold 0.110  
set_clock_uncertainty -fall_from [get_clocks {CLK_RX_FROM_DB}] -fall_to [get_clocks {inst|altpll_component|auto_generated|pll1|clk[0]}] -setup 0.090  
set_clock_uncertainty -fall_from [get_clocks {CLK_RX_FROM_DB}] -fall_to [get_clocks {inst|altpll_component|auto_generated|pll1|clk[0]}] -hold 0.110  
set_clock_uncertainty -rise_from [get_clocks {inst|altpll_component|auto_generated|pll1|clk[0]}] -rise_to [get_clocks {CLK_RX_FROM_DB}] -setup 0.110  
set_clock_uncertainty -rise_from [get_clocks {inst|altpll_component|auto_generated|pll1|clk[0]}] -rise_to [get_clocks {CLK_RX_FROM_DB}] -hold 0.090  
set_clock_uncertainty -rise_from [get_clocks {inst|altpll_component|auto_generated|pll1|clk[0]}] -fall_to [get_clocks {CLK_RX_FROM_DB}] -setup 0.110  
set_clock_uncertainty -rise_from [get_clocks {inst|altpll_component|auto_generated|pll1|clk[0]}] -fall_to [get_clocks {CLK_RX_FROM_DB}] -hold 0.090  
set_clock_uncertainty -rise_from [get_clocks {inst|altpll_component|auto_generated|pll1|clk[0]}] -rise_to [get_clocks {inst|altpll_component|auto_generated|pll1|clk[0]}]  0.020  
set_clock_uncertainty -rise_from [get_clocks {inst|altpll_component|auto_generated|pll1|clk[0]}] -fall_to [get_clocks {inst|altpll_component|auto_generated|pll1|clk[0]}]  0.020  
set_clock_uncertainty -fall_from [get_clocks {inst|altpll_component|auto_generated|pll1|clk[0]}] -rise_to [get_clocks {CLK_RX_FROM_DB}] -setup 0.110  
set_clock_uncertainty -fall_from [get_clocks {inst|altpll_component|auto_generated|pll1|clk[0]}] -rise_to [get_clocks {CLK_RX_FROM_DB}] -hold 0.090  
set_clock_uncertainty -fall_from [get_clocks {inst|altpll_component|auto_generated|pll1|clk[0]}] -fall_to [get_clocks {CLK_RX_FROM_DB}] -setup 0.110  
set_clock_uncertainty -fall_from [get_clocks {inst|altpll_component|auto_generated|pll1|clk[0]}] -fall_to [get_clocks {CLK_RX_FROM_DB}] -hold 0.090  
set_clock_uncertainty -fall_from [get_clocks {inst|altpll_component|auto_generated|pll1|clk[0]}] -rise_to [get_clocks {inst|altpll_component|auto_generated|pll1|clk[0]}]  0.020  
set_clock_uncertainty -fall_from [get_clocks {inst|altpll_component|auto_generated|pll1|clk[0]}] -fall_to [get_clocks {inst|altpll_component|auto_generated|pll1|clk[0]}]  0.020  
set_clock_uncertainty -rise_from [get_clocks {RX_CLK}] -rise_to [get_clocks {inst|altpll_component|auto_generated|pll1|clk[1]}] -setup 0.090  
set_clock_uncertainty -rise_from [get_clocks {RX_CLK}] -rise_to [get_clocks {inst|altpll_component|auto_generated|pll1|clk[1]}] -hold 0.110  
set_clock_uncertainty -rise_from [get_clocks {RX_CLK}] -fall_to [get_clocks {inst|altpll_component|auto_generated|pll1|clk[1]}] -setup 0.090  
set_clock_uncertainty -rise_from [get_clocks {RX_CLK}] -fall_to [get_clocks {inst|altpll_component|auto_generated|pll1|clk[1]}] -hold 0.110  
set_clock_uncertainty -rise_from [get_clocks {RX_CLK}] -rise_to [get_clocks {RX_CLK}]  0.020  
set_clock_uncertainty -rise_from [get_clocks {RX_CLK}] -fall_to [get_clocks {RX_CLK}]  0.020  
set_clock_uncertainty -fall_from [get_clocks {RX_CLK}] -rise_to [get_clocks {inst|altpll_component|auto_generated|pll1|clk[1]}] -setup 0.090  
set_clock_uncertainty -fall_from [get_clocks {RX_CLK}] -rise_to [get_clocks {inst|altpll_component|auto_generated|pll1|clk[1]}] -hold 0.110  
set_clock_uncertainty -fall_from [get_clocks {RX_CLK}] -fall_to [get_clocks {inst|altpll_component|auto_generated|pll1|clk[1]}] -setup 0.090  
set_clock_uncertainty -fall_from [get_clocks {RX_CLK}] -fall_to [get_clocks {inst|altpll_component|auto_generated|pll1|clk[1]}] -hold 0.110  
set_clock_uncertainty -fall_from [get_clocks {RX_CLK}] -rise_to [get_clocks {RX_CLK}]  0.020  
set_clock_uncertainty -fall_from [get_clocks {RX_CLK}] -fall_to [get_clocks {RX_CLK}]  0.020  
set_clock_uncertainty -rise_from [get_clocks {CLOCK}] -rise_to [get_clocks {CLOCK}]  0.020  
set_clock_uncertainty -rise_from [get_clocks {CLOCK}] -fall_to [get_clocks {CLOCK}]  0.020  
set_clock_uncertainty -fall_from [get_clocks {CLOCK}] -rise_to [get_clocks {CLOCK}]  0.020  
set_clock_uncertainty -fall_from [get_clocks {CLOCK}] -fall_to [get_clocks {CLOCK}]  0.020  


#**************************************************************
# Set Input Delay
#**************************************************************

set_input_delay -add_delay  -clock [get_clocks {RX_CLK}]  2.000 [get_ports {RX_CLK}]


#**************************************************************
# Set Output Delay
#**************************************************************



#**************************************************************
# Set Clock Groups
#**************************************************************

set_clock_groups -logically_exclusive -group [get_clocks {CLOCK}] -group [get_clocks {CLK_RX_FROM_DB}] 
set_clock_groups -logically_exclusive -group [get_clocks {CLOCK}] -group [get_clocks {RX_CLK}] 
set_clock_groups -logically_exclusive -group [get_clocks {CLK_RX_FROM_DB}] -group [get_clocks {RX_CLK}] 
set_clock_groups -logically_exclusive -group [get_clocks {CLOCK}] -group [get_clocks {CLK_RX_FROM_DB}] 
set_clock_groups -logically_exclusive -group [get_clocks {CLOCK}] -group [get_clocks {RX_CLK}] 
set_clock_groups -logically_exclusive -group [get_clocks {CLK_RX_FROM_DB}] -group [get_clocks {RX_CLK}] 


#**************************************************************
# Set False Path
#**************************************************************

set_false_path -from [get_keepers {*rdptr_g*}] -to [get_keepers {*ws_dgrp|dffpipe_gv8:dffpipe9|dffe10a*}]
set_false_path -from [get_keepers {*delayed_wrptr_g*}] -to [get_keepers {*rs_dgwp|dffpipe_fv8:dffpipe6|dffe7a*}]
set_false_path -from [get_keepers {udp_send:inst13|ipsend:inst17|ip_header[2][6]}] -to [get_keepers {udp_send:inst13|ipsend:inst17|check_buffer[17]}]
set_false_path -from [get_keepers {udp_send:inst13|ipsend:inst17|ip_header[2][6]}] -to [get_keepers {udp_send:inst13|ipsend:inst17|check_buffer[18]}]
set_false_path -from [get_keepers {udp_send:inst13|ipsend:inst17|Add4~10_OTERM27}] -to [get_keepers {udp_send:inst13|ipsend:inst17|check_buffer[17]}]
set_false_path -from [get_keepers {udp_send:inst13|ipsend:inst17|Add4~10_OTERM27}] -to [get_keepers {udp_send:inst13|ipsend:inst17|check_buffer[18]}]
set_false_path -from [get_keepers {udp_send:inst13|ipsend:inst17|ip_header[2][6]}] -to [get_keepers {udp_send:inst13|ipsend:inst17|check_buffer[16]}]
set_false_path -from [get_keepers {udp_send:inst13|ipsend:inst17|Add4~10_OTERM27}] -to [get_keepers {udp_send:inst13|ipsend:inst17|check_buffer[16]}]
set_false_path -from [get_keepers {udp_send:inst13|ipsend:inst17|ip_header[2][8]}] -to [get_keepers {udp_send:inst13|ipsend:inst17|check_buffer[17]}]
set_false_path -from [get_keepers {udp_send:inst13|ipsend:inst17|ip_header[2][8]}] -to [get_keepers {udp_send:inst13|ipsend:inst17|check_buffer[18]}]
set_false_path -from [get_keepers {udp_send:inst13|ipsend:inst17|ip_header[2][4]}] -to [get_keepers {udp_send:inst13|ipsend:inst17|check_buffer[16]}]
set_false_path -from [get_keepers {udp_send:inst13|ipsend:inst17|ip_header[2][0]}] -to [get_keepers {udp_send:inst13|ipsend:inst17|check_buffer[17]}]
set_false_path -from [get_keepers {udp_send:inst13|ipsend:inst17|ip_header[2][0]}] -to [get_keepers {udp_send:inst13|ipsend:inst17|check_buffer[18]}]
set_false_path -from [get_keepers {udp_send:inst13|ipsend:inst17|ip_header[2][1]}] -to [get_keepers {udp_send:inst13|ipsend:inst17|check_buffer[17]}]
set_false_path -from [get_keepers {udp_send:inst13|ipsend:inst17|ip_header[2][1]}] -to [get_keepers {udp_send:inst13|ipsend:inst17|check_buffer[18]}]
set_false_path -from [get_keepers {udp_send:inst13|ipsend:inst17|ip_header[1][16]}] -to [get_keepers {udp_send:inst13|ipsend:inst17|check_buffer[17]}]
set_false_path -from [get_keepers {udp_send:inst13|ipsend:inst17|ip_header[2][0]}] -to [get_keepers {udp_send:inst13|ipsend:inst17|check_buffer[16]}]
set_false_path -from [get_keepers {udp_send:inst13|ipsend:inst17|ip_header[1][16]}] -to [get_keepers {udp_send:inst13|ipsend:inst17|check_buffer[18]}]
set_false_path -from [get_keepers {udp_send:inst13|ipsend:inst17|ip_header[2][3]}] -to [get_keepers {udp_send:inst13|ipsend:inst17|check_buffer[17]}]
set_false_path -from [get_keepers {udp_send:inst13|ipsend:inst17|ip_header[2][1]}] -to [get_keepers {udp_send:inst13|ipsend:inst17|check_buffer[16]}]
set_false_path -from [get_keepers {udp_send:inst13|ipsend:inst17|Add4~0_OTERM41}] -to [get_keepers {udp_send:inst13|ipsend:inst17|check_buffer[17]}]
set_false_path -from [get_keepers {udp_send:inst13|ipsend:inst17|Add4~4_OTERM37}] -to [get_keepers {udp_send:inst13|ipsend:inst17|check_buffer[17]}]
set_false_path -from [get_keepers {udp_send:inst13|ipsend:inst17|ip_header[2][3]}] -to [get_keepers {udp_send:inst13|ipsend:inst17|check_buffer[18]}]
set_false_path -from [get_keepers {udp_send:inst13|ipsend:inst17|Add4~0_OTERM41}] -to [get_keepers {udp_send:inst13|ipsend:inst17|check_buffer[18]}]
set_false_path -from [get_keepers {udp_send:inst13|ipsend:inst17|Add4~4_OTERM37}] -to [get_keepers {udp_send:inst13|ipsend:inst17|check_buffer[18]}]
set_false_path -from [get_keepers {udp_send:inst13|ipsend:inst17|ip_header[1][16]}] -to [get_keepers {udp_send:inst13|ipsend:inst17|check_buffer[16]}]
set_false_path -from [get_keepers {udp_send:inst13|ipsend:inst17|ip_header[2][3]}] -to [get_keepers {udp_send:inst13|ipsend:inst17|check_buffer[16]}]
set_false_path -from [get_keepers {udp_send:inst13|ipsend:inst17|Add4~0_OTERM41}] -to [get_keepers {udp_send:inst13|ipsend:inst17|check_buffer[16]}]
set_false_path -from [get_keepers {udp_send:inst13|ipsend:inst17|Add4~4_OTERM37}] -to [get_keepers {udp_send:inst13|ipsend:inst17|check_buffer[16]}]
set_false_path -from [get_keepers {udp_send:inst13|ipsend:inst17|ip_header[2][5]}] -to [get_keepers {udp_send:inst13|ipsend:inst17|check_buffer[17]}]
set_false_path -from [get_keepers {udp_send:inst13|ipsend:inst17|ip_header[2][5]}] -to [get_keepers {udp_send:inst13|ipsend:inst17|check_buffer[18]}]
set_false_path -from [get_keepers {udp_send:inst13|ipsend:inst17|ip_header[2][7]}] -to [get_keepers {udp_send:inst13|ipsend:inst17|check_buffer[17]}]
set_false_path -from [get_keepers {udp_send:inst13|ipsend:inst17|ip_header[2][5]}] -to [get_keepers {udp_send:inst13|ipsend:inst17|check_buffer[16]}]
set_false_path -from [get_keepers {udp_send:inst13|ipsend:inst17|ip_header[2][7]}] -to [get_keepers {udp_send:inst13|ipsend:inst17|check_buffer[18]}]
set_false_path -from [get_keepers {udp_send:inst13|ipsend:inst17|Add4~12_OTERM25}] -to [get_keepers {udp_send:inst13|ipsend:inst17|check_buffer[17]}]
set_false_path -from [get_keepers {udp_send:inst13|ipsend:inst17|Add4~8_OTERM29}] -to [get_keepers {udp_send:inst13|ipsend:inst17|check_buffer[17]}]
set_false_path -from [get_keepers {udp_send:inst13|ipsend:inst17|Add4~12_OTERM25}] -to [get_keepers {udp_send:inst13|ipsend:inst17|check_buffer[18]}]
set_false_path -from [get_keepers {udp_send:inst13|ipsend:inst17|Add4~8_OTERM29}] -to [get_keepers {udp_send:inst13|ipsend:inst17|check_buffer[18]}]
set_false_path -from [get_keepers {udp_send:inst13|ipsend:inst17|Add4~6_OTERM33}] -to [get_keepers {udp_send:inst13|ipsend:inst17|check_buffer[17]}]
set_false_path -from [get_keepers {udp_send:inst13|ipsend:inst17|ip_header[2][2]}] -to [get_keepers {udp_send:inst13|ipsend:inst17|check_buffer[17]}]
set_false_path -from [get_keepers {udp_send:inst13|ipsend:inst17|Add4~6_OTERM33}] -to [get_keepers {udp_send:inst13|ipsend:inst17|check_buffer[18]}]
set_false_path -from [get_keepers {udp_send:inst13|ipsend:inst17|ip_header[2][7]}] -to [get_keepers {udp_send:inst13|ipsend:inst17|check_buffer[16]}]
set_false_path -from [get_keepers {udp_send:inst13|ipsend:inst17|Add4~2_OTERM39}] -to [get_keepers {udp_send:inst13|ipsend:inst17|check_buffer[17]}]
set_false_path -from [get_keepers {udp_send:inst13|ipsend:inst17|ip_header[2][2]}] -to [get_keepers {udp_send:inst13|ipsend:inst17|check_buffer[18]}]
set_false_path -from [get_keepers {udp_send:inst13|ipsend:inst17|Add4~12_OTERM25}] -to [get_keepers {udp_send:inst13|ipsend:inst17|check_buffer[16]}]
set_false_path -from [get_keepers {udp_send:inst13|ipsend:inst17|Add4~2_OTERM39}] -to [get_keepers {udp_send:inst13|ipsend:inst17|check_buffer[18]}]
set_false_path -from [get_keepers {udp_send:inst13|ipsend:inst17|Add4~8_OTERM29}] -to [get_keepers {udp_send:inst13|ipsend:inst17|check_buffer[16]}]
set_false_path -from [get_keepers {udp_send:inst13|ipsend:inst17|ip_header[2][4]}] -to [get_keepers {udp_send:inst13|ipsend:inst17|check_buffer[17]}]
set_false_path -from [get_keepers {udp_send:inst13|ipsend:inst17|ip_header[2][4]}] -to [get_keepers {udp_send:inst13|ipsend:inst17|check_buffer[18]}]
set_false_path -from [get_keepers {udp_send:inst13|ipsend:inst17|Add4~6_OTERM33}] -to [get_keepers {udp_send:inst13|ipsend:inst17|check_buffer[16]}]
set_false_path -from [get_keepers {udp_send:inst13|ipsend:inst17|ip_header[2][2]}] -to [get_keepers {udp_send:inst13|ipsend:inst17|check_buffer[16]}]
set_false_path -from [get_keepers {udp_send:inst13|ipsend:inst17|Add4~2_OTERM39}] -to [get_keepers {udp_send:inst13|ipsend:inst17|check_buffer[16]}]
set_false_path -from [get_keepers {udp_send:inst13|ipsend:inst17|ip_header[2][9]}] -to [get_keepers {udp_send:inst13|ipsend:inst17|check_buffer[17]}]
set_false_path -from [get_keepers {udp_send:inst13|ipsend:inst17|ip_header[2][11]}] -to [get_keepers {udp_send:inst13|ipsend:inst17|check_buffer[17]}]
set_false_path -from [get_keepers {udp_send:inst13|ipsend:inst17|ip_header[2][9]}] -to [get_keepers {udp_send:inst13|ipsend:inst17|check_buffer[18]}]
set_false_path -from [get_keepers {udp_send:inst13|ipsend:inst17|Add4~16_OTERM19}] -to [get_keepers {udp_send:inst13|ipsend:inst17|check_buffer[17]}]
set_false_path -from [get_keepers {udp_send:inst13|ipsend:inst17|crc[24]}] -to [get_keepers {udp_send:inst13|ipsend:inst17|crc[8]}]
set_false_path -from [get_keepers {udp_send:inst13|ipsend:inst17|ip_header[2][1]}] -to [get_keepers {udp_send:inst13|ipsend:inst17|check_buffer[6]_OTERM73}]
set_false_path -from [get_keepers {udp_send:inst13|ipsend:inst17|ip_header[1][16]}] -to [get_keepers {udp_send:inst13|ipsend:inst17|check_buffer[6]_OTERM73}]
set_false_path -from [get_keepers {udp_send:inst13|ipsend:inst17|ip_header[2][0]}] -to [get_keepers {udp_send:inst13|ipsend:inst17|check_buffer[6]_OTERM73}]
set_false_path -from [get_keepers {udp_send:inst13|ipsend:inst17|crc[28]}] -to [get_keepers {udp_send:inst13|ipsend:inst17|crc[5]}]
set_false_path -from [get_keepers {udp_send:inst13|ipsend:inst17|crc[31]}] -to [get_keepers {udp_send:inst13|ipsend:inst17|crc[2]}]
set_false_path -from [get_keepers {udp_send:inst13|ipsend:inst17|crc[28]}] -to [get_keepers {udp_send:inst13|ipsend:inst17|crc[15]}]
set_false_path -from [get_keepers {udp_send:inst13|ipsend:inst17|crc[26]}] -to [get_keepers {udp_send:inst13|ipsend:inst17|crc[6]}]
set_false_path -from [get_keepers {udp_send:inst13|ipsend:inst17|ip_header[2][1]}] -to [get_keepers {udp_send:inst13|ipsend:inst17|check_buffer[4]}]
set_false_path -from [get_keepers {udp_send:inst13|ipsend:inst17|crc[25]}] -to [get_keepers {udp_send:inst13|ipsend:inst17|crc[6]}]
set_false_path -from [get_keepers {udp_send:inst13|ipsend:inst17|ip_header[1][16]}] -to [get_keepers {udp_send:inst13|ipsend:inst17|check_buffer[4]}]
set_false_path -from [get_keepers {udp_send:inst13|ipsend:inst17|ip_header[2][0]}] -to [get_keepers {udp_send:inst13|ipsend:inst17|check_buffer[4]}]
set_false_path -from [get_keepers {udp_send:inst13|ipsend:inst17|crc[25]}] -to [get_keepers {udp_send:inst13|ipsend:inst17|crc[5]}]
set_false_path -from [get_keepers {udp_send:inst13|ipsend:inst17|crc[30]}] -to [get_keepers {udp_send:inst13|ipsend:inst17|crc[23]}]
set_false_path -from [get_keepers {udp_send:inst13|ipsend:inst17|crc[28]}] -to [get_keepers {udp_send:inst13|ipsend:inst17|crc[6]}]
set_false_path -from [get_keepers {udp_send:inst13|fifo_tx:inst|dcfifo:dcfifo_component|dcfifo_vgf1:auto_generated|rdptr_g[0]}] -to [get_keepers {udp_send:inst13|fifo_tx:inst|dcfifo:dcfifo_component|dcfifo_vgf1:auto_generated|wrfull_eq_comp_lsb_mux_reg}]
set_false_path -from [get_keepers {udp_send:inst13|fifo_tx:inst|dcfifo:dcfifo_component|dcfifo_vgf1:auto_generated|rdptr_g[2]}] -to [get_keepers {udp_send:inst13|fifo_tx:inst|dcfifo:dcfifo_component|dcfifo_vgf1:auto_generated|wrfull_eq_comp_msb_mux_reg}]
set_false_path -from [get_keepers {udp_send:inst13|fifo_tx:inst|dcfifo:dcfifo_component|dcfifo_vgf1:auto_generated|rdptr_g[1]}] -to [get_keepers {udp_send:inst13|fifo_tx:inst|dcfifo:dcfifo_component|dcfifo_vgf1:auto_generated|wrfull_eq_comp_lsb_mux_reg}]
set_false_path -from [get_keepers {udp_send:inst13|fifo_tx:inst|dcfifo:dcfifo_component|dcfifo_vgf1:auto_generated|rdptr_g[3]}] -to [get_keepers {udp_send:inst13|fifo_tx:inst|dcfifo:dcfifo_component|dcfifo_vgf1:auto_generated|wrfull_eq_comp_msb_mux_reg}]
set_false_path -from [get_keepers {udp_send:inst13|fifo_tx:inst|dcfifo:dcfifo_component|dcfifo_vgf1:auto_generated|delayed_wrptr_g[0]}] -to [get_keepers {udp_send:inst13|fifo_tx:inst|dcfifo:dcfifo_component|dcfifo_vgf1:auto_generated|rdemp_eq_comp_lsb_aeb}]
set_false_path -from [get_keepers {udp_send:inst13|fifo_tx:inst|dcfifo:dcfifo_component|dcfifo_vgf1:auto_generated|delayed_wrptr_g[1]}] -to [get_keepers {udp_send:inst13|fifo_tx:inst|dcfifo:dcfifo_component|dcfifo_vgf1:auto_generated|rdemp_eq_comp_lsb_aeb}]
set_false_path -from [get_keepers {udp_send:inst13|fifo_tx:inst|dcfifo:dcfifo_component|dcfifo_vgf1:auto_generated|delayed_wrptr_g[2]}] -to [get_keepers {udp_send:inst13|fifo_tx:inst|dcfifo:dcfifo_component|dcfifo_vgf1:auto_generated|rdemp_eq_comp_msb_aeb}]
set_false_path -from [get_keepers {udp_send:inst13|fifo_tx:inst|dcfifo:dcfifo_component|dcfifo_vgf1:auto_generated|delayed_wrptr_g[3]}] -to [get_keepers {udp_send:inst13|fifo_tx:inst|dcfifo:dcfifo_component|dcfifo_vgf1:auto_generated|rdemp_eq_comp_msb_aeb}]


#**************************************************************
# Set Multicycle Path
#**************************************************************



#**************************************************************
# Set Maximum Delay
#**************************************************************



#**************************************************************
# Set Minimum Delay
#**************************************************************



#**************************************************************
# Set Input Transition
#**************************************************************

