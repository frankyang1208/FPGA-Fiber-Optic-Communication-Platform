#------------------GLOBAL--------------------#
set_global_assignment -name RESERVE_ALL_UNUSED_PINS "AS INPUT TRI-STATED"
set_global_assignment -name ENABLE_INIT_DONE_OUTPUT OFF

#Ê±ÖÓÒý½Å
#set_location_assignment	PIN_90	-to CLOCK
set_location_assignment	PIN_25	-to CLOCK
 

#TEST PINS
set_location_assignment	PIN_1	-to TP4
set_location_assignment	PIN_76	-to TP5
set_location_assignment	PIN_75	-to TP6
set_location_assignment	PIN_55	-to TP7


#RGMII PINS
set_location_assignment	PIN_69	-to RGMII_OUT[0]
set_location_assignment	PIN_70	-to RGMII_OUT[1]
set_location_assignment	PIN_71	-to RGMII_OUT[2]
set_location_assignment	PIN_72	-to RGMII_OUT[3]
set_location_assignment	PIN_67	-to TX_CTRL
set_location_assignment	PIN_68	-to TX_CLK

set_location_assignment	PIN_83	-to RGMII_IN[0]
set_location_assignment	PIN_84	-to RGMII_IN[1]
set_location_assignment	PIN_85	-to RGMII_IN[2]
set_location_assignment	PIN_86	-to RGMII_IN[3]
set_location_assignment	PIN_87	-to RX_CTRL
set_location_assignment	PIN_88	-to RX_CLK


set_location_assignment	PIN_80	-to RESET_N

set_location_assignment	PIN_77	-to FIBERLED

set_location_assignment	PIN_34	  -to ALARM

set_location_assignment	PIN_38	-to OUTPUT_STATUS[0]
set_location_assignment	PIN_39	-to OUTPUT_STATUS[1]
set_location_assignment	PIN_46	-to OUTPUT_STATUS[2]
set_location_assignment	PIN_49	-to OUTPUT_STATUS[3]
set_location_assignment	PIN_50	-to OUTPUT_STATUS[4]
set_location_assignment	PIN_51	-to OUTPUT_STATUS[5]
set_location_assignment	PIN_52	-to OUTPUT_STATUS[6]
set_location_assignment	PIN_53	-to OUTPUT_STATUS[7]

set_location_assignment	PIN_128	-to OUTPUT_LED[0]
set_location_assignment	PIN_132	-to OUTPUT_LED[1]
set_location_assignment	PIN_135	-to OUTPUT_LED[2]
set_location_assignment	PIN_137 -to OUTPUT_LED[3]

set_location_assignment	PIN_129	-to OUTPUT_LED[4]
set_location_assignment	PIN_133	-to OUTPUT_LED[5]
set_location_assignment	PIN_136	-to OUTPUT_LED[6]
set_location_assignment	PIN_138	-to OUTPUT_LED[7]

