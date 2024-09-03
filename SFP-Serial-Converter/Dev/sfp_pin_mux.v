`timescale 1ns / 1ps
`define board_input  0
`define board_output 1
`define board_adc    2
`define board_dac    3
`define board_4wire  4
`define board_fxs    5
`define board_fxo    6

module sfp_pin_mux(
     input       [3:0]     board,
     
     //test pins
     input                 test,
     input       [7:0]     test_data,
     
     //input board
     input       [7:0]     input_led_pins,
     output      [7:0]     input_pins,
     
     //output board
     input       [7:0]     output_led_pins,
     input       [7:0]     output_pins,
     
     inout       [7:0]     io,
                                
     output reg           led1_led1_m1led,
     output reg           led2_led2_m2led,
     output reg           led3_led3_m3led,
     output reg           led4_led4_m4led,
     output reg           led5_mcx_mcx,
     output reg           led6_mc_mc,
     output reg           led7_mcr_mcr,
     output reg           led8_n_n 
     

     );


assign input_pins = (board == `board_input)? io: 8'bz;      
assign io = (board == `board_output)? output_pins : 8'bz; 
                
always@(*)
begin
    if (test)
       begin
           led1_led1_m1led   =  test_data[0];
           led2_led2_m2led   =  test_data[1];
           led3_led3_m3led   =  test_data[2];
           led4_led4_m4led   =  test_data[3];
           led5_mcx_mcx      =  test_data[4];
           led6_mc_mc        =  test_data[5];
           led7_mcr_mcr      =  test_data[6];
           led8_n_n          =  test_data[7];      
       end
     else 
       begin
           if (board == `board_input)
           begin
               led1_led1_m1led  =  input_led_pins[0];
               led2_led2_m2led  =  input_led_pins[1];
               led3_led3_m3led  =  input_led_pins[2];
               led4_led4_m4led  =  input_led_pins[3];
               led5_mcx_mcx     =  input_led_pins[4];
               led6_mc_mc       =  input_led_pins[5];
               led7_mcr_mcr     =  input_led_pins[6];
               led8_n_n         =  input_led_pins[7];
               //input_pins[7:0]  =  io[7:0];
           end
           else if (board == `board_output)
           begin
               led1_led1_m1led   =  output_led_pins[0];
               led2_led2_m2led   =  output_led_pins[1];
               led3_led3_m3led   =  output_led_pins[2];
               led4_led4_m4led   =  output_led_pins[3];
               led5_mcx_mcx      =  output_led_pins[4];
               led6_mc_mc        =  output_led_pins[5];
               led7_mcr_mcr      =  output_led_pins[6];
               led8_n_n          =  output_led_pins[7];
               //io[7:0]           =  output_pins[7:0];
           end
           else 
           begin
               led1_led1_m1led   =  1'bz;
               led2_led2_m2led   =  1'bz;
               led3_led3_m3led   =  1'bz;
               led4_led4_m4led   =  1'bz;
               led5_mcx_mcx      =  1'bz;
               led6_mc_mc        =  1'bz;
               led7_mcr_mcr      =  1'bz;
               led8_n_n          =  1'bz;
           end
       end

end

endmodule