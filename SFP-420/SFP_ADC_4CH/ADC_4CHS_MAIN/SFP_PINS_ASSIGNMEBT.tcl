#------------------GLOBAL--------------------#
set_global_assignment -name RESERVE_ALL_UNUSED_PINS "AS INPUT TRI-STATED"
set_global_assignment -name ENABLE_INIT_DONE_OUTPUT OFF

#Ê±ÖÓÒý½Å
set_location_assignment	PIN_25	-to CLOCK
#set_location_assignment	PIN_90	-to CLOCK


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

#set_location_assignment	PIN_73	-to MDIO
#set_location_assignment	PIN_74	-to MDC

#set_location_assignment	PIN_75	-to ETHER_LED2
#set_location_assignment	PIN_76	-to ETHER_LED1
set_location_assignment	PIN_77	-to FIBERLED


#CONFIG PINS
#set_location_assignment	PIN_66	-to ID_SELECT1
#set_location_assignment	PIN_65	-to ID_SELECT2
#set_location_assignment	PIN_59	-to ID_SELECT3
#set_location_assignment	PIN_60	-to ID_SELECT4

#set_location_assignment	PIN_59	-to LED0
#set_location_assignment	PIN_58	-to LED1
#set_location_assignment	PIN_55	-to LED2

#ALARM
set_location_assignment	PIN_34	  -to ALARM

#PIN_MUX
#set_location_assignment	PIN_2	  -to IO_PIN2
#set_location_assignment	PIN_3  	-to IO_PIN3
#set_location_assignment	PIN_7 	-to IO_PIN7
#set_location_assignment	PIN_10	-to IO_PIN10
#set_location_assignment	PIN_28	-to IO_PIN28
#set_location_assignment	PIN_30	-to IO_PIN30


#set_location_assignment	PIN_33	-to SPI_MOSI_POTS
#set_location_assignment	PIN_33	-to RX_PIN1
#set_location_assignment	PIN_58	-to RX_PIN2
#set_location_assignment	PIN_28	-to RX_PIN3
#set_location_assignment	PIN_10	-to RX_PIN4

#set_location_assignment	PIN_32	-to SPI_SCK_POTS
#set_location_assignment	PIN_32	-to TX_PIN1
#set_location_assignment	PIN_144	-to TX_PIN2
#set_location_assignment	PIN_38	-to TX_PIN3
#set_location_assignment	PIN_39	-to TX_PIN4

set_location_assignment	PIN_115	-to RX_PIN
set_location_assignment	PIN_111	-to CLK_RX

set_location_assignment	PIN_141	-to CONNECTION

#SPI
#set_location_assignment	PIN_38	-to SPI_MOSI_MAIN 
#set_location_assignment	PIN_39	-to SPI_SCK_MAIN  
#set_location_assignment	PIN_42	-to SPI_CS_MAIN   
#set_location_assignment	PIN_44	-to POTS_SENDER
#set_location_assignment	PIN_143	-to CONNECTION  
#set_location_assignment	PIN_144	-to FXS_CS
  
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

#set_location_assignment	PIN_106	-to IO_PIN106
#set_location_assignment	PIN_111	-to IO_PIN111

#set_location_assignment	PIN_114	-to IO_PIN114
#set_location_assignment	PIN_115	-to IO_PIN115
#set_location_assignment	PIN_119	-to IO_PIN119
#set_location_assignment	PIN_120	-to IO_PIN120
#set_location_assignment	PIN_121	-to IO_PIN121
#set_location_assignment	PIN_124	-to IO_PIN124
#set_location_assignment	PIN_125	-to IO_PIN125
#set_location_assignment	PIN_126	-to IO_PIN126
#set_location_assignment	PIN_127	-to IO_PIN127


#set_location_assignment	PIN_128	-to SPI_MOSI
#set_location_assignment	PIN_129	-to SPI_MISO
#set_location_assignment	PIN_132	-to SPI_SCK
#set_location_assignment	PIN_133	-to SPI_CS
#set_location_assignment	PIN_135	-to SENDER
#set_location_assignment	PIN_136	-to IO_PIN136
#set_location_assignment	PIN_137	-to IO_PIN137
#set_location_assignment	PIN_138	-to IO_PIN138
#set_location_assignment	PIN_141	-to IO_PIN141
#set_location_assignment	PIN_142	-to IO_PIN142
#set_location_assignment	PIN_143	-to IO_PIN143
#set_location_assignment	PIN_144	-to IO_PIN144

