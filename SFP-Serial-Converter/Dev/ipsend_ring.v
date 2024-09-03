`timescale 1ns / 1ps

`define CRC_WIDTH         32
`define INPUT_DATA_WIDTH  8

`define MAX_APP_DATA_LEN  500

`define IDLE      1
`define NO_IDLE   0

/****************************************/
//      GMII(MII) UDP Sending Module
/****************************************/

module ipsend_ring(
        input              polling,
        input              rst,
        input              clk,                   //GMII tx_clk
        output reg         txen,                  //RGMII tx_en
        output wire        txer,                  //RGMII tx_er
        output reg [7:0]   dataout,              //RGMII dataout

        input      [47:0]  datain,               //raw data will be sent out 
        input              ready,                 //fifo is ready
        output reg         req,                   //normal FIFO req
		
		input              uart_line_status,
		input              uart_fifo_empty,
		input       [7:0]  i_uart_data,
		
		input              bits_valid,
		input      [31:0]  bits_data,
		
		input              master,
		
		output reg         uart_fifo_rd_req,
		output reg         uart_fifo_clr,
		output reg         tp
    );


reg [3:0] tx_state;


reg [47:0]   datain_reg;
//reg [8191:0] polling_datain_reg;

reg [31:0]  ip_header [6:0];                  //Data segment is 1K

reg [7:0]   preamble [7:0];                    //preamble
reg [7:0]   mac_addr [13:0];                   //mac address
    
