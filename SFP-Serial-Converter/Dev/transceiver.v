`timescale 1ns / 1ps

`define CRC_WIDTH         32
`define INPUT_DATA_WIDTH  8

`define YES  1
`define NO   0

/****************************************/
//      GMII(MII) UDP Sending Module
/****************************************/

module transceiver(
        input              rst_n,
        input              tx_clk,                   //GMII tx_clk
        output reg         txen,                  //RGMII tx_en
        output wire        txer,                  //RGMII tx_er
        output reg [7:0]   dataout,              //RGMII dataout
		
        input      [47:0]  line_datain,         //line data 
        input              line_data_empty,     //line fifo empty signal
		output reg         line_rd_req,            //line data read FIFO req
		
		input      [47:0]  local_datain,         //local data 
        input              local_data_empty,      //local fifo empty signal
        output reg         local_rd_req,        //local data read FIFO req
		
		input              rx_clk, 
		input      [7:0]   rx_datain,                //data from DDIO[7..0]
        input              rx_dv,
        input              rx_err,
        
		output reg [47:0]  rx_data_app,              // rx app data
		
        output reg         rx_fifo_wr_req,            // data is valid 
        output reg         tp 
    );

reg [`CRC_WIDTH-1:0] tx_crc;
reg [3:0]   tx_state;

reg [47:0]  datain_reg;

reg [31:0]  ip_header [6:0];                  //Data segment is 1K

reg [7:0]   preamble [7:0];                    //preamble
reg [7:0]   mac_addr [13:0];                   //mac address
    
reg [7:0]   i,j;
reg [9:0]   tx_cnt;
reg [31:0]  check_buffer;
reg [31:0]  tx_time_counter;


reg [7:0]   tx_total_count;

reg [7:0]   local_node_id;
reg         set_node_id_done;

reg         txer_tmp;
assign txer = txen ^ txer_tmp;

localparam 
          FS_IDLE             = 4'b0000,
		  FS_READ_LINE_DATA   = 4'b0001,
		  FS_READ_LOCAL_DATA  = 4'b0010,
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
    i = 0;
	tx_time_counter = 0;
	line_rd_req  = 1'b0;
	local_rd_req = 1'b0;
	data_from_local = `YES;
	//data_from_line  = `NO;
	tx_total_count = 8'd0;
	
	local_node_id = 8'h80;
	
	rx_data_app = 48'b0;
    rx_app_data = 48'b0;
    rx_fifo_wr_req = 0;
    rx_total_count = 0;
    goodudpframe = 0;
    count_55 = 8'h0;
    rx_state = FS_IDLE;
    local_node_id = 8'h80;
	is_pass_to_next_node = `NO;
	tp = 0;
	set_node_id_done = `NO;
end

reg data_from_local;

