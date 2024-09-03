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

module dp83869hm_init( 
    input          clk, 
    input          reset, 
    input          busy,
    input   [15:0] rd_data,
    input          copper, 
    output   reg   enable,
    output  reg [1:0]  st, 
    output  reg [1:0]  op, 
    output  reg [4:0]  phyad, 
    output  reg [4:0]  regad, 
    output  reg [1:0]  ta, 
    output  reg [15:0] wr_data,
    output  reg [7:0]  test_data,
    output  reg        link,
    output  reg        done 
    ); 
    
  
parameter rgmii_2_copper_eth_mode  = 0, // set rgmii-to-Copper ethernet Mode speed=1000
          mii_2_copper_eth_mode    = 0, //set mii-to-copper ethernet 
          rgmii_2_1000base_x_mode  = 0, //set rgmii-to-1000base-x mode
          mii_2_100base_x_mode     = 0, //set mii-to-100base-x mode
          copper_eth_link  = 1,
          fiber_link       = 2,
          set_rgmii_ctrl   = 3, //set rx delay(Address = 0x32, value=0xd1)
          wait_second      = 4,
          init_done        = 5;

parameter operate_mdio     = 2'b00, 
          wait_mdio_done   = 2'b01;
          //init_done        = 2'b11;
          
reg  [1:0]  operate_state;
reg  [3:0]  register_access_state;
reg  [3:0]  i;//,j;
reg  [24:0] cnt;

reg link_first;

initial
begin
   i = 0;
   //j = 0;
   cnt = 0;
   operate_state = 0; 
	 register_access_state = 0; 
	 enable = 1'b0;
	 link = 0;
	 test_data = 8'h0;
	 done = 0;
end
 
always@(posedge clk or negedge reset)
begin 
  if (!reset)
  begin
      i <= 0;
      cnt <= 0;
      operate_state <= 0; 
	    register_access_state <= 0; 
	    enable <= 1'b0;
	    link <= 0;  
	    done = 0;
  end
  else// if (copper)  //MII-to-Copper Ethernet Mode,only configuring register 0x01DF is not sufficient
    begin
        case (operate_state)
            operate_mdio: 
		               case (register_access_state) 
		                   mii_2_copper_eth_mode:
		                       case (i)
		                          0:
		                            begin
		                               cnt <= cnt + 1'b1;
		                               if (cnt == 24'h1000) //2.0MHz around 100 ms
		                               begin
		                                  register_access_state <=  0;
		                                  i <= i + 1'b1;
		                               end		
		                            end
		                            
		                          1:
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
		                             end 
		                          2:
		                             begin
		                                 enable <= 1'b1;
		                                 phyad  <= 5'b00000;
		                                 regad  <= 5'b01110; //register 0x0E
		                                 st     <= 2'b01; 
		                                 op     <= 2'b01;
		                                 ta     <= 2'b10;
		                                 wr_data<=16'h0C01; //register 0xC01
		                                 i <= i + 1'b1;
		                                 operate_state <= wait_mdio_done;
		                             end
		                          3:
		                             begin
		                                 enable <= 1'b1;
		                                 phyad  <= 5'b00000;
		                                 regad  <= 5'b01101; //register 0x0D
		                                 st     <= 2'b01; 
		                                 op     <= 2'b01;
		                                 ta     <= 2'b10;
		                                 wr_data<=16'h401f;
		                                 i <= i + 1'b1;
		                                 operate_state <= wait_mdio_done;
		                             end
		                         4:
		                             begin
		                                 enable <= 1'b1;
		                                 phyad  <= 5'b00000;
		                                 regad  <= 5'b01110; //register 0x0E
		                                 st     <= 2'b01; 
		                                 op     <= 2'b10;
		                                 ta     <= 2'bz0;
		                                 i <= i + 1'b1;
		                                 operate_state <= wait_mdio_done;
		                             end	
		                         5:  
		                            begin
		                                link <= rd_data[2];
		                                test_data <= rd_data[7:0];
		                                i <= 0;
		                                register_access_state <= wait_second;
		                                operate_state <= operate_mdio; 
		                            end	                          
		                       endcase		                            
		                   wait_second:
		                       begin
		                          cnt <= cnt + 1'b1;
		                          if (cnt == 24'h1000) //2.0MHz around 100 ms
		                            begin
		                                register_access_state <= register_access_state;
		                                operate_state <= operate_mdio;
		                                cnt <= 0;
		                            end		                       
		                       end
		                   init_done:
		                       begin
		                          done <= 1;
		                          enable <= 1'b0;
		                       end		                       
		               endcase
            wait_mdio_done:
                begin	 
                   if(busy != 1'b0) 
                   begin
		            	    operate_state <= operate_mdio; 
		            	 end
		            	 else 
		            	 begin
		            	    operate_state <= wait_mdio_done;
		            	 end
		            end
		        default:
		            begin
		                 register_access_state <= register_access_state;
		                 operate_state <= operate_mdio; 
		                 cnt <= 0;
		                 i <= 0;
		            end		                               
        endcase
    end
end	
endmodule