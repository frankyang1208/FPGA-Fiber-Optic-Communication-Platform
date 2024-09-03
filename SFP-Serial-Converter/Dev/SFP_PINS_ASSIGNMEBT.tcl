#------------------GLOBAL--------------------#
set_global_assignment -name RESERVE_ALL_UNUSED_PINS "AS INPUT TRI-STATED"
set_global_assignment -name ENABLE_INIT_DONE_OUTPUT OFF

#Ê±ÖÓÒý½Å
#set_location_assignment	PIN_90	-to CLOCK
set_location_assignment	PIN_25	-to CLOCK


#TEST PINS
set_location_assignment	PIN_1	-to TP4
set_location_assignment	PIN_75	-to TP6
set_location_assignment	PIN_76	-to TP5
set_location_assignment	PIN_55	-to TP7


#RGMII PINS
set_location_assignment	PIN_69	-to RGMII_OUT[0]
set_location_assignment	PIN_70	-to RGMII_OUT[1]
set_location_assignment	PIN_71	-to RGMII_OUT[2]
set_location_assignment	PIN_72	-to RGMII_OUT[3]
set_location_assignment	PIN_67	-to TX_CTRL
set_location_assignment	PIN_68	-to TX_CLK
#set_location_assignment	PIN_43	-to TX_CLK  PIN43 is the PLL1_CLKOUTp

set_location_assignment	PIN_83	-to RGMII_IN[0]
set_location_assignment	PIN_84	-to RGMII_IN[1]
set_location_assignment	PIN_85	-to RGMII_IN[2]
set_location_assignment	PIN_86	-to RGMII_IN[3]
set_location_assignment	PIN_87	-to RX_CTRL
set_location_assignment	PIN_88	-to RX_CLK


set_location_assignment	PIN_80	-to RESET_N

set_location_assignment	PIN_77	-to FIBERLED

#ALARM
set_location_assignment	PIN_34	  -to ALARM

set_location_assignment	PIN_119	-to NORMAL_RING
set_location_assignment	PIN_120	-to DELAY

#RS232
set_location_assignment	PIN_133	-to RX232
set_location_assignment	PIN_121	-to TX232

#485-2W
set_location_assignment	PIN_38	-to INPUT2W
set_location_assignment	PIN_39	-to INPUT2W_EN
set_location_assignment	PIN_32	-to OUTPUT2W
set_location_assignment	PIN_33	-to OUTPUT2W_EN

#485-4W
set_location_assignment	PIN_44	-to INPUT4W
set_location_assignment	PIN_51	-to INPUT4W_EN
set_location_assignment	PIN_10	-to OUTPUT4W
set_location_assignment	PIN_11	-to OUTPUT4W_EN

set_location_assignment	PIN_106	-to TX_LED
set_location_assignment	PIN_115	-to RX_LED

set_location_assignment	PIN_114	-to SWITCH24
#set_location_assignment	PIN_114	-to SWITCH24

set_location_assignment	PIN_105	-to CONNECTION


