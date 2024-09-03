`timescale 1ns / 1ps
`define board_input  0
`define board_output 1
`define board_adc    2
`define board_dac    3
`define board_4wire  4
`define board_fxs    5
`define board_fxo    6
`define board_serial 7

`define CRC_WIDTH         32
`define INPUT_DATA_WIDTH  8

`define  RING_MODE        1
`define  NO_RING_MODE     0

`define MAX_APP_DATA_LEN  500

/****************************************/
//      gmii  data receive           //
/****************************************/
module ipreceive(
            input              clk,                   //rx clk, 
            input      [7:0]   datain,                //data from DDIO[7..0]
            input              rx_dv,
            input              rx_err,
			input              mode,
            
			
			output reg [47:0]  data_app,              // rx app data
			
            
            output reg         fifo_wr_req,            // data is valid 
            output reg         wr_uart_fifo_req,
			output reg [7:0]   uart_fifo_data,
            output reg         uart_fifo_clr,
            output reg         tp 
);

reg [10:0]           total_count;
reg [47:0]           rx_app_data;
reg                  goodudpframe;
reg [`CRC_WIDTH-1:0] crc;
reg [7:0]            count_55;
reg [3:0]            rx_state;
reg [15:0]           app_data_len; 
reg [7:0]            reg_ttl;
reg [8:0]            i; 

localparam 
          FS_IDLE          = 4'd0,
          FS_SIX_55        = 4'd1,
          FS_SPD_D5        = 4'd2,
          FS_GET_APP_DATA  = 4'd3;



initial
begin
    data_app = 48'b0;
    rx_app_data = 48'b0;
    fifo_wr_req = 0;
    
    total_count = 0;
    goodudpframe = 0;
    //headdone = 0;
    count_55 = 8'h0;
    rx_state = 0;
    //pre_sn = 8'b0;
	tp = 0;
end

always@(posedge clk)
begin
    case (rx_state)
    FS_IDLE: begin
       tp <= 0;
       if (datain[7:0] == 8'h55) begin//&& rx_dv)
           rx_state <= FS_SIX_55;
           count_55 <= 0;
       end
    end
    FS_SIX_55: begin
       if (datain[7:0] == 8'h55) begin// && rx_dv) 
           if (count_55 == 5) begin
               rx_state <= FS_SPD_D5;
           end
           else
               count_55 <= count_55 + 1'b1;
       end
       else
           rx_state <= FS_IDLE;
    end
    FS_SPD_D5: begin
       if(datain[7:0] == 8'hD5) begin// && rx_dv) 
           rx_state <= FS_GET_APP_DATA;
           total_count <= 0;
           goodudpframe = 1;
       end
       else begin
           rx_state <= FS_IDLE;
       end
			
    end
    FS_GET_APP_DATA: begin
	    if (mode == NO_RING_MODE) begin  //Normal Mode
            case (total_count)
            0:
                if (datain[7:0] != 8'hff) //  && rx_dv)
                   goodudpframe = 0;   
            1:
                if (datain[7:0] != 8'hff) // && rx_dv)
                   goodudpframe = 0;
            2:
                if (datain[7:0] != 8'hff) // && rx_dv)
                   goodudpframe = 0;   
            3:
                if (datain[7:0] != 8'hff) // && rx_dv)
                   goodudpframe = 0;
            4:
                if (datain[7:0] != 8'hff) // && rx_dv)
                   goodudpframe = 0;   
            5:
                if (datain[7:0] != 8'hff) // && rx_dv) 
                   goodudpframe = 0;
            6:  
                if (datain[7:0] != 8'h00) // && rx_dv)
                   goodudpframe = 0; 
            7:
                if (datain[7:0] != 8'h0a) // && rx_dv)
                   goodudpframe = 0;
            8:
                if (datain[7:0] != 8'h35) // && rx_dv)
                   goodudpframe = 0;   
            9:
                if (datain[7:0] != 8'h01) // && rx_dv)
                   goodudpframe = 0;
            10:
                if (datain[7:0] != 8'hFE) // && rx_dv)
                   goodudpframe = 0;   
            11: 
                if (datain[7:0] != 8'hC0) // && rx_dv)
                   goodudpframe = 0;
				   
            12:
                if (datain[7:0] != 8'h08) // && rx_dv)
                   goodudpframe = 0;
            13: 
                if (datain[7:0] != 8'h00) // && rx_dv)
                   goodudpframe = 0; 
			26,27,28: //,37,38,39:	   
                begin
                    rx_app_data <= {rx_app_data[39:0], datain[7:0]}; 
                end
            29:
                begin
                    if (datain[7:0] != {~crc[24], ~crc[25], ~crc[26], ~crc[27], ~crc[28], ~crc[29], ~crc[30], ~crc[31]}) 
                      goodudpframe <= 0;
                end
            
            30:
                begin
                    if (datain[7:0] != {~crc[16], ~crc[17], ~crc[18], ~crc[19],~crc[20], ~crc[21], ~crc[22], ~crc[23]}) 
                      goodudpframe <= 0;
                end
            31:
                begin
                    if (datain[7:0] != {~crc[8], ~crc[9], ~crc[10], ~crc[11],~crc[12], ~crc[13], ~crc[14], ~crc[15]}) 
                        goodudpframe <= 0;
                end
            32:
                begin
                    if (datain[7:0] != {~crc[0], ~crc[1], ~crc[2], ~crc[3], ~crc[4], ~crc[5], ~crc[6], ~crc[7]}) 
                        goodudpframe <= 0;
                    total_count <= 33;
                end
            33:
                begin  
                    if (goodudpframe) begin
						data_app[47:0] <= rx_app_data[47:0]; //32bit RS232; 32bit RS485; 1bit active232; 1bit active485
                        fifo_wr_req  <= 1;
						tp <= 1;   
                    end
                    else 
                        fifo_wr_req  <= 0;
                end  
            endcase
			
			if (total_count > 33) begin
                rx_state <= FS_IDLE; 
                total_count <= 0;
                fifo_wr_req  <= 0;
            end
            else begin
                total_count <= total_count + 1'b1;
            end 
            
            if (total_count == 0)
                crc = crc_data(datain[7:0], 32'hffff_ffff);
            else if (total_count > 0 && total_count < 29) begin
                crc = crc_data(datain[7:0], crc);
            end
		end
		else begin  //AT RING MODE
		    /**
            14,15: begin  end // 16'h4500;   				   
			16,17: begin  app_data_len[15:0] <= {app_data_len[7:0], datain[7:0]}; end
			18,19,20,21: begin   app_data_len <= app_data_len - 28; end  // Package sn Fragment offset
			22: begin  reg_ttl <= datain[7:0] - 1'h1; end // TTL(1 BYTE)
			23,24,25: begin   end  // Protocol:17(UDP), 00,00
			26,27,28,29: begin   end  //192.168.1.254 source ip address
			30,31,32,33: begin   end  //192.168.1.169 destination ip address
			34,35,36,37: begin   end  //source port(2 Bytes) and destination port(2 bytes)
			38,39,40,41: begin  i <= 0; end  //UDP Data length(2Bytes) and checksum(2bytes)
			***/
			if (total_count == 16) begin
			    app_data_len[15:8] <= datain[7:0];
			end
			
			if (total_count == 17) begin
			    app_data_len[7:0] <= datain[7:0];
			end
			
			if (total_count == 22) begin
			    reg_ttl <= datain[7:0] - 1'h1;
			end
			
			if (total_count == 41) begin
			    app_data_len <= app_data_len - 28;
				i <= 0;
			end
			
			if (total_count >= 42 && total_count <= 42 + app_data_len) begin  //Store RX data into FIFO
			    wr_uart_fifo_req <= 1'b1;    
			    uart_fifo_data[7:0] <= datain[7:0];
			end
			
            if (total_count == 43 + app_data_len) begin
			    wr_uart_fifo_req <= 1'b0 ;
                if (datain[7:0] != {~crc[24], ~crc[25], ~crc[26], ~crc[27], ~crc[28], ~crc[29], ~crc[30], ~crc[31]}) 
                  goodudpframe <= 0;
            end
            
            if (total_count == 44 + app_data_len) begin
                if (datain[7:0] != {~crc[16], ~crc[17], ~crc[18], ~crc[19],~crc[20], ~crc[21], ~crc[22], ~crc[23]}) 
                  goodudpframe <= 0;
            end
			
            if (total_count == 45 + app_data_len) begin
                if (datain[7:0] != {~crc[8], ~crc[9], ~crc[10], ~crc[11],~crc[12], ~crc[13], ~crc[14], ~crc[15]}) 
                    goodudpframe <= 0;
			end
            if (total_count == 46 + app_data_len) begin
                if (datain[7:0] != {~crc[0], ~crc[1], ~crc[2], ~crc[3], ~crc[4], ~crc[5], ~crc[6], ~crc[7]}) 
                    goodudpframe <= 0;
            end
			
			if (total_count > MAX_APP_DATA_LEN) begin
                rx_state <= FS_IDLE;
                uart_fifo_clr <= 1'b1;				
                total_count <= 0;
            end
            else begin
                total_count <= total_count + 1'b1;
            end 
            
            if (total_count == 0)
                crc = crc_data(datain[7:0], 32'hffff_ffff);
            else if (total_count > 0 && total_count <= 42 + app_data_len)
                crc = crc_data(datain[7:0], crc);
		end
    default:
         begin
            rx_state <= FS_IDLE; 
			uart_fifo_clr <= 1'b0;
            total_count = 0;
         end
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
