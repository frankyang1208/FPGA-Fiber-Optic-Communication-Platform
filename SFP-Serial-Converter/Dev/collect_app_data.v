`timescale 1ns / 1ps
/************************************************************************************/
//      Collecting application data from different module (IO, ADC, 4-wire data, POTS)
/************************************************************************************/

`define board_input  0
`define board_output 1
`define board_adc    2
`define board_dac    3
`define board_4wire  4
`define board_fxs    5
`define board_fxo    6
`define board_serial 7

module collect_app_data(
        input              clk,
        input  [3:0]       board,  
		input              spi_rdy,
		input  [63:0]      data, //4-20's every channel has 16bit data, and 4wire is 48bits, pots is 48 bits two
		
		input              gmii_full,
		            
		output reg         spi_rd_req,
		output reg         gmii_wrreq,
		output reg [175:0] dataout,              //raw data will be sent out
        output reg         test				  
	  );

reg [1:0] state;
reg [7:0] sn_wire;
reg [7:0] sn_pots;

parameter st_req       = 2'b00,
          st_collect   = 2'b01;

initial
  begin
     spi_rd_req = 0;   
     dataout  = 176'd0; 
     state    = 0; 
     gmii_wrreq = 0;
     sn_wire = 0;
     sn_pots = 0;
 end

always@(negedge clk)
begin		
   case(state)
     st_req:
       begin
            if (!gmii_full)
            begin
                state <= st_collect; 
            end
            gmii_wrreq <= 1'b0;
       end
     st_collect:
       begin
			dataout[175:0] <= {data[63:24], sn_pots[7:0], 48'b0, 64'b0, 8'b0, 4'h5, 4'b0111}; //40 bits app-data
			///dataout[175:0] <= {40'h1234_5678_9a, sn_pots[7:0], 48'b0, 64'b0, 8'b0, 4'h5, board[3:0]};
			spi_rd_req <= 1'b0;
            gmii_wrreq <= 1'b1;
            sn_pots <= sn_pots + 1'b1;
			test <= 1;
            state <= st_req;
           //gmii_wrreq <= 1'b1;       
       end
     default:
         state <= st_req;
     endcase
end

endmodule