reg [7:0]   i,j;
reg [9:0]   tx_cnt;
reg [31:0]  check_buffer;
reg [31:0] time_counter;
reg [`CRC_WIDTH-1:0] crc;
reg [7:0] uart_data [511:0]; 
reg [8:0] uart_total_bytes;

reg [31:0] bits_per_pulse_data;

reg txer_tmp;
assign txer = txen ^ txer_tmp;

localparam 
          FS_IDLE             = 4'b0000,
		  FS_READ_DATA        = 4'b0001,
		  FS_READ_UART_REQ    = 4'b0010,
		  FS_READ_UART_DATA   = 4'b0111,
          FS_START            = 4'b1000,
          FS_MAKE             = 4'b1001,
          FS_SEND55           = 4'b1010,
          FS_SEND_MAC         = 4'b1011,
          FS_SEND_HEADER      = 4'b1100,
          FS_SEND_DATA        = 4'b1101,
          FS_SEND_CRC         = 4'b1111;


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
	time_counter = 0;
	req     = 1'b0;
	uart_total_bytes = 9'h0;
	uart_fifo_clr = 1'b0;
end


//UDP Send module 
//always@(negedge clk)
always@(posedge clk)
begin	
    begin	
        case(tx_state)
        FS_IDLE: begin
            txer_tmp  <= 1'b0;
            txen  <= 1'b0;
            j     <= 0;
            i     <= 0;
            dataout[7:0] <= 8'b0;
            //if (time_counter >= 32'hf000) //wait for the Interpacket Gap (IFG), 40*4=160 bit time
            begin
                if (!polling) begin	 //transparent mode	
                    if (ready) //request data from FIFO
                    begin
                        req   <= 1'b1;
			    		tx_state <= FS_READ_DATA;
                    end
                    else 
                        req   <= 1'b0;
			    end
			    else begin
			        req   <= 1'b0;
			        if (uart_line_status == `IDLE && !uart_fifo_empty)  //request data from FIFO
                    begin
			    		tx_state <= FS_READ_DATA;
						uart_total_bytes[8:0] <= 9'h0;
                    end
                    else 
                        tx_state <= FS_IDLE;
			    end
            //    time_counter<=0;
            end
           //else
           //    time_counter  <= time_counter + 1'b1;
        end
		FS_READ_DATA: begin
		    req   <= 1'b0;
			if (!polling) begin
                datain_reg[47:0] <= datain;       //prepare the data which will be sent
				tx_state <= FS_START;
			end
			else begin
			    if (bits_valid) begin
				    uart_data[0] <= master;
                    uart_data[1] <= bits_data[7:0];
					uart_data[2] <= bits_data[15:8];
					uart_data[3] <= bits_data[23:16];
					uart_data[4] <= bits_data[31:24];
                    uart_total_bytes[8:0] <= 9'd4;	
					tx_state <= FS_READ_UART_REQ;
                end
                else begin
				    uart_fifo_rd_req <= 1'b0;
			        tx_state <= FS_IDLE;
			    end
			end
		end
		
		FS_READ_UART_REQ: begin
		    if (uart_line_status == `IDLE && !uart_fifo_empty) begin //request data from FIFO
		        uart_fifo_rd_req <= 1'b1;
                tx_state <= FS_READ_UART_DATA;				
			end
			else begin
			    tx_state <= FS_START;
				uart_fifo_rd_req <= 1'b0;
				uart_fifo_clr <= 1'b1;
			end
		end
		
		FS_READ_UART_DATA: begin
		    uart_fifo_rd_req <= 1'b0;
            uart_data[uart_total_bytes] <= i_uart_data[7:0];
            if (uart_total_bytes < `MAX_APP_DATA_LEN) begin			
                uart_total_bytes <= uart_total_bytes + 1'h1;	
                tx_state <= FS_READ_UART_REQ;
            end	
            else begin
			    tx_state <= FS_IDLE;
				uart_fifo_clr <= 1'b0;
			end
		end
		
        FS_START: begin//IP header
		    uart_fifo_clr <= 1'b0;
            if (!polling) begin	 //transparent mode	    			
				ip_header[0]       <= {16'h4300, 16'd26};           //Version:4; IP Header length:20. IP Total length:ipheader(20) + raw data(6)
                ip_header[1][31:16]<= ip_header[1][31:16] + 1'b1;   //Package sn
                ip_header[1][15:0] <= 16'h4000;                     //Fragment offset
                ip_header[2]       <= 32'h80FF0000;                 //mema[2][15:0] Protocol:FF(self defined)
                ip_header[3]       <= 32'hc0a801fe;                 //192.168.1.254 source ip address
                ip_header[4]       <= 32'hc0a801a9;                 //192.168.1.169 destination ip address
			end
			else begin //polling mode
				ip_header[0][31:16] <= 16'h4500;          // <= {16'h4500, uart_total_bytes};   //IP Header length:20;  
				ip_header[0][15:0] <= uart_total_bytes + 16'd28;               //udp header(8) + raw data(100)
															        //Total length: 128 BYTES
                ip_header[1][31:16]<= ip_header[1][31:16] + 1'b1;   //Package sn
                ip_header[1][15:0] <= 16'h4000;                     //Fragment offset
                ip_header[2]       <= 32'h80110000;                 //mema[2][15:0] Protocol:17(UDP)
                ip_header[3]       <= 32'hc0a801fe;                 //192.168.1.254 source ip address
                ip_header[4]       <= 32'hc0a801a9;                 //192.168.1.169 destination ip address
                ip_header[5]       <= 32'h1f901f90;                 //source port(2 Bytes) and destination port(2 bytes)
                ip_header[6][31:16] <= uart_total_bytes + 16'd8; //       <= {udp_len, 16'h0000};           //Data length(2Bytes) and checksum(2bytes):None
				ip_header[6][15:0] <= 16'h0000; 
			end
            tx_state <= FS_MAKE;
            i <= 0;
			
        end
         
        FS_MAKE: begin  //generate package head checksum
            if(i==0) begin
                check_buffer <= ip_header[0][15:0]+ip_header[0][31:16]+ip_header[1][15:0]+ip_header[1][31:16]+ip_header[2][15:0]+
                        ip_header[2][31:16]+ip_header[3][15:0]+ip_header[3][31:16]+ip_header[4][15:0]+ip_header[4][31:16];
                i <= i + 1'b1;
            end
            else if(i==1) begin
                check_buffer[15:0] <= check_buffer[31:16]+check_buffer[15:0];
                i <= i + 1'b1;
            end
            else  begin
                ip_header[2][15:0] <= ~check_buffer[15:0]; //header checksum
                i <= 0;
                tx_state <= FS_SEND55;
            end
        end
            
        FS_SEND55: begin //Send out 7 preamble 55, one SOF(d5)
            if (i==0) begin
                dataout[7:0] <= preamble[0][7:0]; 
                txen  <= 1'b1;            //enable Tx
                txer_tmp  <= 1'b0;
                i <= i + 1'b1;
				tp <= 0;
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
				crc = crc_data(datain[7:0], 32'hffff_ffff);
            end
        end
        
        FS_SEND_MAC: begin //Send out destination MAC address, source MAC address, and the type of IP
            if(i == 13) begin
                dataout[7:0] <= mac_addr[13][7:0]; 
                txen  <= 1'b1;            //enable Tx
                txer_tmp  <= 1'b0;
                crc = crc_data(mac_addr[13][7:0], crc);
                i <= 0;
                j <= 0;
                tx_state <= FS_SEND_HEADER;
            end
            else begin
                if (i==0)
                   crc = crc_data(mac_addr[i][7:0], 32'hffff_ffff);
                else 
                   crc = crc_data(mac_addr[i][7:0], crc);
                dataout[7:0] <= mac_addr[i][7:0]; 
                txen  <= 1'b1;            //enable Tx
                txer_tmp  <= 1'b0;   
                i <= i + 1'b1;
            end
        end
        
        FS_SEND_HEADER: begin //Send out 5 32-bit IP head
            if(i==0) begin 
                dataout[7:0] <= ip_header[j][31:24]; 
                crc = crc_data(ip_header[j][31:24], crc);  
                txen  <= 1'b1;  
                txer_tmp  <= 1'b0;
                i <= i + 1'b1;
            end
            else if(i==1) begin
                dataout[7:0] <= ip_header[j][23:16]; 
                crc = crc_data(ip_header[j][23:16], crc);  
                txen  <= 1'b1;  
                txer_tmp  <= 1'b0;
                i <= i + 1'b1;
            end 
            else if(i==2) begin 
                dataout[7:0] <= ip_header[j][15:8]; 
                crc = crc_data(ip_header[j][15:8], crc);  
                txen  <= 1'b1;  
                txer_tmp  <= 1'b0;
                i <= i + 1'b1;
            end
            else if(i==3) begin 
                dataout[7:0] <= ip_header[j][7:0]; 
                crc = crc_data(ip_header[j][7:0], crc);  
                txen  <= 1'b1;  
                txer_tmp  <= 1'b0;
                i <= 0;
				if (!polling) begin
                    if (j != 2) begin
                        j <= j + 1'b1;
                    end
                    else begin
                        j <= 0;
                        tx_state <= FS_SEND_DATA;
                    end
				end
				else begin
				    if (j != 6) begin
                        j <= j + 1'b1;
                    end
                    else begin
                        j <= 0;
                        tx_state <= FS_SEND_DATA;
                    end
				end
            end
        end
        
        FS_SEND_DATA: begin//Send out UDP data 
		    if (!polling) begin
                if(i==0) begin
                    dataout[7:0] <= datain_reg[47:40]; 
                    crc = crc_data(datain_reg[47:40], crc);
                    txen  <= 1'b1;  
                    txer_tmp  <= 1'b0;
                    i <= i + 1'b1;
                end
                else if(i==1) begin
                    dataout[7:0] <= datain_reg[39:32]; 
                    crc = crc_data(datain_reg[39:32], crc);
                    txen  <= 1'b1;  
                    txer_tmp  <= 1'b0;
                    i <= i + 1'b1;
                end	
                else if(i==2) begin
                    dataout[7:0] <= datain_reg[31:24]; 
                    crc = crc_data(datain_reg[31:24], crc);
                    txen  <= 1'b1;  
                    txer_tmp  <= 1'b0;
                    //i <= i + 1'b1;
					i <= 0;
                    tx_state <= FS_SEND_CRC;
					
                end
			end
            else begin
				dataout[7:0] <= uart_data[i][7:0];
                crc = crc_data(uart_data[i][7:0], crc);
                txen  <= 1'b1;  
                txer_tmp  <= 1'b0;
				if (i < uart_total_bytes) begin
				    i <= i + 1'b1;
				end
				else begin
                    i <= 0;
                    tx_state <= FS_SEND_CRC;
				end
            end			
        end
          
        FS_SEND_CRC: begin //Send out 32-bit CRC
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
        end
        default:
            tx_state<=FS_IDLE;
        endcase
    end 
end

//This one is correct
function [`CRC_WIDTH-1:0] crc_data;
    input [`INPUT_DATA_WIDTH-1:0] data_in;
    input [`CRC_WIDTH-1:0] crc;
    reg [7:0] Data;
    begin
        Data= {data_in[0],data_in[1],data_in[2],data_in[3],data_in[4],data_in[5],data_in[6],data_in[7]};
        crc_data[0] = crc[24] ^ crc[30] ^ Data[0] ^ Data[6];
        crc_data[1] = crc[24] ^ crc[25] ^ crc[30] ^ crc[31] ^ Data[0] ^ Data[1] ^ Data[6] ^ Data[7];
        crc_data[2] = crc[24] ^ crc[25] ^ crc[26] ^ crc[30] ^ crc[31] ^ Data[0] ^ Data[1] ^ Data[2] ^ Data[6] ^ Data[7];
        crc_data[3] = crc[25] ^ crc[26] ^ crc[27] ^ crc[31] ^ Data[1] ^ Data[2] ^ Data[3] ^ Data[7];
        crc_data[4] = crc[24] ^ crc[26] ^ crc[27] ^ crc[28] ^ crc[30] ^ Data[0] ^ Data[2] ^ Data[3] ^ Data[4] ^ Data[6];
        crc_data[5] = crc[24] ^ crc[25] ^ crc[27] ^ crc[28] ^ crc[29] ^ crc[30] ^ crc[31] ^ Data[0] ^ Data[1] ^ Data[3] ^ Data[4] ^ Data[5] ^ Data[6] ^ Data[7];
        crc_data[6] = crc[25] ^ crc[26] ^ crc[28] ^ crc[29] ^ crc[30] ^ crc[31] ^ Data[1] ^ Data[2] ^ Data[4] ^ Data[5] ^ Data[6] ^ Data[7];
        crc_data[7] = crc[24] ^ crc[26] ^ crc[27] ^ crc[29] ^ crc[31] ^ Data[0] ^ Data[2] ^ Data[3] ^ Data[5] ^ Data[7];
        crc_data[8] = crc[0] ^ crc[24] ^ crc[25] ^ crc[27] ^ crc[28] ^ Data[0] ^ Data[1] ^ Data[3] ^ Data[4];
        crc_data[9] = crc[1] ^ crc[25] ^ crc[26] ^ crc[28] ^ crc[29] ^ Data[1] ^ Data[2] ^ Data[4] ^ Data[5];
        crc_data[10] = crc[2] ^ crc[24] ^ crc[26] ^ crc[27] ^ crc[29] ^ Data[0] ^ Data[2] ^ Data[3] ^ Data[5];
        crc_data[11] = crc[3] ^ crc[24] ^ crc[25] ^ crc[27] ^ crc[28] ^ Data[0] ^ Data[1] ^ Data[3] ^ Data[4];
        crc_data[12] = crc[4] ^ crc[24] ^ crc[25] ^ crc[26] ^ crc[28] ^ crc[29] ^ crc[30] ^ Data[0] ^ Data[1] ^ Data[2] ^ Data[4] ^ Data[5] ^ Data[6];
        crc_data[13] = crc[5] ^ crc[25] ^ crc[26] ^ crc[27] ^ crc[29] ^ crc[30] ^ crc[31] ^ Data[1] ^ Data[2] ^ Data[3] ^ Data[5] ^ Data[6] ^ Data[7];
        crc_data[14] = crc[6] ^ crc[26] ^ crc[27] ^ crc[28] ^ crc[30] ^ crc[31] ^ Data[2] ^ Data[3] ^ Data[4] ^ Data[6] ^ Data[7];
        crc_data[15] =  crc[7] ^ crc[27] ^ crc[28] ^ crc[29] ^ crc[31] ^ Data[3] ^ Data[4] ^ Data[5] ^ Data[7];
        crc_data[16] = crc[8] ^ crc[24] ^ crc[28] ^ crc[29] ^ Data[0] ^ Data[4] ^ Data[5];
        crc_data[17] = crc[9] ^ crc[25] ^ crc[29] ^ crc[30] ^ Data[1] ^ Data[5] ^ Data[6];
        crc_data[18] = crc[10] ^ crc[26] ^ crc[30] ^ crc[31] ^ Data[2] ^ Data[6] ^ Data[7];
        crc_data[19] = crc[11] ^ crc[27] ^ crc[31] ^ Data[3] ^ Data[7];
        crc_data[20] = crc[12] ^ crc[28] ^ Data[4];
        crc_data[21] = crc[13] ^ crc[29] ^ Data[5];
        crc_data[22] = crc[14] ^ crc[24] ^ Data[0];
        crc_data[23] = crc[15] ^ crc[24] ^ crc[25] ^ crc[30] ^ Data[0] ^ Data[1] ^ Data[6];
        crc_data[24] = crc[16] ^ crc[25] ^ crc[26] ^ crc[31] ^ Data[1] ^ Data[2] ^ Data[7];
        crc_data[25] = crc[17] ^ crc[26] ^ crc[27] ^ Data[2] ^ Data[3];
        crc_data[26] = crc[18] ^ crc[24] ^ crc[27] ^ crc[28] ^ crc[30] ^ Data[0] ^ Data[3] ^ Data[4] ^ Data[6];
        crc_data[27] = crc[19] ^ crc[25] ^ crc[28] ^ crc[29] ^ crc[31] ^ Data[1] ^ Data[4] ^ Data[5] ^ Data[7];
        crc_data[28] = crc[20] ^ crc[26] ^ crc[29] ^ crc[30] ^ Data[2] ^ Data[5] ^ Data[6];
        crc_data[29] = crc[21] ^ crc[27] ^ crc[30] ^ crc[31] ^ Data[3] ^ Data[6] ^ Data[7];
        crc_data[30] = crc[22] ^ crc[28] ^ crc[31] ^ Data[4] ^ Data[7];
        crc_data[31] = crc[23] ^ crc[29] ^ Data[5];
    end
endfunction


endmodule


