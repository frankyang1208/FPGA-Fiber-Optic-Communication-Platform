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

## DATE    "Mon Jun 10 13:57:00 2024"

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
create_clock -name {CLK_FROM_DB_RX} -period 500.000 -waveform { 0.000 250.000 } [get_ports {CLK_FROM_DB_RX}]


#**************************************************************
# Create Generated Clock
#**************************************************************

create_generated_clock -name {pll:inst|altpll:altpll_component|pll_altpll:auto_generated|wire_pll1_clk[1]} -source [get_pins {inst|altpll_component|auto_generated|pll1|inclk[0]}] -duty_cycle 50/1 -multiply_by 2 -divide_by 25 -master_clock {CLOCK} [get_pins {inst|altpll_component|auto_generated|pll1|clk[1]}] 
create_generated_clock -name {inst|altpll_component|auto_generated|pll1|clk[0]} -source [get_pins {inst|altpll_component|auto_generated|pll1|inclk[0]}] -duty_cycle 50/1 -multiply_by 5 -master_clock {CLOCK} [get_pins {inst|altpll_component|auto_generated|pll1|clk[0]}] 


#**************************************************************
# Set Clock Latency
#**************************************************************



#**************************************************************
# Set Clock Uncertainty
#**************************************************************

set_clock_uncertainty -rise_from [get_clocks {CLK_FROM_DB_RX}] -rise_to [get_clocks {CLK_FROM_DB_RX}]  0.020  
set_clock_uncertainty -rise_from [get_clocks {CLK_FROM_DB_RX}] -fall_to [get_clocks {CLK_FROM_DB_RX}]  0.020  
set_clock_uncertainty -rise_from [get_clocks {CLK_FROM_DB_RX}] -rise_to [get_clocks {inst|altpll_component|auto_generated|pll1|clk[0]}] -setup 0.090  
set_clock_uncertainty -rise_from [get_clocks {CLK_FROM_DB_RX}] -rise_to [get_clocks {inst|altpll_component|auto_generated|pll1|clk[0]}] -hold 0.110  
set_clock_uncertainty -rise_from [get_clocks {CLK_FROM_DB_RX}] -fall_to [get_clocks {inst|altpll_component|auto_generated|pll1|clk[0]}] -setup 0.090  
set_clock_uncertainty -rise_from [get_clocks {CLK_FROM_DB_RX}] -fall_to [get_clocks {inst|altpll_component|auto_generated|pll1|clk[0]}] -hold 0.110  
set_clock_uncertainty -fall_from [get_clocks {CLK_FROM_DB_RX}] -rise_to [get_clocks {CLK_FROM_DB_RX}]  0.020  
set_clock_uncertainty -fall_from [get_clocks {CLK_FROM_DB_RX}] -fall_to [get_clocks {CLK_FROM_DB_RX}]  0.020  
set_clock_uncertainty -fall_from [get_clocks {CLK_FROM_DB_RX}] -rise_to [get_clocks {inst|altpll_component|auto_generated|pll1|clk[0]}] -setup 0.090  
set_clock_uncertainty -fall_from [get_clocks {CLK_FROM_DB_RX}] -rise_to [get_clocks {inst|altpll_component|auto_generated|pll1|clk[0]}] -hold 0.110  
set_clock_uncertainty -fall_from [get_clocks {CLK_FROM_DB_RX}] -fall_to [get_clocks {inst|altpll_component|auto_generated|pll1|clk[0]}] -setup 0.090  
set_clock_uncertainty -fall_from [get_clocks {CLK_FROM_DB_RX}] -fall_to [get_clocks {inst|altpll_component|auto_generated|pll1|clk[0]}] -hold 0.110  
set_clock_uncertainty -rise_from [get_clocks {pll:inst|altpll:altpll_component|pll_altpll:auto_generated|wire_pll1_clk[1]}] -rise_to [get_clocks {CLK_FROM_DB_RX}] -setup 0.110  
set_clock_uncertainty -rise_from [get_clocks {pll:inst|altpll:altpll_component|pll_altpll:auto_generated|wire_pll1_clk[1]}] -rise_to [get_clocks {CLK_FROM_DB_RX}] -hold 0.090  
set_clock_uncertainty -rise_from [get_clocks {pll:inst|altpll:altpll_component|pll_altpll:auto_generated|wire_pll1_clk[1]}] -fall_to [get_clocks {CLK_FROM_DB_RX}] -setup 0.110  
set_clock_uncertainty -rise_from [get_clocks {pll:inst|altpll:altpll_component|pll_altpll:auto_generated|wire_pll1_clk[1]}] -fall_to [get_clocks {CLK_FROM_DB_RX}] -hold 0.090  
set_clock_uncertainty -rise_from [get_clocks {pll:inst|altpll:altpll_component|pll_altpll:auto_generated|wire_pll1_clk[1]}] -rise_to [get_clocks {pll:inst|altpll:altpll_component|pll_altpll:auto_generated|wire_pll1_clk[1]}]  0.020  
set_clock_uncertainty -rise_from [get_clocks {pll:inst|altpll:altpll_component|pll_altpll:auto_generated|wire_pll1_clk[1]}] -fall_to [get_clocks {pll:inst|altpll:altpll_component|pll_altpll:auto_generated|wire_pll1_clk[1]}]  0.020  
set_clock_uncertainty -rise_from [get_clocks {pll:inst|altpll:altpll_component|pll_altpll:auto_generated|wire_pll1_clk[1]}] -rise_to [get_clocks {RX_CLK}] -setup 0.110  
set_clock_uncertainty -rise_from [get_clocks {pll:inst|altpll:altpll_component|pll_altpll:auto_generated|wire_pll1_clk[1]}] -rise_to [get_clocks {RX_CLK}] -hold 0.090  
set_clock_uncertainty -rise_from [get_clocks {pll:inst|altpll:altpll_component|pll_altpll:auto_generated|wire_pll1_clk[1]}] -fall_to [get_clocks {RX_CLK}] -setup 0.110  
set_clock_uncertainty -rise_from [get_clocks {pll:inst|altpll:altpll_component|pll_altpll:auto_generated|wire_pll1_clk[1]}] -fall_to [get_clocks {RX_CLK}] -hold 0.090  
set_clock_uncertainty -rise_from [get_clocks {pll:inst|altpll:altpll_component|pll_altpll:auto_generated|wire_pll1_clk[1]}] -rise_to [get_clocks {inst|altpll_component|auto_generated|pll1|clk[0]}]  0.020  
set_clock_uncertainty -rise_from [get_clocks {pll:inst|altpll:altpll_component|pll_altpll:auto_generated|wire_pll1_clk[1]}] -fall_to [get_clocks {inst|altpll_component|auto_generated|pll1|clk[0]}]  0.020  
set_clock_uncertainty -fall_from [get_clocks {pll:inst|altpll:altpll_component|pll_altpll:auto_generated|wire_pll1_clk[1]}] -rise_to [get_clocks {CLK_FROM_DB_RX}] -setup 0.110  
set_clock_uncertainty -fall_from [get_clocks {pll:inst|altpll:altpll_component|pll_altpll:auto_generated|wire_pll1_clk[1]}] -rise_to [get_clocks {CLK_FROM_DB_RX}] -hold 0.090  
set_clock_uncertainty -fall_from [get_clocks {pll:inst|altpll:altpll_component|pll_altpll:auto_generated|wire_pll1_clk[1]}] -fall_to [get_clocks {CLK_FROM_DB_RX}] -setup 0.110  
set_clock_uncertainty -fall_from [get_clocks {pll:inst|altpll:altpll_component|pll_altpll:auto_generated|wire_pll1_clk[1]}] -fall_to [get_clocks {CLK_FROM_DB_RX}] -hold 0.090  
set_clock_uncertainty -fall_from [get_clocks {pll:inst|altpll:altpll_component|pll_altpll:auto_generated|wire_pll1_clk[1]}] -rise_to [get_clocks {pll:inst|altpll:altpll_component|pll_altpll:auto_generated|wire_pll1_clk[1]}]  0.020  
set_clock_uncertainty -fall_from [get_clocks {pll:inst|altpll:altpll_component|pll_altpll:auto_generated|wire_pll1_clk[1]}] -fall_to [get_clocks {pll:inst|altpll:altpll_component|pll_altpll:auto_generated|wire_pll1_clk[1]}]  0.020  
set_clock_uncertainty -fall_from [get_clocks {pll:inst|altpll:altpll_component|pll_altpll:auto_generated|wire_pll1_clk[1]}] -rise_to [get_clocks {RX_CLK}] -setup 0.110  
set_clock_uncertainty -fall_from [get_clocks {pll:inst|altpll:altpll_component|pll_altpll:auto_generated|wire_pll1_clk[1]}] -rise_to [get_clocks {RX_CLK}] -hold 0.090  
set_clock_uncertainty -fall_from [get_clocks {pll:inst|altpll:altpll_component|pll_altpll:auto_generated|wire_pll1_clk[1]}] -fall_to [get_clocks {RX_CLK}] -setup 0.110  
set_clock_uncertainty -fall_from [get_clocks {pll:inst|altpll:altpll_component|pll_altpll:auto_generated|wire_pll1_clk[1]}] -fall_to [get_clocks {RX_CLK}] -hold 0.090  
set_clock_uncertainty -fall_from [get_clocks {pll:inst|altpll:altpll_component|pll_altpll:auto_generated|wire_pll1_clk[1]}] -rise_to [get_clocks {inst|altpll_component|auto_generated|pll1|clk[0]}]  0.020  
set_clock_uncertainty -fall_from [get_clocks {pll:inst|altpll:altpll_component|pll_altpll:auto_generated|wire_pll1_clk[1]}] -fall_to [get_clocks {inst|altpll_component|auto_generated|pll1|clk[0]}]  0.020  
set_clock_uncertainty -rise_from [get_clocks {RX_CLK}] -rise_to [get_clocks {pll:inst|altpll:altpll_component|pll_altpll:auto_generated|wire_pll1_clk[1]}] -setup 0.090  
set_clock_uncertainty -rise_from [get_clocks {RX_CLK}] -rise_to [get_clocks {pll:inst|altpll:altpll_component|pll_altpll:auto_generated|wire_pll1_clk[1]}] -hold 0.110  
set_clock_uncertainty -rise_from [get_clocks {RX_CLK}] -fall_to [get_clocks {pll:inst|altpll:altpll_component|pll_altpll:auto_generated|wire_pll1_clk[1]}] -setup 0.090  
set_clock_uncertainty -rise_from [get_clocks {RX_CLK}] -fall_to [get_clocks {pll:inst|altpll:altpll_component|pll_altpll:auto_generated|wire_pll1_clk[1]}] -hold 0.110  
set_clock_uncertainty -rise_from [get_clocks {RX_CLK}] -rise_to [get_clocks {RX_CLK}]  0.020  
set_clock_uncertainty -rise_from [get_clocks {RX_CLK}] -fall_to [get_clocks {RX_CLK}]  0.020  
set_clock_uncertainty -fall_from [get_clocks {RX_CLK}] -rise_to [get_clocks {pll:inst|altpll:altpll_component|pll_altpll:auto_generated|wire_pll1_clk[1]}] -setup 0.090  
set_clock_uncertainty -fall_from [get_clocks {RX_CLK}] -rise_to [get_clocks {pll:inst|altpll:altpll_component|pll_altpll:auto_generated|wire_pll1_clk[1]}] -hold 0.110  
set_clock_uncertainty -fall_from [get_clocks {RX_CLK}] -fall_to [get_clocks {pll:inst|altpll:altpll_component|pll_altpll:auto_generated|wire_pll1_clk[1]}] -setup 0.090  
set_clock_uncertainty -fall_from [get_clocks {RX_CLK}] -fall_to [get_clocks {pll:inst|altpll:altpll_component|pll_altpll:auto_generated|wire_pll1_clk[1]}] -hold 0.110  
set_clock_uncertainty -fall_from [get_clocks {RX_CLK}] -rise_to [get_clocks {RX_CLK}]  0.020  
set_clock_uncertainty -fall_from [get_clocks {RX_CLK}] -fall_to [get_clocks {RX_CLK}]  0.020  
set_clock_uncertainty -rise_from [get_clocks {inst|altpll_component|auto_generated|pll1|clk[0]}] -rise_to [get_clocks {CLK_FROM_DB_RX}] -setup 0.110  
set_clock_uncertainty -rise_from [get_clocks {inst|altpll_component|auto_generated|pll1|clk[0]}] -rise_to [get_clocks {CLK_FROM_DB_RX}] -hold 0.090  
set_clock_uncertainty -rise_from [get_clocks {inst|altpll_component|auto_generated|pll1|clk[0]}] -fall_to [get_clocks {CLK_FROM_DB_RX}] -setup 0.110  
set_clock_uncertainty -rise_from [get_clocks {inst|altpll_component|auto_generated|pll1|clk[0]}] -fall_to [get_clocks {CLK_FROM_DB_RX}] -hold 0.090  
set_clock_uncertainty -rise_from [get_clocks {inst|altpll_component|auto_generated|pll1|clk[0]}] -rise_to [get_clocks {inst|altpll_component|auto_generated|pll1|clk[0]}]  0.020  
set_clock_uncertainty -rise_from [get_clocks {inst|altpll_component|auto_generated|pll1|clk[0]}] -fall_to [get_clocks {inst|altpll_component|auto_generated|pll1|clk[0]}]  0.020  
set_clock_uncertainty -fall_from [get_clocks {inst|altpll_component|auto_generated|pll1|clk[0]}] -rise_to [get_clocks {CLK_FROM_DB_RX}] -setup 0.110  
set_clock_uncertainty -fall_from [get_clocks {inst|altpll_component|auto_generated|pll1|clk[0]}] -rise_to [get_clocks {CLK_FROM_DB_RX}] -hold 0.090  
set_clock_uncertainty -fall_from [get_clocks {inst|altpll_component|auto_generated|pll1|clk[0]}] -fall_to [get_clocks {CLK_FROM_DB_RX}] -setup 0.110  
set_clock_uncertainty -fall_from [get_clocks {inst|altpll_component|auto_generated|pll1|clk[0]}] -fall_to [get_clocks {CLK_FROM_DB_RX}] -hold 0.090  
set_clock_uncertainty -fall_from [get_clocks {inst|altpll_component|auto_generated|pll1|clk[0]}] -rise_to [get_clocks {inst|altpll_component|auto_generated|pll1|clk[0]}]  0.020  
set_clock_uncertainty -fall_from [get_clocks {inst|altpll_component|auto_generated|pll1|clk[0]}] -fall_to [get_clocks {inst|altpll_component|auto_generated|pll1|clk[0]}]  0.020  


