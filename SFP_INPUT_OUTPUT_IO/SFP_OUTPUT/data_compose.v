`timescale 1ns / 1ps
`define board_input  0
`define board_output 1
`define board_adc    2
`define board_dac    3
`define board_4wire  4
`define board_fxs    5
`define board_fxo    6

`define CRC_WIDTH         32
`define INPUT_DATA_WIDTH  8

/****************************************/
//      gmii udp data receive           //
/****************************************/
module data_compose(
            input      [3:0]   board,
			input      [39:0]  data_in_40,
			input      [63:0]  data_in_64,

            output reg [63:0]  data_out
);


always@(*)
begin
    if (board == `board_fxs || board == `board_fxo)
        data_out = {24'b0, data_in_40};
    else 
        data_out = data_in_64;	
end

  
endmodule
