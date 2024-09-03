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

module process_phy_init( 
    input          clk, 
    input          reset, 
    input          busy,
    input   [15:0] rd_data,
    input          speed,
    input          copper, 
    output   reg   enable,
    output  reg [1:0]  st, 
    output  reg [1:0]  op, 
    output  reg [4:0]  phyad, 
    output  reg [4:0]  regad, 
    output  reg [1:0]  ta, 
    output  reg [15:0] wr_data,
    output  reg [2:0]  strap,
    output  reg        link 
    ); 
    
    RGMII-to-Copper Ethernet Mode
    RGMII-to-1000Base-X Mode
  
parameter rgmii_2_copper_eth_mode  = 4'b0000, // set rgmii-to-Copper ethernet Mode speed=1000/100
          rgmii_2_1000base_x_mode  = 4'b0001, //set RGMII-to-1000Base-X Mode, speed=1000/100
          set_rgmii_ctrl   = 4'b0010, //set rx delay(Address = 0x32, value=0xd1)
          get_strap_sts    = 4'b0011, //get strap status(Address = 0x6e);  RGMII to 1000Base-X  is at bit11-9(01 = RGMII to 1000Base-X)
          get_fx_sts       = 4'b0100, //read FX_STS Register link-up bit (Fiber)  (Address = 0xc01)
          wait_second      = 4'b0101;
          
parameter operate_mdio     = 2'b00, 
          wait_mdio_done   = 2'b01,
          init_done        = 2'b11;
          
reg  [1:0]  operate_state;
reg  [3:0]  register_access_state;
reg  [3:0]  i;
reg  [24:0] cnt;

initial
begin
   i = 0;
   cnt = 0;
   operate_state = 0; 
	 register_access_state = 0; 
	 enable = 1'b0;
	 link = 0;
end
 
