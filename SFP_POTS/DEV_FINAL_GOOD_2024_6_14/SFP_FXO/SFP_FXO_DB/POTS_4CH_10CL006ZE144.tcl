#------------------GLOBAL--------------------#
set_global_assignment -name RESERVE_ALL_UNUSED_PINS "AS INPUT TRI-STATED"
set_global_assignment -name ENABLE_INIT_DONE_OUTPUT OFF

set_location_assignment	PIN_77	-to FXS_CS

#时钟引脚
set_location_assignment	PIN_23	-to CLOCK

set_location_assignment	PIN_142	-to MC
set_location_assignment	PIN_141	-to MCX
set_location_assignment	PIN_138	-to MCR

set_location_assignment	PIN_1	-to RC_CH[0]
set_location_assignment	PIN_2	-to SHK1_CH1
set_location_assignment	PIN_3	-to SHK2_CH1
set_location_assignment	PIN_7	-to DX_CH[0]
set_location_assignment	PIN_10	-to FSX_CH[0]
set_location_assignment	PIN_11	-to FSR_CH[0]
set_location_assignment	PIN_28	-to DR_CH[0]



set_location_assignment	PIN_124	-to RC_CH[1]
set_location_assignment	PIN_31	-to SHK1_CH2
set_location_assignment	PIN_32	-to SHK2_CH2
set_location_assignment	PIN_33	-to DX_CH[1]
set_location_assignment	PIN_34	-to FSX_CH[1]
set_location_assignment	PIN_38	-to FSR_CH[1]
set_location_assignment	PIN_39	-to DR_CH[1]


set_location_assignment	PIN_42	-to RC_CH[2]
set_location_assignment	PIN_43	-to SHK1_CH3
set_location_assignment	PIN_44	-to SHK2_CH3
set_location_assignment	PIN_46	-to DX_CH[2]
set_location_assignment	PIN_49	-to FSX_CH[2]
set_location_assignment	PIN_50	-to FSR_CH[2]
set_location_assignment	PIN_51	-to DR_CH[2]

set_location_assignment	PIN_52	-to RC_CH[3]
set_location_assignment	PIN_53	-to SHK1_CH4
set_location_assignment	PIN_54	-to SHK2_CH4
set_location_assignment	PIN_55	-to DX_CH[3]
set_location_assignment	PIN_58	-to FSX_CH[3]
set_location_assignment	PIN_59	-to FSR_CH[3]
set_location_assignment	PIN_60	-to DR_CH[3]

set_location_assignment	PIN_129	-to CH1_CUT
set_location_assignment	PIN_132	-to CH2_CUT
set_location_assignment	PIN_133	-to CH3_CUT
set_location_assignment	PIN_135	-to CH4_CUT



#LED对应的引脚
set_location_assignment	PIN_73	-to LED[0]
set_location_assignment	PIN_74	-to LED[1]
set_location_assignment	PIN_75	-to LED[2]
set_location_assignment	PIN_76	-to LED[3]


#SPI
#set_location_assignment	PIN_65	-to SPI_MOSI_POTS
set_location_assignment	PIN_65	-to TX_PIN
#set_location_assignment	PIN_66	-to SPI_SCK_POTS
set_location_assignment	PIN_66	-to RX_PIN
set_location_assignment	PIN_67	-to CLK_TX
set_location_assignment	PIN_106	-to CLK_RX
#set_location_assignment	PIN_80	-to SPI_MOSI_MAIN
#set_location_assignment	PIN_84	-to SPI_SCLK_MAIN
#set_location_assignment	PIN_85	-to SPI_CS_MAIN


#set_location_assignment	PIN_68	-to SPI_CS
#set_location_assignment	PIN_86	-to SPI_CS_MAIN
#set_location_assignment	PIN_69	-to SENDER
set_location_assignment	PIN_87	-to SENDER
#set_location_assignment	PIN_70	-to CONNECTION
set_location_assignment	PIN_100	-to CONNECTION
#set_location_assignment	PIN_71	-to FXS_CS
#set_location_assignment	PIN_105	-to FXS_CS


set_location_assignment	PIN_125	-to TP5
set_location_assignment	PIN_126	-to TP6
set_location_assignment	PIN_127 -to TP7
set_location_assignment	PIN_128 -to TP8


#set_location_assignment	PIN_115	-to TEST0
#set_location_assignment	PIN_114	-to TEST1

#set_location_assignment	PIN_125	-to TEST4
#set_location_assignment	PIN_124	-to TEST3
#set_location_assignment	PIN_121	-to TEST2

#set_location_assignment	PIN_120	-to SCLK
#set_location_assignment	PIN_119	-to SSEL


#set_location_assignment	PIN_70	-to UNUSED5
#set_location_assignment	PIN_71	-to UNUSED6
#set_location_assignment	PIN_72	-to UNUSED7

#set_location_assignment	PIN_84	-to UNUSED8
#set_location_assignment	PIN_85	-to UNUSED9
#set_location_assignment	PIN_86	-to UNUSED10
#set_location_assignment	PIN_87	-to UNUSED11
#set_location_assignment	PIN_100	-to UNUSED12
#set_location_assignment	PIN_104	-to UNUSED13
#set_location_assignment	PIN_105	-to UNUSED14
#set_location_assignment	PIN_106	-to UNUSED15
#set_location_assignment	PIN_143	-to UNUSED16 
#set_location_assignment	PIN_144	-to UNUSED17

#set_location_assignment	PIN_110	-to UNUSED18
#set_location_assignment	PIN_111	-to UNUSED19

