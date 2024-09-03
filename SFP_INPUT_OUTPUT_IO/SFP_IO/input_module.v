`timescale 1ns / 1ps

module input_module(
        output reg [3:0] led,
        input      [3:0] inputdata
);

//assign status   = (board == `board_input)? inputdata : 8'b0; 
//assign led      = (board == `board_input)? inputdata : 8'b0;



always @(*)
begin
    led = ~inputdata;
end 

endmodule