#**************************************************************
# Set Input Delay
#**************************************************************



#**************************************************************
# Set Output Delay
#**************************************************************



#**************************************************************
# Set Clock Groups
#**************************************************************

set_clock_groups -logically_exclusive -group [get_clocks {CLOCK}] -group [get_clocks {RX_CLK}] 
set_clock_groups -logically_exclusive -group [get_clocks {CLOCK}] -group [get_clocks {CLK_FROM_DB_RX}] 
set_clock_groups -logically_exclusive -group [get_clocks {RX_CLK}] -group [get_clocks {CLK_FROM_DB_RX}] 


#**************************************************************
# Set False Path
#**************************************************************

set_false_path -from [get_keepers {*rdptr_g*}] -to [get_keepers {*ws_dgrp|dffpipe_ev8:dffpipe9|dffe10a*}]
set_false_path -from [get_keepers {*delayed_wrptr_g*}] -to [get_keepers {*rs_dgwp|dffpipe_dv8:dffpipe6|dffe7a*}]
set_false_path -from [get_keepers {udp_send:inst6|fifo_tx:inst|dcfifo:dcfifo_component|dcfifo_nmf1:auto_generated|delayed_wrptr_g[3]}] -to [get_keepers {udp_send:inst6|fifo_tx:inst|dcfifo:dcfifo_component|dcfifo_nmf1:auto_generated|rdemp_eq_comp_lsb_aeb}]
set_false_path -from [get_keepers {udp_send:inst6|fifo_tx:inst|dcfifo:dcfifo_component|dcfifo_nmf1:auto_generated|delayed_wrptr_g[1]}] -to [get_keepers {udp_send:inst6|fifo_tx:inst|dcfifo:dcfifo_component|dcfifo_nmf1:auto_generated|rdemp_eq_comp_lsb_aeb}]
set_false_path -from [get_keepers {udp_send:inst6|fifo_tx:inst|dcfifo:dcfifo_component|dcfifo_nmf1:auto_generated|delayed_wrptr_g[4]}] -to [get_keepers {udp_send:inst6|fifo_tx:inst|dcfifo:dcfifo_component|dcfifo_nmf1:auto_generated|rdemp_eq_comp_msb_aeb}]
set_false_path -from [get_keepers {udp_send:inst6|fifo_tx:inst|dcfifo:dcfifo_component|dcfifo_nmf1:auto_generated|delayed_wrptr_g[6]}] -to [get_keepers {udp_send:inst6|fifo_tx:inst|dcfifo:dcfifo_component|dcfifo_nmf1:auto_generated|rdemp_eq_comp_msb_aeb}]
set_false_path -from [get_keepers {udp_send:inst6|fifo_tx:inst|dcfifo:dcfifo_component|dcfifo_nmf1:auto_generated|delayed_wrptr_g[2]}] -to [get_keepers {udp_send:inst6|fifo_tx:inst|dcfifo:dcfifo_component|dcfifo_nmf1:auto_generated|rdemp_eq_comp_lsb_aeb}]
set_false_path -from [get_keepers {udp_send:inst6|fifo_tx:inst|dcfifo:dcfifo_component|dcfifo_nmf1:auto_generated|delayed_wrptr_g[0]}] -to [get_keepers {udp_send:inst6|fifo_tx:inst|dcfifo:dcfifo_component|dcfifo_nmf1:auto_generated|rdemp_eq_comp_lsb_aeb}]
set_false_path -from [get_keepers {udp_send:inst6|fifo_tx:inst|dcfifo:dcfifo_component|dcfifo_nmf1:auto_generated|delayed_wrptr_g[5]}] -to [get_keepers {udp_send:inst6|fifo_tx:inst|dcfifo:dcfifo_component|dcfifo_nmf1:auto_generated|rdemp_eq_comp_msb_aeb}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][18]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[15]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][17]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[15]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][18]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[14]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][17]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[14]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][17]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[13]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][18]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[12]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][17]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[12]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][18]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[10]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][17]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[10]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][18]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[11]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][17]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[11]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][19]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[15]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][17]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[7]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][21]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[15]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][20]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[15]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][18]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[9]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][19]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[14]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][19]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[13]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][17]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[9]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][18]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[18]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][20]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[14]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][20]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[13]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][17]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[8]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][18]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[17]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][21]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[14]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][19]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[12]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][17]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[18]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][17]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[17]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][20]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[12]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][18]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[16]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][21]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[12]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][19]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[10]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][17]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[16]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][20]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[10]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][17]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[6]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][19]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[11]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][22]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[15]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][20]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[11]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][19]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[9]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][18]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[8]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][22]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[14]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][24]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[15]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][20]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[9]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][19]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[18]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][21]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[13]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][2]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[15]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][19]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[17]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][23]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[15]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][22]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[13]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][22]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[12]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][20]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[18]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][21]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[17]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][21]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[18]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][20]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[17]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][2]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[14]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][19]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[16]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][2]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[13]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][17]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[5]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][18]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[7]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][1]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[15]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][0]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[15]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][16]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[15]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][20]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[16]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][21]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[16]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][2]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[12]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][21]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[10]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][1]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[14]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][0]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[14]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][16]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[14]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][1]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[13]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][0]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[13]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][16]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[13]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][24]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[18]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][3]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[15]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][2]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[10]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][21]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[11]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][25]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[18]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][23]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[18]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][20]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[8]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][1]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[12]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][0]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[12]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][16]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[12]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][3]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[14]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][3]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[13]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][26]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[18]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][4]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[15]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][19]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[8]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][17]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[4]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][27]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[18]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][2]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[11]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][21]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[9]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][25]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[15]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][3]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[12]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][23]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[14]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][24]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[14]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][22]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[18]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][22]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[17]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][23]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[17]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][0]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[11]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][16]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[11]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][24]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[17]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][22]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[16]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][25]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[17]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][23]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[16]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][18]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[6]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][23]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[12]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][26]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[15]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][24]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[16]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][0]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[10]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][16]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[10]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][1]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[11]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][25]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[16]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][24]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[12]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][4]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[12]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][26]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[17]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][18]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[5]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][22]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[11]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][25]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[14]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][0]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[9]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][16]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[9]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][0]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[8]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][16]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[8]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][23]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[13]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][0]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[6]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][16]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[6]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][3]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[11]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][24]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[13]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][1]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[10]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][28]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[18]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][1]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[9]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][4]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[11]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][19]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[7]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][0]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[7]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][16]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[7]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][27]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[15]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][0]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[5]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][16]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[5]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][19]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[6]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][1]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[8]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][26]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[16]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][5]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[12]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][1]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[7]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][0]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[18]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][16]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[18]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][27]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[17]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][4]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[14]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][3]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[10]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][26]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[14]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][1]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[6]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][19]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[5]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][0]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[16]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][16]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[16]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][25]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[12]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][0]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[17]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][16]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[17]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][22]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[10]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][4]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[10]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][2]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[9]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][2]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[8]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][5]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[15]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][23]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[11]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][1]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[5]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][5]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[11]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][18]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[4]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][28]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[17]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][3]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[9]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][20]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[7]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][6]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[15]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][1]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[18]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][5]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[14]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|crc[29]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|crc[12]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][4]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[13]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][21]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[8]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][25]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[13]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][29]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[18]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][1]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[17]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][24]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[11]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][27]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[16]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][28]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[15]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][1]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[16]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][6]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[14]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][8]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[15]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][27]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[14]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][2]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[18]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][3]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[18]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|crc[29]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|crc[7]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][0]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[4]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][16]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[4]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|crc[24]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|crc[7]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][5]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[10]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][8]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[14]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][2]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[7]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][18]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[13]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][7]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[15]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][7]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[14]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][9]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[15]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][3]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[17]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][2]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[17]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][3]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[16]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][4]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[18]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][2]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[16]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][4]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[17]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][4]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[16]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][5]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[13]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][6]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[12]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][4]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[9]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][7]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[13]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][7]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[12]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|crc[28]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|crc[6]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|crc[25]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|crc[6]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][5]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[18]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|crc[25]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|crc[12]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][6]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[13]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][5]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[17]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][6]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[11]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][22]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[9]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][5]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[16]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][3]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[8]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|crc[29]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|crc[6]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][9]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[14]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][10]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[15]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][26]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[13]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][7]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[18]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][5]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[9]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][7]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[17]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][26]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[12]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|crc[28]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|crc[5]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|crc[28]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|crc[16]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][7]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[16]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|crc[26]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|crc[6]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][23]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[10]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][29]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[15]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][6]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[18]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][2]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[6]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][4]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[8]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|crc[26]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|crc[12]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|crc[25]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|crc[9]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][7]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[11]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][6]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[17]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|crc[30]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|crc[5]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][28]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[14]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|crc[29]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|crc[5]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][25]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[11]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][6]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[16]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][8]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[18]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|crc[31]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|crc[24]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][21]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[7]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][20]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[6]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|crc[25]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|crc[13]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][29]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[17]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][28]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[16]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][8]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[17]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|crc[27]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|crc[5]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][8]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[16]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|crc[27]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|crc[29]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][8]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[13]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|crc[31]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|crc[5]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|crc[28]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|crc[12]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|crc[26]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|crc[24]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][22]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[8]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][3]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[7]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][6]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[10]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][10]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[14]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][24]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[10]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][0]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[3]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][17]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[3]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][11]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[15]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][2]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[5]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|crc[29]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|crc[31]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][8]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[12]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][1]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[4]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][30]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[18]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|crc[8]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|crc[16]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|crc[31]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|crc[1]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|crc[26]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|crc[9]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|crc[29]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|crc[16]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][5]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[8]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][16]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[3]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|crc[19]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|crc[27]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|i[3]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|crc[31]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][27]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[13]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][23]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[9]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|crc[26]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|crc[13]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|crc[29]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|crc[9]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|crc[30]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|crc[29]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|crc[31]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|crc[6]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|crc[1]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|crc[9]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|crc[24]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|crc[1]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][26]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[11]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|crc[25]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|crc[5]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][27]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[12]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|crc[29]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|crc[10]}]
set_false_path -from [get_keepers {udp_send:inst6|fifo_tx:inst|dcfifo:dcfifo_component|dcfifo_nmf1:auto_generated|rdptr_g[6]}] -to [get_keepers {udp_send:inst6|fifo_tx:inst|dcfifo:dcfifo_component|dcfifo_nmf1:auto_generated|wrfull_eq_comp_msb_mux_reg}]
set_false_path -from [get_keepers {udp_send:inst6|fifo_tx:inst|dcfifo:dcfifo_component|dcfifo_nmf1:auto_generated|rdptr_g[4]}] -to [get_keepers {udp_send:inst6|fifo_tx:inst|dcfifo:dcfifo_component|dcfifo_nmf1:auto_generated|wrfull_eq_comp_msb_mux_reg}]
set_false_path -from [get_keepers {udp_send:inst6|fifo_tx:inst|dcfifo:dcfifo_component|dcfifo_nmf1:auto_generated|rdptr_g[5]}] -to [get_keepers {udp_send:inst6|fifo_tx:inst|dcfifo:dcfifo_component|dcfifo_nmf1:auto_generated|wrfull_eq_comp_msb_mux_reg}]
set_false_path -from [get_keepers {udp_send:inst6|fifo_tx:inst|dcfifo:dcfifo_component|dcfifo_nmf1:auto_generated|rdptr_g[2]}] -to [get_keepers {udp_send:inst6|fifo_tx:inst|dcfifo:dcfifo_component|dcfifo_nmf1:auto_generated|wrfull_eq_comp_lsb_mux_reg}]
set_false_path -from [get_keepers {udp_send:inst6|fifo_tx:inst|dcfifo:dcfifo_component|dcfifo_nmf1:auto_generated|rdptr_g[0]}] -to [get_keepers {udp_send:inst6|fifo_tx:inst|dcfifo:dcfifo_component|dcfifo_nmf1:auto_generated|wrfull_eq_comp_lsb_mux_reg}]
set_false_path -from [get_keepers {udp_send:inst6|fifo_tx:inst|dcfifo:dcfifo_component|dcfifo_nmf1:auto_generated|rdptr_g[1]}] -to [get_keepers {udp_send:inst6|fifo_tx:inst|dcfifo:dcfifo_component|dcfifo_nmf1:auto_generated|wrfull_eq_comp_lsb_mux_reg}]
set_false_path -from [get_keepers {udp_send:inst6|fifo_tx:inst|dcfifo:dcfifo_component|dcfifo_nmf1:auto_generated|rdptr_g[3]}] -to [get_keepers {udp_send:inst6|fifo_tx:inst|dcfifo:dcfifo_component|dcfifo_nmf1:auto_generated|wrfull_eq_comp_lsb_mux_reg}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][9]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[18]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][9]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[17]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][10]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[18]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][11]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[18]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][9]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[13]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][6]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[9]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][23]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[8]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][11]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[17]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][9]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[16]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][12]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[18]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][24]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[9]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][10]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[17]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][22]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[7]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][4]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[7]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][30]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[17]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][29]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[16]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][7]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[10]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][3]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[6]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][31]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[18]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][19]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[4]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][10]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[16]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][25]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[10]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][9]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[12]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][20]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[5]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][21]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[6]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][30]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[15]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][7]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[9]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][28]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[13]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][29]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[14]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][12]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[17]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][5]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[7]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][10]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[13]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][13]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[18]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][6]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[8]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][11]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[16]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][31]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[17]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][18]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[3]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][24]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[8]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][30]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[16]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][2]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[4]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][3]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[5]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][12]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[15]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][11]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[14]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][8]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[11]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][8]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[10]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][4]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[6]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][27]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[11]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][23]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[7]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][31]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[15]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][20]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[4]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|datain_reg[128]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|crc[6]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][10]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[12]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][1]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[3]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][26]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[10]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][25]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[9]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][22]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[6]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|crc[25]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|crc[24]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][13]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[17]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|crc[24]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|crc[10]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][28]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[12]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|crc[25]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|crc[1]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][14]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[18]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][21]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[5]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][8]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[9]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][7]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[8]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|crc[31]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|crc[14]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|crc[30]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|crc[6]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|datain_reg[129]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|crc[6]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][12]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[16]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][19]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[3]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][6]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[7]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][30]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[14]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|crc[30]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|crc[28]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|crc[26]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|crc[10]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|datain_reg[131]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|crc[6]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][17]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[2]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|crc[25]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|crc[17]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|crc[28]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|crc[30]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][11]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[13]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][31]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[16]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|crc[26]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|crc[14]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|crc[30]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|crc[17]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][9]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[11]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|crc[28]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|crc[9]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|datain_reg[175]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|crc[1]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|crc[25]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|crc[3]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|crc[9]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|crc[17]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|datain_reg[138]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|crc[6]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|crc[20]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|crc[28]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|crc[26]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|crc[25]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|datain_reg[114]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|crc[6]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|crc[30]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|crc[12]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|datain_reg[59]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|crc[8]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|datain_reg[133]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|crc[6]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|datain_reg[91]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|crc[9]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][3]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[4]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|datain_reg[130]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|crc[6]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[1][29]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[13]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|crc[29]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|crc[13]}]
set_false_path -from [get_keepers {udp_send:inst6|ipsend:inst17|ip_header[2][13]}] -to [get_keepers {udp_send:inst6|ipsend:inst17|check_buffer[15]}]
set_false_path -from [get_keepers {udp_receive:inst17|ddr_in:b2v_inst1|altddio_in:ALTDDIO_IN_component|ddio_in_6ef:auto_generated|input_cell_h[2]}] -to [get_keepers {udp_receive:inst17|ipreceive:b2v_inst|goodudpframe}]
set_false_path -from [get_keepers {udp_receive:inst17|ddr_in:b2v_inst1|altddio_in:ALTDDIO_IN_component|ddio_in_6ef:auto_generated|input_latch_l[1]}] -to [get_keepers {udp_receive:inst17|ipreceive:b2v_inst|goodudpframe}]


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

