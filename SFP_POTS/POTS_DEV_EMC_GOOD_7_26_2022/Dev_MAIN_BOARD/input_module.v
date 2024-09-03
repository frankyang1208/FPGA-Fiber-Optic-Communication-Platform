`timescale 1ns / 1ps

`define board_input  0
`define board_output 1
`define board_adc    2
`define board_dac    3
`define board_4wire  4
`define board_fxs    5
`define board_fxo    6

module input_module(
        output reg [7:0] status,
        output reg [7:0] led,
        input      [3:0] board,
        input      [7:0] inputdata
);

//assign status   = (board == `board_input)? inputdata : 8'b0; 
//assign led      = (board == `board_input)? inputdata : 8'b0;



always @(*)
begin
        if (board == `board_input)
        begin
            status = inputdata;
            led = ~inputdata;
        end
        else
        begin 
            status = 8'h0;
            led = 8'h0;
        end
end 

endmodule