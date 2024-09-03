`timescale 1ns / 1ps
`define board_input  0
`define board_output 1
`define board_adc    2
`define board_dac    3
`define board_4wire  4
`define board_fxs    5
`define board_fxo    6

module sender_fxs_fxo(
           input [3:0] sender,
		   //output reg  g,
           output reg  fxs_fxo
           	);

always@(*)
begin
    //if (sender == `board_fxs || sender == `board_fxo) 
	//    g <= 1'b1;
	//else 
	//    g <= 1'b0;
    if (sender == `board_fxs)
        fxs_fxo <= 1'b0;
    else if (sender == `board_fxo)
	    fxs_fxo <= 1'b1; 
    else  
	     fxs_fxo <= 1'b0;
end

endmodule 

          
