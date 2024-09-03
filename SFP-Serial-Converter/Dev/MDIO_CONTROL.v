`timescale 1ns / 1ps 
////////////////////////////////////////////////////////////////////////////////// 
// Company:  
// Engineer:  
//  
// Create Date:    1/5/2021 12:57:07 PM  
// Design Name:  
// Module Name:    MDIO_CONTROL  
// Project Name:  
// Target Devices:  
// Tool versions:  
// Description:  
// 
// Dependencies:  
// 
// Revision:  
// Revision 0.01 - File Created 
// Additional Comments:  already verified
// 
////////////////////////////////////////////////////////////////////////////////// 

//                    MDIO Packet Format (Clause 22)
//Bit  0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10|11|12|13|14|15|16|17| ... 31|
//32   0   1 |   OP  |    PA5            |  RA5           | TA  |  DATA(16bits)

//PRE_32
//The first field in the MDIO header is the Preamble. During the preamble, the MAC sends 32 bits, all '1', on the MDIO line.

//ST: The Start field consists of 2 bits :  "01"

//OP: "01" -- write   "10" -- read

//PA5: 5 bits, PHY address.

//RA5: The Register Address field indicates the register to be written to or read from. It is 5 bits long.

//TA: The turn-around field is 2 bits long. When data is being written to the PHY, the MAC writes '10' to the MDIO line. When data is being read, the MAC releases the MDIO line.

//D16: 16 bits, data. This can be sent by either the SME or the PHY, depending on the value of the OP field.

//Z Tristate MDIO

module MDIO_CONTROL( 
    input         clk, 
    input         reset, 
    output wire   mdc, 
    inout         mdio, 
    input  [1:0]  st, 
    input  [1:0]  op, 
    input  [4:0]  phyad, 
    input  [4:0]  regad, 
    input  [1:0]  ta, 
    input  [15:0] wr_data, 
    output [15:0] rd_data, 
    input         enable, 
    output  reg   done 
    ); 
 
reg  [5:0]  cnt; 
reg  [2:0]  state; 
reg         mdio_reg; 
reg         mdc_reg; 
reg  [15:0] rd_data_reg; 
reg         rd_en; 

parameter [2:0] idle = 3'd0; 
parameter [2:0] pre_st = 3'd1; 
parameter [2:0] st_op_addr = 3'd2; 
parameter [2:0] st_wr_data = 3'd3; 
parameter [2:0] st_rd_data = 3'd4; 
 
assign  mdc = clk; 
assign  mdio = rd_en? 1'bz : mdio_reg; 
assign  rd_data = rd_data_reg; 

always@(posedge mdc or negedge reset) 
//always@(posedge mdc)
if(!reset) 
   begin 
        cnt <= 6'd0; 
		    state <= 3'd0; 
		    rd_data_reg <= 16'd0; 
		    rd_en <= 1'b0; 
		    done <= 1'b0; 
   end 
else 
   begin 
		    case(state) 
		        idle: 
		            begin 
		            	 rd_en <= 1'b0; 
		               cnt   <= 6'd0; 
		               mdio_reg <= 1'bz; 
		               done <= 1'b0; 
		               if(enable) 
		            		  state <= pre_st; 
		            	 else 
                      state <= idle; 
		            end 
		        pre_st: 
		            begin	 
                   //done <= 1'b0;		 
                   mdio_reg <= 1'b1;		 
                   cnt <= cnt + 6'd1; 
                   if(cnt >= 6'd31) 
		            	    state <= st_op_addr; 
		            	 else 
		            	    state <= pre_st; 
		            end 
		        st_op_addr: 
		            begin 
		               cnt <= cnt + 6'd1; 
		               if(cnt == 6'd32) 
		            	    mdio_reg <= st[1]; 
		            	 else if(cnt == 6'd33) 
		            	    mdio_reg <= st[0]; 
                   else if(cnt == 6'd34) 
		            	    mdio_reg <= op[1]; 
                   else if(cnt == 6'd35) 
		            	    mdio_reg <= op[0]; 
                   else if(cnt == 6'd36) 
		            	    mdio_reg <= phyad[4]; 
		            	 else if(cnt == 6'd37) 
		            	    mdio_reg <= phyad[3]; 
		            	 else if(cnt == 6'd38) 
		            	    mdio_reg <= phyad[2]; 
		            	 else if(cnt == 6'd39) 
		            	    mdio_reg <= phyad[1]; 
		            	 else if(cnt == 6'd40) 
		            	    mdio_reg <= phyad[0]; 
		            	 else if(cnt == 6'd41) 
		            	    mdio_reg <= regad[4]; 
		            	 else if(cnt == 6'd42) 
		            	    mdio_reg <= regad[3]; 
		            	 else if(cnt == 6'd43) 
		            	    mdio_reg <= regad[2]; 
		            	 else if(cnt == 6'd44) 
		            	    mdio_reg <= regad[1]; 
		            	 else if(cnt == 6'd45) 
		            	    mdio_reg <= regad[0]; 
		            	 else if(cnt == 6'd46) 
		            	    mdio_reg <= ta[1]; 
		            	 else if(cnt == 6'd47) 
		            	    begin 
		            	       mdio_reg <= ta[0]; 
		            		     if (op == 2'b10) 
		            		       begin 
		            		          state <= st_rd_data; 
		            				      rd_en <= 1'b1; 
		            			     end 
		            		     else if (op == 2'b01) 
		            		       begin 
		            		         state <= st_wr_data; 
		            				     rd_en <= 1'b0; 
		            			     end 
		            	       else 
		            		       begin 
		            		         state <= idle; 
		            			       rd_en <= 1'b0; 
		            			     end 
		            	    end 
		            end 
		        st_wr_data: 
		        	  begin 
		        	     rd_en <= 1'b0; 
		        	     cnt <= cnt + 6'd1; 
		               if(cnt == 6'd48) 
		        	  	     mdio_reg <= wr_data[15]; 
		               else if(cnt == 6'd49) 
		        	  	     mdio_reg <= wr_data[14]; 
		        	  	 else if(cnt == 6'd50) 
		        	  	     mdio_reg <= wr_data[13]; 
		        	  	 else if(cnt == 6'd51) 
		        	  	     mdio_reg <= wr_data[12]; 
		        	  	 else if(cnt == 6'd52) 
		        	  	     mdio_reg <= wr_data[11]; 
		        	  	 else if(cnt == 6'd53) 
		        	  	     mdio_reg <= wr_data[10]; 
		        	  	 else if(cnt == 6'd54) 
		        	  	     mdio_reg <= wr_data[9]; 
		        	  	 else if(cnt == 6'd55) 
		        	  	     mdio_reg <= wr_data[8]; 
		        	  	 else if(cnt == 6'd56) 
		        	  	     mdio_reg <= wr_data[7]; 
		        	  	 else if(cnt == 6'd57) 
		        	  	     mdio_reg <= wr_data[6]; 
		        	  	 else if(cnt == 6'd58) 
		        	  	     mdio_reg <= wr_data[5]; 
		        	  	 else if(cnt == 6'd59) 
		        	  	     mdio_reg <= wr_data[4]; 
		        	  	 else if(cnt == 6'd60) 
		        	  	     mdio_reg <= wr_data[3]; 
		        	  	 else if(cnt == 6'd61) 
		        	  	     mdio_reg <= wr_data[2]; 
		        	  	 else if(cnt == 6'd62) 
		        	  	     mdio_reg <= wr_data[1]; 
		        	  	 else if(cnt == 6'd63) 
		        	  	    begin 
		        	  	       mdio_reg <= wr_data[0]; 
		        	  	 		   state <=  idle; 
		        	  	 		   done <= 1'b1;
		        	  	 	  end 
		        	  end 
		        st_rd_data: 
		        	  begin 
		        	  	 cnt <= cnt + 6'd1; 
		               if(cnt == 6'd48) 
		        	  	     rd_data_reg[15]<= mdio; 
		               else if(cnt == 6'd49) 
		        	  	     rd_data_reg[14]<= mdio; 
		        	  	 else if(cnt == 6'd50) 
		        	  	     rd_data_reg[13]<= mdio; 
		        	  	 else if(cnt == 6'd51) 
		        	  	     rd_data_reg[12]<= mdio; 
		        	  	 else if(cnt == 6'd52) 
		        	  	     rd_data_reg[11]<= mdio; 
		        	  	 else if(cnt == 6'd53) 
		        	  	     rd_data_reg[10]<= mdio; 
		        	  	 else if(cnt == 6'd54) 
		        	  	     rd_data_reg[9]<= mdio; 
		        	  	 else if(cnt == 6'd55) 
		        	  	     rd_data_reg[8]<= mdio; 
		        	  	 else if(cnt == 6'd56) 
		        	  	     rd_data_reg[7]<= mdio; 
		        	  	 else if(cnt == 6'd57) 
		        	  	     rd_data_reg[6]<= mdio; 
		        	  	 else if(cnt == 6'd58) 
		        	  	     rd_data_reg[5]<= mdio; 
		        	  	 else if(cnt == 6'd59) 
		        	  	     rd_data_reg[4]<= mdio; 
		        	  	 else if(cnt == 6'd60) 
		        	  	     rd_data_reg[3]<= mdio; 
		        	  	 else if(cnt == 6'd61) 
		        	  	     rd_data_reg[2]<= mdio; 
		        	  	 else if(cnt == 6'd62) 
		        	  	     rd_data_reg[1]<= mdio; 
		        	  	 else if(cnt == 6'd63) 
		        	  	     begin 
		        	  	        rd_data_reg[0]<= mdio; 
		        	  	 		    state <=  idle; 
		        	  	 		    done <= 1'b1;
		        	  	 	   end 
		        	  end 
		        default: 
		        	  begin 
		        		  rd_data_reg <= rd_data_reg; 
		        		  state <=  idle; 
		        		  cnt <= cnt; 
		        		  rd_en <= rd_en; 
		        		  done <= 0; 
		    		    end    
		    endcase		    
   end 
endmodule 