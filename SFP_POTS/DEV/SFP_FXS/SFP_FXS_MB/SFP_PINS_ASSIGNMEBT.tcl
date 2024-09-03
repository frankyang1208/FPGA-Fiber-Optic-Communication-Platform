#------------------GLOBAL--------------------#
set_global_assignment -name RESERVE_ALL_UNUSED_PINS "AS INPUT TRI-STATED"
set_global_assignment -name ENABLE_INIT_DONE_OUTPUT OFF

#Ê±ÖÓÒý½Å
#set_location_assignment	PIN_23	-to CLOCK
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

set_location_assignment	PIN_83	-to RGMII_IN[0]
set_location_assignment	PIN_84	-to RGMII_IN[1]
set_location_assignment	PIN_85	-to RGMII_IN[2]
set_location_assignment	PIN_86	-to RGMII_IN[3]
set_location_assignment	PIN_87	-to RX_CTRL
set_location_assignment	PIN_88	-to RX_CLK


set_location_assignment	PIN_80	-to RESET_N

set_location_assignment	PIN_77	-to FIBERLED


#CONFIG PINS
#set_location_assignment	PIN_66	-to ID_SELECT1
#set_location_assignment	PIN_65	-to ID_SELECT2
#set_location_assignment	PIN_59	-to ID_SELECT3
#set_location_assignment	PIN_60	-to ID_SELECT4

#ALARM
set_location_assignment	PIN_34	  -to ALARM

set_location_assignment	PIN_33	-to RX_PIN
set_location_assignment	PIN_32	-to TX_PIN
set_location_assignment	PIN_31	-to CLK_RX_FROM_DB
set_location_assignment	PIN_2	-to CLK_TX_TO_DB

#SPI
#set_location_assignment	PIN_38	-to SPI_MOSI_MAIN 
#set_location_assignment	PIN_39	-to SPI_SCK_MAIN  
#set_location_assignment	PIN_42	-to SPI_CS_MAIN   
set_location_assignment	PIN_44	-to POTS_SENDER
set_location_assignment	PIN_143	-to CONNECTION  
 
#set_location_assignment	PIN_46	-to IO_PIN46
#set_location_assignment	PIN_49	-to IO_PIN49
#set_location_assignment	PIN_50	-to IO_PIN50
#set_location_assignment	PIN_51	-to IO_PIN51
#set_location_assignment	PIN_52	-to IO_PIN52
#set_location_assignment	PIN_53	-to IO_PIN53
#set_location_assignment	PIN_54	-to IO_PIN54

#set_location_assignment	PIN_98	-to IO_PIN98
#set_location_assignment	PIN_99	-to IO_PIN99
#set_location_assignment	PIN_101	-to IO_PIN101
#set_location_assignment	PIN_103	-to IO_PIN103

#set_location_assignment	PIN_100	-to IO_PIN100
#set_location_assignment	PIN_104	-to IO_PIN104
#set_location_assignment	PIN_105	-to IO_PIN105
#set_location_assignment	PIN_106	-to IO_PIN106

#set_location_assignment	PIN_128	-to SPI_MOSI
#set_location_assignment	PIN_129	-to SPI_MISO
#set_location_assignment	PIN_132	-to SPI_SCK
#set_location_assignment	PIN_133	-to SPI_CS
#set_location_assignment	PIN_135	-to SENDER
#set_location_assignment	PIN_136	-to IO_PIN136
#set_location_assignment	PIN_137	-to IO_PIN137
#set_location_assignment	PIN_143	-to IO_PIN143
#set_location_assignment	PIN_144	-to IO_PIN144