//SEND Module
always@(posedge tx_clk or negedge rst_n)
begin
    if (!rst_n) begin
        tx_state      <= FS_IDLE;
		line_rd_req   <= 1'b0;
		local_rd_req  <= 1'b0;
		txer_tmp      <= 1'b0;
        txen          <= 1'b0;
		local_node_id <= 8'h80;
    end else 	
    begin
        case(tx_state)
        FS_IDLE: begin
            txer_tmp  <= 1'b0;
            txen  <= 1'b0;
            j     <= 0;
            i     <= 0;
            dataout[7:0] <= 8'b0;
            //if (tx_time_counter >= 32'hf000) //wait for the Interpacket Gap (IFG), 40*4=160 bit time
            //begin
			if (!line_data_empty) //request data from FIFO
            begin
				line_rd_req  <= 1'b1;
				local_rd_req <= 1'b0;
			    tx_state     <= FS_READ_LINE_DATA;
				data_from_local = `NO;
            end
            else if (!local_data_empty) begin
			    local_rd_req <= 1'b1;
			    tx_state     <= FS_READ_LOCAL_DATA;
				data_from_local = `YES;
			end
            else begin
     			tx_state <= FS_IDLE;
				data_from_local = `NO;
			end
        end
		FS_READ_LINE_DATA: begin
		    line_rd_req <= 1'b0;
			local_rd_req <= 1'b0;
            datain_reg[47:0] <= line_datain[47:0];       //prepare the data from the line which will be sent
			tx_state <= FS_START;
		end
		
		FS_READ_LOCAL_DATA: begin
		    local_rd_req <= 1'b0;
		    datain_reg[47:0] <= local_datain[47:0];       //prepare the data from the line which will be sent
			tx_state <= FS_START;
		end
		
        FS_START: begin//IP header
			ip_header[0]       <= {16'h4300, 16'd26};           //Version:4; IP Header length:20. IP Total length:ipheader(20) + raw data(6)
			//ip_header[0]       <= {16'h4500, 16'd128}; 
			//ip_header[1][31:16]<= ip_header[1][31:16] + 1'b1;   //Package sn
            //ip_header[1][15:0] <= 16'h4000;                     //Fragment offset
		    if (data_from_local == `YES) begin
			    if (i_id_valid) begin  //SET owner ID
			    	ip_header[1][31:24] <= i_id_data[7:0];  //load owner id
			    end
			    else begin  
			        ip_header[1][31:24] <= 8'h80;  // This message is the first message in the whole system
			    end
			end
			else begin
			    ip_header[1][31:24] <= rx_owner_id[7:0];  //load the message owner id
			end
			ip_header[1][23:16] <= 8'h0;
            ip_header[1][15:0]  <= 16'h4000;   //Fragment offset
			
			if (data_from_local == `YES) begin //TTL
			    ip_header[2][31:24] <= 8'h80;
			end
			else begin  //after get the ring data, the ttl[7:0] alredy minus 1 by the rx module
			    ip_header[2][31:24] <= rx_ttl[7:0]; 
			end
			
			ip_header[2][23:16] <= 8'h11;  //Protocol
			
            ip_header[3]       <= 32'hc0a801fe;                 //192.168.1.254 source ip address
            ip_header[4]       <= 32'hc0a801a9;                 //192.168.1.169 destination ip address
			ip_header[5]       <= 32'h1f901f90;                 //source port(2 Bytes) and destination port(2 bytes)
            ip_header[6]       <= {16'd108, 16'h0000};           //Data length(2Bytes) and checksum(2bytes):None
                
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
            else  begin
                ip_header[2][15:0] <= ~check_buffer[15:0]; //header checksum
                i <= 0;
                tx_state <= FS_SEND55;
            end
			//tx_total_count <= 8'd0;
        end
            
        FS_SEND55: begin //Send out 7 preamble 55, one SOF(d5)
            if (i==0) begin
                dataout[7:0] <= preamble[0][7:0]; 
                txen  <= 1'b1;            //enable Tx
                txer_tmp  <= 1'b0;
                i <= i + 1'b1;
            end 
			else if (i==1) begin
                dataout[7:0] <= preamble[1][7:0]; 
                txen  <= 1'b1;	
                txer_tmp  <= 1'b0;
                i <= i + 1'b1;
            end
            else if (i==2) begin
                dataout[7:0] <= preamble[2][7:0]; 
                txen  <= 1'b1;	
                txer_tmp  <= 1'b0;
                i <= i + 1'b1;
            end
            else if (i==3) begin
                dataout[7:0] <= preamble[3][7:0]; 
                txen  <= 1'b1;  	
                txer_tmp  <= 1'b0;
                i <= i + 1'b1;
            end
            else if (i==4) begin
                dataout[7:0] <= preamble[4][7:0]; 
                txen  <= 1'b1;            	
                txer_tmp  <= 1'b0;
                i <= i + 1'b1;
            end
            else if (i==5) begin
                dataout[7:0] <= preamble[5][7:0]; 
                txen  <= 1'b1;            //enable Tx
                txer_tmp  <= 1'b0;
                i <= i + 1'b1;
            end
            else if (i==6) begin
                dataout[7:0] <= preamble[6][7:0]; 
                txen  <= 1'b1;            //enable Tx
                txer_tmp  <= 1'b0;
                i <= i + 1'b1;
            end
            else if (i==7) begin
                dataout[7:0] <= preamble[7][7:0]; 
                txen  <= 1'b1;            //enable Tx
                txer_tmp  <= 1'b0;
                i <= 0;
                tx_state <= FS_SEND_MAC;
				tx_crc = crc_data(datain_reg[7:0], 32'hffff_ffff);
            end
			tx_total_count <= 8'd0;
		end
        
        FS_SEND_MAC: begin //Send out destination MAC address, source MAC address, and the type of IP
		   // tx_total_count <= tx_total_count + 1'd1;
            if(i == 13) begin
                dataout[7:0] <= mac_addr[13][7:0]; 
                txen  <= 1'b1;            //enable Tx
                txer_tmp  <= 1'b0;
                tx_crc = crc_data(mac_addr[13][7:0], tx_crc);
                i <= 0;
                j <= 0;
                tx_state <= FS_SEND_HEADER;
            end
            else begin
                if (i==0)
                   tx_crc = crc_data(mac_addr[i][7:0], 32'hffff_ffff);
                else 
                   tx_crc = crc_data(mac_addr[i][7:0], tx_crc);
                dataout[7:0] <= mac_addr[i][7:0]; 
                txen  <= 1'b1;            //enable Tx
                txer_tmp  <= 1'b0;   
                i <= i + 1'b1;
            end
        end
        
        FS_SEND_HEADER: begin //Send out 5 32-bit IP head
		   // tx_total_count <= tx_total_count + 1'd1;
            if(i==0) begin 
                dataout[7:0] <= ip_header[j][31:24]; 
                tx_crc = crc_data(ip_header[j][31:24], tx_crc);  
                txen  <= 1'b1;  
                txer_tmp  <= 1'b0;
                i <= i + 1'b1;
            end
            else if(i==1) begin
                dataout[7:0] <= ip_header[j][23:16]; 
                tx_crc = crc_data(ip_header[j][23:16], tx_crc);  
                txen  <= 1'b1;  
                txer_tmp  <= 1'b0;
                i <= i + 1'b1;
            end 
            else if(i==2) begin 
                dataout[7:0] <= ip_header[j][15:8]; 
                tx_crc = crc_data(ip_header[j][15:8], tx_crc);  
                txen  <= 1'b1;  
                txer_tmp  <= 1'b0;
                i <= i + 1'b1;
            end
            else if(i==3) begin 
                dataout[7:0] <= ip_header[j][7:0]; 
                tx_crc = crc_data(ip_header[j][7:0], tx_crc);  
                txen  <= 1'b1;  
                txer_tmp  <= 1'b0;
                i <= 0;
                if (j != 2) begin
				//if (j != 6) begin
                    j <= j + 1'b1;
                end
                else begin
                    j <= 0;
                    tx_state <= FS_SEND_DATA;
                end
            end
        end
        
        FS_SEND_DATA: begin//Send out UDP data 
		   // tx_total_count <= tx_total_count + 1'd1;
            if(i==0) begin
                dataout[7:0] <= datain_reg[47:40]; 
                tx_crc = crc_data(datain_reg[47:40], tx_crc);
                txen  <= 1'b1;  
                txer_tmp  <= 1'b0;
                i <= i + 1'b1;
            end
            else if(i==1) begin
                dataout[7:0] <= datain_reg[39:32]; 
                tx_crc = crc_data(datain_reg[39:32], tx_crc);
                txen  <= 1'b1;  
                txer_tmp  <= 1'b0;
                i <= i + 1'b1;
            end	
            else if(i==2) begin
                dataout[7:0] <= datain_reg[31:24]; 
                tx_crc = crc_data(datain_reg[31:24], tx_crc);
                txen  <= 1'b1;  
                txer_tmp  <= 1'b0;
				i <= 0;
                tx_state <= FS_SEND_CRC;
				
            end
			/***
		
			if (i == 0) begin
			   dataout[7:0] <=local_node_id[7:0];
			   tx_crc = crc_data(local_node_id[7:0], tx_crc);
			end
			else begin
			   dataout[7:0] <= 8'h35;
			   tx_crc = crc_data(8'h35, tx_crc);
			end
            
            txen  <= 1'b1;  
            txer_tmp  <= 1'b0;
			
			if (i <= 100) begin
			    i <= i + 1'b1;
			end
			else begin
                i <= 0;
                tx_state <= FS_SEND_CRC;
			end
			**/
        end
          
        FS_SEND_CRC: begin //Send out 32-bit tx_crc
		    //tx_total_count <= tx_total_count + 1'd1;
            if(i==0) begin
                dataout[7:0] <= {~tx_crc[24], ~tx_crc[25], ~tx_crc[26], ~tx_crc[27],~tx_crc[28], ~tx_crc[29], ~tx_crc[30], ~tx_crc[31]};
                i <= i + 1'b1;
            end
            else if(i==1) begin
                dataout[7:0] <= {~tx_crc[16], ~tx_crc[17], ~tx_crc[18], ~tx_crc[19], ~tx_crc[20], ~tx_crc[21], ~tx_crc[22], ~tx_crc[23]}; 
                i <= i + 1'b1;
            end
            else if(i==2) begin 
                dataout[7:0] <= {~tx_crc[8], ~tx_crc[9], ~tx_crc[10], ~tx_crc[11],~tx_crc[12], ~tx_crc[13], ~tx_crc[14], ~tx_crc[15]};
                i <= i + 1'b1;
            end
            else if(i==3) begin 
                dataout[7:0] <= {~tx_crc[0], ~tx_crc[1], ~tx_crc[2], ~tx_crc[3],~tx_crc[4], ~tx_crc[5], ~tx_crc[6], ~tx_crc[7]}; 
                i <= 0;
                tx_state <= FS_IDLE;
            end
        end
        default:
            tx_state<=FS_IDLE;
        endcase
    end 
end


reg [`CRC_WIDTH-1:0] rx_crc;
reg [7:0]   rx_total_count;
reg [47:0]  rx_app_data;
reg         goodudpframe;
reg [7:0]   count_55;
reg [1:0]   rx_state;
reg         is_pass_to_next_node;

