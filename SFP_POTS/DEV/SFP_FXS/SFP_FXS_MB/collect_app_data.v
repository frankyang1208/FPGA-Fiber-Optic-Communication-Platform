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
              input  [3:0]       board,  
				  input              spi_rdy,
				  //input              busy4wire,
				  //input              busypots,
				  input  [7:0]       dataio,  //8 channel
				  input  [63:0]      data, //4-20's every channel has 16bit data, and 4wire is 48bits, pots is 48 bits two
				  //input  [47:0]      data4wire, //every channel has 8bit data and 1bit M(ouse) signal, 9*4 + 8(1 BYTE SN) = 44 bits + 4 bits(PAD) = 48 bits
				  //input  [47:0]      datapots, //every channel has 10bit data (8bit data and 2 wire signals), 10 *4 + 8(1 BYTE SN)  = 48 bits 
				  
				  input              gmii_full,
				              
				  //output reg         reqio,
				  output reg         spi_rd_req,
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
           if (board == `board_input)
             begin
                 if (!gmii_full)
                   begin
                       state <= st_collect; 
                       relaystatus[7:0] <= {~dataio[7],~dataio[6],~dataio[5],~dataio[4],~dataio[3],~dataio[2],~dataio[1],~dataio[0]};
                   end
             end
           else if (board == `board_output || board == `board_dac)
             begin
                 if (!gmii_full)
                   begin
                       state <= st_collect; 
                   end
             end  
           else if (board == `board_adc || board == `board_4wire || board == `board_fxs || board == `board_fxo) 
             begin
                 if (!gmii_full && spi_rdy)
                   begin
                       spi_rd_req <= 1'b1;
                       state <= st_collect;
                   end
						 test <= 0;
             end 
           gmii_wrreq <= 1'b0;
       end
     st_collect:
       begin
           if (board == `board_input)
             begin
                 dataout[175:0] <= {48'h0, 48'h0, 64'h0, relaystatus[7:0], 4'b0, board[3:0]};
                 //dataout[159:0] <= {160'h5555555555555555555555555555555555555555};
                 gmii_wrreq <= 1'b1;
             end
           else if (board == `board_output)
             begin
                 dataout[175:0] <= {48'h0, 48'h0, 64'h0, 8'h55, 4'b0, board[3:0]};
                 gmii_wrreq <= 1'b1;
             end  
           else if (board == `board_adc) 
             begin
                 //dataout[175:0] <= {48'b0, 48'b0, data[63:0], 8'b0, 4'b0, board[3:0]};
                 gmii_wrreq <= 1'b1;
             end
           else if (board == `board_dac) 
             begin
                 dataout[175:0] <= {48'b0, 48'b0, 64'h5555_5555_5555_5555, 8'b0, 4'b0, board[3:0]};
                 gmii_wrreq <= 1'b1;
             end 
           else if (board == `board_4wire) 
             begin
                 dataout[175:0] <= {48'b0, data[63:24], sn_wire[7:0], 64'b0, 8'b0, 4'b0, board[3:0]};
                 gmii_wrreq <= 1'b1;
                 sn_wire <= sn_wire + 1'b1;
             end 
           else if (board == `board_fxs || board == `board_fxo)
             begin
				  dataout[175:0] <= {data[63:24], sn_pots[7:0], 48'b0, 64'b0, 8'b0, 4'h5, board[3:0]};
				  ///dataout[175:0] <= {40'h1234_5678_9a, sn_pots[7:0], 48'b0, 64'b0, 8'b0, 4'h5, board[3:0]};
				  spi_rd_req <= 1'b0;
                  gmii_wrreq <= 1'b1;
                  sn_pots <= sn_pots + 1'b1;
						test <= 1;
             end
           state <= st_req;
           //gmii_wrreq <= 1'b1;       
       end
     default:
         state <= st_req;
     endcase
end

endmodule