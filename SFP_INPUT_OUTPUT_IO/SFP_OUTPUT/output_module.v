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
   
   output reg rdreq,
   //input [3:0] board,
   input        rst_n,
   input        conn,
   
   input [47:0] rxdata,
   input        valid,
   input        clk
);


assign led   = conn? input_states : 8'b0; 
assign relay = conn? input_states : 8'h0;

localparam
     read_req =  2'b01,
	 read_data = 2'b10;
	 
reg [7:0]  input_states;
reg [1:0]  state;

always @(posedge clk or negedge rst_n)  
begin
    if (!rst_n) begin
	    input_states <= 8'b0;
	    rdreq <= 1'b0;
		state <= read_req;
	end
	else begin
	    case (state)
		read_req: begin
		    if (valid) begin
		        rdreq <= 1'b1;
				state <= read_data;
		    end
		    else begin
		        rdreq <= 1'b0;
		    end
		end
		read_data: begin
		    rdreq <= 1'b0;
		    input_states[7:0] <= rxdata[11:4];   
		    state <= read_req;
		end
		endcase
    end	
end



endmodule