`timescale 1ns / 1ps
/************************************************************************************/
//      Collecting application data from different module (IO, ADC, 4-wire data, POTS)
/************************************************************************************/
module collect_app_data(
            input              clk,
            //input  [3:0]       board,  
			//input              spi_rdy,
			//input              busy4wire,
			//input              busypots,
			input  [7:0]       dataio,  //8 channel
			//input  [63:0]      data, //4-20's every channel has 16bit data, and 4wire is 48bits, pots is 48 bits two
			//input  [47:0]      data4wire, //every channel has 8bit data and 1bit M(ouse) signal, 9*4 + 8(1 BYTE SN) = 44 bits + 4 bits(PAD) = 48 bits
			//input  [47:0]      datapots, //every channel has 10bit data (8bit data and 2 wire signals), 10 *4 + 8(1 BYTE SN)  = 48 bits 
			
			input              fifo_full,
			            
			//output reg         reqio,
			//output reg         spi_rd_req,
			//output reg         req4wire,
			//output reg         reqpots, 
			output reg         fifo_wrreq,
			output reg [175:0] dataout              //raw data will be sent out
            //output reg         test				  
	  );

reg [1:0] state;
reg [7:0] inputstatus;
reg [7:0] sn_wire;
//reg [7:0] sn_pots;

localparam st_req       = 2'b00,
           st_collect   = 2'b01;

initial
  begin
     //spi_rd_req = 0;   
     dataout  = 176'd0; 
     state    = 0; 
     fifo_wrreq = 0;
     sn_wire = 0;
     //sn_pots = 0;
 end

always@(negedge clk)
begin		
   case(state)
     st_req:
       begin
            if (!fifo_full)
            begin
                state <= st_collect; 
                inputstatus[7:0] <= {~dataio[7],~dataio[6],~dataio[5],~dataio[4],~dataio[3],~dataio[2],~dataio[1],~dataio[0]};
					 //inputstatus[7:0] <= 8'haf;
            end
				
            fifo_wrreq <= 1'b0;
       end
     st_collect:
       begin
            dataout[175:0] <= {48'h0, 48'h0, 64'h0, inputstatus[7:0], 8'b0};
            //dataout[159:0] <= {160'h5555555555555555555555555555555555555555};
            fifo_wrreq <= 1'b1;
            state <= st_req;
       end
     default:
         state <= st_req;
     endcase
end

endmodule