`timescale 1ns / 1ps

`define board_input  0
`define board_output 1
`define board_adc    2
`define board_dac    3
`define board_4wire  4
`define board_fxs    5
`define board_fxo    6

module output_module(
   output wire [7:0] led,
   output [7:0] relay,
   input [3:0] board,
   input       conn,
   input [7:0] rxdata
);

assign led   = (board == `board_output && conn)? rxdata : 8'b0; 
assign relay = (board == `board_output && conn)? rxdata : 8'h0;
/***
always @(*)
begin
         if (board == `board_output)
          begin
            if (conn)
            begin
               led[0]  = ~rxdata[0] ;
               led[1]  = ~rxdata[1] ;
               led[2]  = ~rxdata[2] ;
               led[3]  = ~rxdata[3] ;
               led[4]  = ~rxdata[4] ;
               led[5]  = ~rxdata[5] ;
               led[6]  = ~rxdata[6] ;
               led[7]  = ~rxdata[7] ;
               relay   = rxdata;
            end
            else 
            begin
               led[7:0]  = 8'b0 ;
               relay[7:0]  = 8'hff;            
            end
          end
          else 
            begin
               led[7:0] = 8'hz;
               relay = 8'h0;
            end
           
end 
***/
endmodule