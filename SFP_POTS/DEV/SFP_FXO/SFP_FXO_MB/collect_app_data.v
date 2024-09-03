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

module collect_app_data(
              input              clk,
              //input  [3:0]       board,  
				  input              rdy,
				  //input              busy4wire,
				  //input              busypots,
				  //input  [7:0]       dataio,  //8 channel
				  input  [39:0]      data, //4-20's every channel has 16bit data, and 4wire is 48bits, pots is 48 bits two
				  //input  [47:0]      data4wire, //every channel has 8bit data and 1bit M(ouse) signal, 9*4 + 8(1 BYTE SN) = 44 bits + 4 bits(PAD) = 48 bits
				  //input  [47:0]      datapots, //every channel has 10bit data (8bit data and 2 wire signals), 10 *4 + 8(1 BYTE SN)  = 48 bits 
				  
				  input              gmii_full,
				              
				  //output reg         reqio,
				  output reg         rdreq,
				  //output reg         req4wire,
				  //output reg         reqpots, 
				  output reg         gmii_wrreq,
				  output reg [175:0] dataout,              //raw data will be sent out
              output reg         test				  
	  );

reg [1:0] state;
reg [7:0] relaystatus;
reg [7:0] sn_wire;
reg [7:0] sn_pots;

localparam st_req       = 2'b00,
          st_collect   = 2'b01;

initial
  begin
     rdreq = 0;   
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
            if (!gmii_full && rdy)
              begin
                  rdreq <= 1'b1;
                  state <= st_collect;
              end
				 test <= 0;
            gmii_wrreq <= 1'b0;
       end
     st_collect:
       begin
			dataout[175:0] <= {data[39:0], sn_pots[7:0], 124'b0,4'h6};
			rdreq <= 1'b0;
            gmii_wrreq <= 1'b1;
            sn_pots <= sn_pots + 1'b1;
			test <= 1;
            state <= st_req;
       end
     default:
         state <= st_req;
     endcase
end

endmodule