always@(posedge clk)
begin 
      if (copper)	
      begin
		    case(operate_state) 
		        operate_mdio: 
		            begin 
		               case (register_access_state)
		                   rgmii_2_copper_eth_mode:
		                       case (i)
		                           0:
		                             begin
		                                 enable <= 1'b1;
		                                 phyad  <= 5'b00000;
		                                 regad  <= 5'b01101; //register 0x0D
		                                 st     <= 2'b01; 
		                                 op     <= 2'b01;
		                                 ta     <= 2'b10;
		                                 wr_data<=16'h1f;
		                                 i <= i + 1'b1;
		                                 operate_state <= wait_mdio_done;
		                             end; 
		                           1:
		                             begin
		                                 enable <= 1'b1;
		                                 phyad  <= 5'b00000;
		                                 regad  <= 5'b01110; //register 0x0E
		                                 st     <= 2'b01; 
		                                 op     <= 2'b01;
		                                 ta     <= 2'b10;
		                                 wr_data<=16'h01DF; //register 0x01DF
		                                 i <= i + 1'b1;
		                                 operate_state <= wait_mdio_done;
		                             end
		                           2:
		                             begin
		                                 enable <= 1'b1;
		                                 phyad  <= 4'b0000;
		                                 regad  <= 4'b1101; //register 0x0D
		                                 st     <= 2'b01; 
		                                 op     <= 2'b01;
		                                 ta     <= 2'b10;
		                                 wr_data<=16'h401f;
		                                 i <= i + 1'b1;
		                                 operate_state <= wait_mdio_done;
		                             end
		                           3:
		                             begin
		                                 enable <= 1'b1;
		                                 phyad  <= 4'b0000;
		                                 regad  <= 4'b1110; //register 0x0E
		                                 st     <= 2'b01; 
		                                 op     <= 2'b01;
		                                 ta     <= 2'b10;
		                                 wr_data<=16'h0040;  // RGMII to Copper
		                                 i <= i + 1'b1;
		                                 operate_state <= wait_mdio_done;
		                             end
		                          4:
		                             begin
		                                 enable <= 1'b1;
		                                 phyad  <= 5'b00000;
		                                 regad  <= 5'b00000; //register 0x00 
		                                 st     <= 2'b01; 
		                                 op     <= 2'b01;
		                                 ta     <= 2'b10;
		                                 wr_data<=16'h1140;
		                                 i <= i + 1'b1;
		                                 operate_state <= wait_mdio_done;
		                             end; 
		                          5:
		                             begin
		                                 enable <= 1'b1;
		                                 phyad  <= 5'b00000;
		                                 regad  <= 5'b10000; //register 0x10
		                                 st     <= 2'b01; 
		                                 op     <= 2'b01;
		                                 ta     <= 2'b10;
		                                 wr_data<=16'h5048;
		                                 i <= i + 1'b1;
		                                 operate_state <= wait_mdio_done;
		                             end;
		                          6:
		                             begin
		                                 enable <= 1'b1;
		                                 phyad  <= 5'b00000;
		                                 regad  <= 5'b01001; //register 0x09
		                                 st     <= 2'b01; 
		                                 op     <= 2'b01;
		                                 ta     <= 2'b10;
		                                 wr_data<=16'h0b00;
		                                 i <= i + 1'b1;
		                                 operate_state <= wait_mdio_done;
		                             end;		               
		                       endcase
		                       
		                   set_rgmii_ctrl:
		                       case (i)
		                           0:
		                             begin
		                                 enable <= 1'b1;
		                                 phyad  <= 4'b0000;
		                                 regad  <= 4'b1101; //register 0x0D
		                                 st     <= 2'b01; 
		                                 op     <= 2'b01;
		                                 ta     <= 2'b10;
		                                 wr_data<=16'h1f;
		                                 i <= i + 1'b1;
		                                 operate_state <= wait_mdio_done;
		                             end; 
		                           1:
		                             begin
		                                 enable <= 1'b1;
		                                 phyad  <= 4'b0000;
		                                 regad  <= 4'b1110; //register 0x0E
		                                 st     <= 2'b01; 
		                                 op     <= 2'b01;
		                                 ta     <= 2'b10;
		                                 wr_data<=16'h0032;
		                                 i <= i + 1'b1;
		                                 operate_state <= wait_mdio_done;
		                             end
		                           2:
		                             begin
		                                 enable <= 1'b1;
		                                 phyad  <= 4'b0000;
		                                 regad  <= 4'b1101; //register 0x0D
		                                 st     <= 2'b01; 
		                                 op     <= 2'b01;
		                                 ta     <= 2'b10;
		                                 wr_data<=16'h401f;
		                                 i <= i + 1'b1;
		                                 operate_state <= wait_mdio_done;
		                             end
		                           3:
		                             begin
		                                 enable <= 1'b1;
		                                 phyad  <= 4'b0000;
		                                 regad  <= 4'b1110; //register 0x0E
		                                 st     <= 2'b01; 
		                                 op     <= 2'b01;
		                                 ta     <= 2'b10;
		                                 wr_data<=16'h00d1;  //set rx delay, the other bits keep the default value
		                                 i <= 0;
		                                 operate_state <= wait_mdio_done;
		                                 register_access_state <= register_access_state + 1'b1;
		                             end
		                        endcase
		                       
		                    get_strap_sts:
		                       case (i)
		                         0:
		                            begin
		                                enable <= 1'b1;
		                                phyad  <= 4'b0000;
		                                regad  <= 4'b1101; //register 0x0D
		                                st     <= 2'b01; 
		                                op     <= 2'b01;
		                                ta     <= 2'b10;
		                                wr_data<=16'h001f;
		                                i <= i + 1'b1;
		                                operate_state <= wait_mdio_done; 
		                            end	
		                         1:
		                            begin
		                                enable <= 1'b1;
		                                phyad  <= 4'b0000;
		                                regad  <= 4'b1110; //register 0x0E
		                                st     <= 2'b01; 
		                                op     <= 2'b01;
		                                ta     <= 2'b10;
		                                wr_data<=16'h006e;
		                                i <= i + 1'b1;
		                                operate_state <= wait_mdio_done; 
		                            end
		                         2:
		                            begin
		                                enable <= 1'b1;
		                                phyad  <= 4'b0000;
		                                regad  <= 4'b1101; //register 0x0D
		                                st     <= 2'b01; 
		                                op     <= 2'b01;
		                                ta     <= 2'b10;
		                                wr_data<=16'h401f;
		                                i <= i + 1'b1;
		                                operate_state <= wait_mdio_done; 
		                            end
		                         3:
		                            begin
		                                enable <= 1'b1;
		                                phyad  <= 4'b0000;
		                                regad  <= 4'b1110; //register 0x0E
		                                st     <= 2'b01; 
		                                op     <= 2'b10;
		                                ta     <= 2'bz0;
		                                operate_state <= wait_mdio_done; 
		                            end
		                         4:
		                            begin
		                                strap <= rd_data[11:9];
		                                i <= 0;
		                                register_access_state <= get_fx_sts;
		                                operate_state <= operate_mdio; 
		                            end
		                       endcase	
		                            
		                    get_fx_sts:
		                       case (i)
		                         0:
		                            begin
		                                enable <= 1'b1;
		                                phyad  <= 4'b0000;
		                                regad  <= 4'b1101; //register 0x0D
		                                st     <= 2'b01; 
		                                op     <= 2'b01;
		                                ta     <= 2'b10;
		                                wr_data<=16'h001f;
		                                i <= i + 1'b1;
		                                operate_state <= wait_mdio_done; 
		                            end	
		                         1:
		                            begin
		                                enable <= 1'b1;
		                                phyad  <= 4'b0000;
		                                regad  <= 4'b1110; //register 0x0E
		                                st     <= 2'b01; 
		                                op     <= 2'b01;
		                                ta     <= 2'b10;
		                                wr_data<=16'h0c01;
		                                i <= i + 1'b1;
		                                operate_state <= wait_mdio_done; 
		                            end
		                         2:
		                            begin
		                                enable <= 1'b1;
		                                phyad  <= 4'b0000;
		                                regad  <= 4'b1101; //register 0x0D
		                                st     <= 2'b01; 
		                                op     <= 2'b01;
		                                ta     <= 2'b10;
		                                wr_data<=16'h401f;
		                                i <= i + 1'b1;
		                                operate_state <= wait_mdio_done; 
		                            end
		                         3:
		                            begin
		                                enable <= 1'b1;
		                                phyad  <= 4'b0000;
		                                regad  <= 4'b1110; //register 0x0E
		                                st     <= 2'b01; 
		                                op     <= 2'b10;
		                                ta     <= 2'bz0;
		                                operate_state <= wait_mdio_done; 
		                            end
		                         4:
		                            begin
		                                link <= rd_data[2];
		                                i <= 0;
		                                register_access_state <= wait_second;
		                                operate_state <= operate_mdio; 
		                            end        
		                       endcase
		                    
		                    wait_second:
		                       begin
		                          cnt <= cnt + 1'b1;
		                          if (cnt == 24'h2625a0) //2.5MHz around 1 second
		                            begin
		                               register_access_state <= get_fx_sts;
		                               operate_state <= operate_mdio; 
		                               cnt <= 0;
		                               i <= 0;
		                            end
		                       end   
		                       
		                    default:
		                       begin
		                         register_access_state <= get_fx_sts;
		                         operate_state <= operate_mdio; 
		                         cnt <= 0;
		                         i <= 0;
		                       end
		               endcase
		            end 
		            
		        wait_mdio_done: 
		            begin	 
                   if(busy != 1'b1) 
		            	    operate_state <= operate_mdio; 
		            	 else 
		            	    operate_state <= wait_mdio_done;
		            end
		       init_done:
		            begin
		              enable <= 1'b0;
		            end
		       default:
		             enable <= 1'b0;
		    endcase      
      
      
      end	    
         
end
endmodule