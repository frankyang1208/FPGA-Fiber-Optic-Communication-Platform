`timescale 1ns / 1ps

`define CRC_WIDTH         32
`define INPUT_DATA_WIDTH  8

`define YES  1
`define NO   0

/****************************************/
//      GMII(MII) UDP Sending Module
/****************************************/

module ipsend(
        input              rst_n,
        input              clk,                   //GMII tx_clk (from transciver 25M clock)
		
        output reg         txen,                  //RGMII tx_en
        output wire        txer,                  //RGMII tx_er
        output reg [7:0]   dataout,               //RGMII dataout
		
		input      [31:0]  crc,                   //CRC32校验码
		output reg         crcen,                 //CRC32 校验使能
		output reg         crcre,                 //CRC32 校验清除
		
		//Data format  55/FF/00)[7:0] + OWNER_ID[7:0] + TTL[7:0]
        input      [23:0]  line_datain,         //line data 
        input              line_data_empty,     //line fifo empty signal
		output reg         line_rd_req,         //line data read FIFO req
		
		input      [23:0]  local_datain,         //local data 
        input              local_data_empty,      //local fifo empty signal
        output reg         local_rd_req,        //local data read FIFO req
		
		output reg         tp
    );
	

reg [3:0]   tx_state;
reg [23:0]  datain_reg;
reg [31:0]  check_buffer;

//reg [31:0]  ip_header [6:0];                  //Data segment is 1K
reg [31:0]  ip_header [2:0];                  //Data segment is 1K

reg [7:0]   preamble [7:0];                    //preamble
reg [7:0]   mac_addr [13:0];                   //mac address
    
reg [7:0]   i,j;

reg         txer_tmp;


assign txer = txen ^ txer_tmp;

localparam 
          FS_IDLE             = 4'b0000,
		  FS_READ_LINE_DATA   = 4'b0001,
		  FS_READ_LOCAL_DATA  = 4'b0010,
		  FS_WAIT_GET_ID      = 4'b0011,
          FS_START            = 4'b0100,
          FS_MAKE             = 4'b0101,
          FS_SEND55           = 4'b0110,
          FS_SEND_MAC         = 4'b0111,
          FS_SEND_HEADER      = 4'b1000,
          FS_SEND_DATA        = 4'b1001,
          FS_SEND_CRC         = 4'b1010;

initial
begin
    tx_state = FS_IDLE;
    //The ip header 
    preamble[0]  = 8'h55;                 //7 preamble 55, 1 SOF D5
    preamble[1]  = 8'h55;
    preamble[2]  = 8'h55;
    preamble[3]  = 8'h55;
    preamble[4]  = 8'h55;
    preamble[5]  = 8'h55;
    preamble[6]  = 8'h55;
    preamble[7]  = 8'hD5;
    mac_addr[0]  = 8'hFF;                 //Destination MAC address ff-ff-ff-ff-ff-ff, it is a broast package.
    mac_addr[1]  = 8'hFF;
    mac_addr[2]  = 8'hFF;
    mac_addr[3]  = 8'hFF;
    mac_addr[4]  = 8'hFF;
    mac_addr[5]  = 8'hFF;
    mac_addr[6]  = 8'h00;                 //Source Mac Address  00-0A-35-01-FE-C0
    mac_addr[7]  = 8'h0A;
    mac_addr[8]  = 8'h35;
    mac_addr[9]  = 8'h01;
    mac_addr[10] = 8'hFE;
    mac_addr[11] = 8'hC0;
    mac_addr[12] = 8'h08;                //0800: IP type()
    mac_addr[13] = 8'h00;
	
	ip_header[0] = 32'h4300_0030;
    ip_header[1] = 32'h0000_0000;
    ip_header[2] = 32'h8011_0000;
    //ip_header[3] = 32'hC0A8_01FE;
    //ip_header[4] = 32'hC0A8_01A9;
    //ip_header[5] = 32'h1f90_1f90;
    //ip_header[6] = 32'h0000_0000;
    i = 0;
	line_rd_req  = 1'b0;
	local_rd_req = 1'b0;
end



  
//Send module 
//always@(negedge clk)
always@(posedge clk or negedge rst_n)
begin
    if (!rst_n) begin
        tx_state        <= FS_IDLE;
		line_rd_req     <= 1'b0;
		local_rd_req    <= 1'b0;
		txer_tmp        <= 1'b0;
        txen            <= 1'b0;
		tp              <= 1'b0;
    end else 	
    begin
        case(tx_state)
            FS_IDLE: begin
			    crcen        <= 1'b0;
				crcre        <= 1;
                txer_tmp     <= 1'b0;
                txen         <= 1'b0;
                j            <= 0;
                i            <= 0;
                dataout[7:0] <= 8'b0;
				
				if (!local_data_empty) begin
		    	    local_rd_req    <= 1'b1;
					line_rd_req     <= 1'b0;
		    	    tx_state        <= FS_READ_LOCAL_DATA;
		    	end
				else 
		    	if (!line_data_empty) //request data from FIFO
                begin
		    		line_rd_req     <= 1'b1;
		    		local_rd_req    <= 1'b0;
		    	    tx_state        <= FS_READ_LINE_DATA;
                end
                else begin
     	    		tx_state <= FS_IDLE;
		    	end
            end
			
			FS_READ_LINE_DATA: begin
			    line_rd_req      <= 1'b0;
		        datain_reg[23:0] <= line_datain[23:0];       //prepare the data from the line which will be sent
		    	tx_state         <= FS_START;
			end
	    
		    FS_READ_LOCAL_DATA: begin
		        local_rd_req     <= 1'b0;
		        datain_reg[23:0] <= local_datain[23:0];       //prepare the data from the line which will be sent
		    	tx_state         <= FS_START;
		    end
			
            FS_START: begin//IP header
		    	ip_header[0]       <= {16'h4300, 16'd15};           //Version:4; IP Header length:12(3x4). IP Total length(15):ipheader(12) + raw data(3)
		        ip_header[1][31:16]<= ip_header[1][31:16] + 1'b1;   //Package sn
                ip_header[1][15:0] <= 16'h4000;                     //Fragment offset					
		    	ip_header[2]       <= 32'h80110000;                 //mema[2][15:0] Protocol:FF(self defined)				
                				
                //ip_header[3]       <= 32'hc0a801fe;                 //192.168.1.254 source ip address
                //ip_header[4]       <= 32'hc0a801a9;                 //192.168.1.169 destination ip address
				
		    	//ip_header[5]       <= 32'h1f901f90;                 //source port(2 Bytes) and destination port(2 bytes)
                //ip_header[6]       <= {16'd108, 16'h0000};           //Data length(2Bytes) and checksum(2bytes):None
                    
                tx_state <= FS_MAKE;
                i <= 0;
            end
             
            FS_MAKE: begin  //generate package head checksum
                if(i==0) begin
                    check_buffer <= ip_header[0][15:0]+ip_header[0][31:16]+ip_header[1][15:0]+ip_header[1][31:16]+ip_header[2][15:0]+
                            ip_header[2][31:16]; //+ip_header[3][15:0]+ip_header[3][31:16]+ip_header[4][15:0]+ip_header[4][31:16];
                    i <= i + 1'b1;
                end
                else if(i==1) begin
                    check_buffer[15:0] <= check_buffer[31:16] + check_buffer[15:0];
                    i <= i + 1'b1;
                end
                else begin
                    ip_header[2][15:0] <= ~check_buffer[15:0]; //header checksum
                    i <= 0;
                    tx_state <= FS_SEND55;
                end
            end
                
            FS_SEND55: begin //Send out 7 preamble 55, one SOF(d5)
			    txen      <= 1'b1;            //enable Tx
                txer_tmp  <= 1'b0;
				crcen     <= 1'b0;
				crcre     <= 1;
                if (i==0) begin
                    dataout[7:0] <= preamble[0][7:0]; 
                    i <= i + 1'b1;
		    		tp <= 0;
                end 
		    	else if (i==1) begin
                    dataout[7:0] <= preamble[1][7:0]; 
                    i <= i + 1'b1;
                end
                else if (i==2) begin
                    dataout[7:0] <= preamble[2][7:0]; 
                    i <= i + 1'b1;
                end
                else if (i==3) begin
                    dataout[7:0] <= preamble[3][7:0]; 
                    i <= i + 1'b1;
                end
                else if (i==4) begin
                    dataout[7:0] <= preamble[4][7:0]; 
                    i <= i + 1'b1;
                end
                else if (i==5) begin
                    dataout[7:0] <= preamble[5][7:0]; 
                    i <= i + 1'b1;
                end
                else if (i==6) begin
                    dataout[7:0] <= preamble[6][7:0]; 
                    i <= i + 1'b1;
                end
                else if (i==7) begin
                    dataout[7:0] <= preamble[7][7:0]; 
                    i <= 0;
                    tx_state <= FS_SEND_MAC;
                end
		    end
            
            FS_SEND_MAC: begin //Send out destination MAC address, source MAC address, and the type of IP
                crcen <= 1'b1;      //crc校验使能，crc32数据校验从目标MAC开始		
				crcre <= 1'b0;                
				if(i == 13) begin
                    dataout[7:0] <= mac_addr[13][7:0]; 
                    i <= 0;
                    j <= 0;
                    tx_state <= FS_SEND_HEADER;
                end
                else begin
                    dataout[7:0] <= mac_addr[i][7:0]; 
                    i <= i + 1'b1;
                end
            end
            
            FS_SEND_HEADER: begin //Send out 5 32-bit IP head
			    if(j==2) begin                            
					if(i==0) begin
					    dataout[7:0] <= ip_header[j][31:24];
					    i<=i+1'b1;
					end
					else if(i==1) begin
					    dataout[7:0] <= ip_header[j][23:16];
					    i<=i+1'b1;
					end
					else if(i==2) begin
					    dataout[7:0] <= ip_header[j][15:8];
					    i<=i+1'b1;
					end
					else if(i==3) begin
					    dataout[7:0] <= ip_header[j][7:0];
					    i<=0;
					    j<=0;
					    tx_state <= FS_SEND_DATA;			 
					end
					else
					    txer_tmp <= 1'b1;
				end		 
				else begin
					  if(i==0) begin
						 dataout[7:0]<=ip_header[j][31:24];
						 i<=i+1'b1;
					  end
					  else if(i==1) begin
						 dataout[7:0]<=ip_header[j][23:16];
						 i<=i+1'b1;
					  end
					  else if(i==2) begin
						 dataout[7:0]<=ip_header[j][15:8];
						 i<=i+1'b1;
					  end
					  else if(i==3) begin
						 dataout[7:0]<=ip_header[j][7:0];
						 i<=0;
						 j<=j + 1'b1;
					  end					
					  else
						 txer_tmp <= 1'b1;
				end
            end
            
            FS_SEND_DATA: begin//Send out APP data 
			    if(i==0) begin
				    dataout[7:0] <= datain_reg[23:16];
				    i <= i + 1'b1;
				end
				else if(i==1) begin
				    dataout[7:0] <= datain_reg[15:8];
				    i <= i + 1'b1;
				end
				else if(i==2) begin
				    dataout[7:0] <= datain_reg[7:0];
				    i <= 0;
				    tx_state <= FS_SEND_CRC;
				end
            end
              
            FS_SEND_CRC: begin //Send out 32-bit CRC
		        crcen <= 1'b0;
                if(i==0) begin
                    dataout[7:0] <= {~crc[24], ~crc[25], ~crc[26], ~crc[27],~crc[28], ~crc[29], ~crc[30], ~crc[31]};
                    i <= i + 1'b1;
                end
                else if(i==1) begin
                    dataout[7:0] <= {~crc[16], ~crc[17], ~crc[18], ~crc[19], ~crc[20], ~crc[21], ~crc[22], ~crc[23]}; 
                    i <= i + 1'b1;
                end
                else if(i==2) begin 
                    dataout[7:0] <= {~crc[8], ~crc[9], ~crc[10], ~crc[11],~crc[12], ~crc[13], ~crc[14], ~crc[15]};
                    i <= i + 1'b1;
                end
                else if(i==3) begin 
                    dataout[7:0] <= {~crc[0], ~crc[1], ~crc[2], ~crc[3],~crc[4], ~crc[5], ~crc[6], ~crc[7]}; 
                    i <= 0;
                    tx_state <= FS_IDLE;
                    tp <= 1;
                end
				else 
				    txer_tmp <= 1'b1;
            end
            default:begin
                tx_state <= FS_IDLE;
			end
        endcase

    end 
end

endmodule