localparam 
          FS_IDLE          = 2'b00,
          FS_SIX_55        = 2'b01,
          FS_SPD_D5        = 2'b10,
          FS_GET_APP_DATA  = 2'b11;



always@(posedge rx_clk or negedge rst_n)
begin
    if (!rst_n) begin
        is_pass_to_next_node = `NO;
		rx_state <= FS_IDLE;
    end
    else 
    begin 
        case (rx_state)
        FS_IDLE: begin
            if (rx_datain[7:0] == 8'h55) begin//&& rx_dv)
                rx_state <= FS_SIX_55;
                count_55 <= 0;
            end
        end
        FS_SIX_55: begin
            if (rx_datain[7:0] == 8'h55) begin// && rx_dv) 
                if (count_55 == 5)
                      rx_state <= FS_SPD_D5;
                else
                  count_55 <= count_55 + 1'b1;
            end
            else
                rx_state <= FS_IDLE;
        end
        FS_SPD_D5: begin
            if(rx_datain[7:0] == 8'hD5) begin// && rx_dv) 
                rx_state <= FS_GET_APP_DATA;
                rx_total_count <= 0;
                goodudpframe = 1;
            end
            else begin
                rx_state <= FS_IDLE;
            end
        end
        FS_GET_APP_DATA: begin
            case (rx_total_count)
            0:
                if (rx_datain[7:0] != 8'hff) //  && rx_dv)
                   goodudpframe = 0;   
            1:
                if (rx_datain[7:0] != 8'hff) // && rx_dv)
                   goodudpframe = 0;
            2:
                if (rx_datain[7:0] != 8'hff) // && rx_dv)
                   goodudpframe = 0;   
            3:
                if (rx_datain[7:0] != 8'hff) // && rx_dv)
                   goodudpframe = 0;
            4:
                if (rx_datain[7:0] != 8'hff) // && rx_dv)
                   goodudpframe = 0;   
            5:
                if (rx_datain[7:0] != 8'hff) // && rx_dv) 
                   goodudpframe = 0;
            6:  
                if (rx_datain[7:0] != 8'h00) // && rx_dv)
                   goodudpframe = 0; 
            7:
                if (rx_datain[7:0] != 8'h0a) // && rx_dv)
                   goodudpframe = 0;
            8:
                if (rx_datain[7:0] != 8'h35) // && rx_dv)
                   goodudpframe = 0;   
            9:
                if (rx_datain[7:0] != 8'h01) // && rx_dv)
                   goodudpframe = 0;
            10:
                if (rx_datain[7:0] != 8'hFE) // && rx_dv)
                   goodudpframe = 0;   
            11: 
                if (rx_datain[7:0] != 8'hC0) // && rx_dv)
                   goodudpframe = 0;
	    		   
            12:
                if (rx_datain[7:0] != 8'h08) // && rx_dv)
                   goodudpframe = 0;
            13: 
                if (rx_datain[7:0] != 8'h00) // && rx_dv)
                   goodudpframe = 0; 
            14,15,16,17: begin  end // 16'h4300;  length  				   
	    	18: //owner_node_id
	    	    begin
	    	        rx_owner_id <= rx_datain[7:0];
	    	    end
	    	19,20,21:
	    	    begin // Package sn Fragment offset  
			    end
            		
	    	22: begin   // TTL(1 BYTE)
					if (i_id_valid == `NO) begin
					    o_id_set      <= 1'b1;
                        o_id_set      <= rx_datain[7:0] - 1'b1;;	
                        local_node_id <= rx_datain[7:0] - 1'b1;
					end
					else begin
					    local_node_id <= i_id_data;
					end
					rx_ttl[7:0] <= rx_datain[7:0] - 1'b1;
	    		end 
	    	23,24: begin  // Protocol:11( self define) 
	    		end 
	    	25: begin
	    	        if (local_node_id == rx_owner_id)  //the sender is itself, then stop sending
                        is_pass_to_next_node <= `NO; 
                    else 
                        is_pass_to_next_node <= `YES;
	    	    end
	    	
	    	26,27,28: 	   
                begin
                    rx_app_data <= {rx_app_data[39:0], rx_datain[7:0]}; 
					tp <= 0;
                end
            29:
                begin
                    if (rx_datain[7:0] != {~rx_crc[24], ~rx_crc[25], ~rx_crc[26], ~rx_crc[27], ~rx_crc[28], ~rx_crc[29], ~rx_crc[30], ~rx_crc[31]}) 
                      goodudpframe <= 0;
                end
            
            30:
                begin
                    if (rx_datain[7:0] != {~rx_crc[16], ~rx_crc[17], ~rx_crc[18], ~rx_crc[19],~rx_crc[20], ~rx_crc[21], ~rx_crc[22], ~rx_crc[23]}) 
                      goodudpframe <= 0;
                end
            31:
                begin
                    if (rx_datain[7:0] != {~rx_crc[8], ~rx_crc[9], ~rx_crc[10], ~rx_crc[11],~rx_crc[12], ~rx_crc[13], ~rx_crc[14], ~rx_crc[15]}) 
                        goodudpframe <= 0;
                end
            32:
                begin
                    if (rx_datain[7:0] != {~rx_crc[0], ~rx_crc[1], ~rx_crc[2], ~rx_crc[3], ~rx_crc[4], ~rx_crc[5], ~rx_crc[6], ~rx_crc[7]}) 
                        goodudpframe <= 0;
                    rx_total_count <= 33;
                end
            33:
                begin  
                    //test <= goodudpframe;
                    if (goodudpframe) begin 
	    				rx_data_app[47:0] <= rx_app_data[47:0]; //32bit RS232; 32bit RS485; 1bit active232; 1bit active485
                        if (is_pass_to_next_node == `YES) 
	    				   rx_fifo_wr_req  <= 1;
	    				else 
	    				   rx_fifo_wr_req  <= 0;
	    				tp <= 1;   
                    end
                    else 
                        rx_fifo_wr_req  <= 0;
                end  
            endcase
            
            
	    	if (rx_total_count > 33) begin
                rx_state <= FS_IDLE; 
                rx_total_count <= 0;
                rx_fifo_wr_req  <= 0;
            end
            else begin
                rx_total_count <= rx_total_count + 1'b1;
            end 
            
            if (rx_total_count == 0)
                rx_crc = crc_data(rx_datain[7:0], 32'hffff_ffff);
            else if (rx_total_count > 0 && rx_total_count < 29)
                rx_crc = crc_data(rx_datain[7:0], rx_crc);
        end    
          
        default:
            begin
               rx_state <= FS_IDLE; 
               rx_total_count = 0;
        end
        endcase
   end
end 

//This one is correct
function [`CRC_WIDTH-1:0] crc_data;
    input [`INPUT_DATA_WIDTH-1:0] data_in;
    input [`CRC_WIDTH-1:0] tx_crc;
    reg [7:0] Data;
    begin
        Data= {data_in[0],data_in[1],data_in[2],data_in[3],data_in[4],data_in[5],data_in[6],data_in[7]};
        crc_data[0] = tx_crc[24] ^ tx_crc[30] ^ Data[0] ^ Data[6];
        crc_data[1] = tx_crc[24] ^ tx_crc[25] ^ tx_crc[30] ^ tx_crc[31] ^ Data[0] ^ Data[1] ^ Data[6] ^ Data[7];
        crc_data[2] = tx_crc[24] ^ tx_crc[25] ^ tx_crc[26] ^ tx_crc[30] ^ tx_crc[31] ^ Data[0] ^ Data[1] ^ Data[2] ^ Data[6] ^ Data[7];
        crc_data[3] = tx_crc[25] ^ tx_crc[26] ^ tx_crc[27] ^ tx_crc[31] ^ Data[1] ^ Data[2] ^ Data[3] ^ Data[7];
        crc_data[4] = tx_crc[24] ^ tx_crc[26] ^ tx_crc[27] ^ tx_crc[28] ^ tx_crc[30] ^ Data[0] ^ Data[2] ^ Data[3] ^ Data[4] ^ Data[6];
        crc_data[5] = tx_crc[24] ^ tx_crc[25] ^ tx_crc[27] ^ tx_crc[28] ^ tx_crc[29] ^ tx_crc[30] ^ tx_crc[31] ^ Data[0] ^ Data[1] ^ Data[3] ^ Data[4] ^ Data[5] ^ Data[6] ^ Data[7];
        crc_data[6] = tx_crc[25] ^ tx_crc[26] ^ tx_crc[28] ^ tx_crc[29] ^ tx_crc[30] ^ tx_crc[31] ^ Data[1] ^ Data[2] ^ Data[4] ^ Data[5] ^ Data[6] ^ Data[7];
        crc_data[7] = tx_crc[24] ^ tx_crc[26] ^ tx_crc[27] ^ tx_crc[29] ^ tx_crc[31] ^ Data[0] ^ Data[2] ^ Data[3] ^ Data[5] ^ Data[7];
        crc_data[8] = tx_crc[0] ^ tx_crc[24] ^ tx_crc[25] ^ tx_crc[27] ^ tx_crc[28] ^ Data[0] ^ Data[1] ^ Data[3] ^ Data[4];
        crc_data[9] = tx_crc[1] ^ tx_crc[25] ^ tx_crc[26] ^ tx_crc[28] ^ tx_crc[29] ^ Data[1] ^ Data[2] ^ Data[4] ^ Data[5];
        crc_data[10] = tx_crc[2] ^ tx_crc[24] ^ tx_crc[26] ^ tx_crc[27] ^ tx_crc[29] ^ Data[0] ^ Data[2] ^ Data[3] ^ Data[5];
        crc_data[11] = tx_crc[3] ^ tx_crc[24] ^ tx_crc[25] ^ tx_crc[27] ^ tx_crc[28] ^ Data[0] ^ Data[1] ^ Data[3] ^ Data[4];
        crc_data[12] = tx_crc[4] ^ tx_crc[24] ^ tx_crc[25] ^ tx_crc[26] ^ tx_crc[28] ^ tx_crc[29] ^ tx_crc[30] ^ Data[0] ^ Data[1] ^ Data[2] ^ Data[4] ^ Data[5] ^ Data[6];
        crc_data[13] = tx_crc[5] ^ tx_crc[25] ^ tx_crc[26] ^ tx_crc[27] ^ tx_crc[29] ^ tx_crc[30] ^ tx_crc[31] ^ Data[1] ^ Data[2] ^ Data[3] ^ Data[5] ^ Data[6] ^ Data[7];
        crc_data[14] = tx_crc[6] ^ tx_crc[26] ^ tx_crc[27] ^ tx_crc[28] ^ tx_crc[30] ^ tx_crc[31] ^ Data[2] ^ Data[3] ^ Data[4] ^ Data[6] ^ Data[7];
        crc_data[15] =  tx_crc[7] ^ tx_crc[27] ^ tx_crc[28] ^ tx_crc[29] ^ tx_crc[31] ^ Data[3] ^ Data[4] ^ Data[5] ^ Data[7];
        crc_data[16] = tx_crc[8] ^ tx_crc[24] ^ tx_crc[28] ^ tx_crc[29] ^ Data[0] ^ Data[4] ^ Data[5];
        crc_data[17] = tx_crc[9] ^ tx_crc[25] ^ tx_crc[29] ^ tx_crc[30] ^ Data[1] ^ Data[5] ^ Data[6];
        crc_data[18] = tx_crc[10] ^ tx_crc[26] ^ tx_crc[30] ^ tx_crc[31] ^ Data[2] ^ Data[6] ^ Data[7];
        crc_data[19] = tx_crc[11] ^ tx_crc[27] ^ tx_crc[31] ^ Data[3] ^ Data[7];
        crc_data[20] = tx_crc[12] ^ tx_crc[28] ^ Data[4];
        crc_data[21] = tx_crc[13] ^ tx_crc[29] ^ Data[5];
        crc_data[22] = tx_crc[14] ^ tx_crc[24] ^ Data[0];
        crc_data[23] = tx_crc[15] ^ tx_crc[24] ^ tx_crc[25] ^ tx_crc[30] ^ Data[0] ^ Data[1] ^ Data[6];
        crc_data[24] = tx_crc[16] ^ tx_crc[25] ^ tx_crc[26] ^ tx_crc[31] ^ Data[1] ^ Data[2] ^ Data[7];
        crc_data[25] = tx_crc[17] ^ tx_crc[26] ^ tx_crc[27] ^ Data[2] ^ Data[3];
        crc_data[26] = tx_crc[18] ^ tx_crc[24] ^ tx_crc[27] ^ tx_crc[28] ^ tx_crc[30] ^ Data[0] ^ Data[3] ^ Data[4] ^ Data[6];
        crc_data[27] = tx_crc[19] ^ tx_crc[25] ^ tx_crc[28] ^ tx_crc[29] ^ tx_crc[31] ^ Data[1] ^ Data[4] ^ Data[5] ^ Data[7];
        crc_data[28] = tx_crc[20] ^ tx_crc[26] ^ tx_crc[29] ^ tx_crc[30] ^ Data[2] ^ Data[5] ^ Data[6];
        crc_data[29] = tx_crc[21] ^ tx_crc[27] ^ tx_crc[30] ^ tx_crc[31] ^ Data[3] ^ Data[6] ^ Data[7];
        crc_data[30] = tx_crc[22] ^ tx_crc[28] ^ tx_crc[31] ^ Data[4] ^ Data[7];
        crc_data[31] = tx_crc[23] ^ tx_crc[29] ^ Data[5];
    end
endfunction





endmodule


