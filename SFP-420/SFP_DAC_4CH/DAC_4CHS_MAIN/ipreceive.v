`timescale 1ns / 1ps

`define CRC_WIDTH         32
`define INPUT_DATA_WIDTH  8

`define YES               1
`define NO                0

/****************************************/
//      gmii  data receive           //
/****************************************/
module ipreceive(
            input              i_rst_n,
            input              clk,                   //rx clk, 
            input      [7:0]   datain,                //data from DDIO[7..0]
            input              rx_dv,
            input              rx_err,
			
			output reg [71:0]  data_app,              // rx app data
			output reg [175:0] eth_data,              // eth data for ring
            output reg         fifo_wr_req,     // data is valid 
            //output reg [3:0]   sender,
            output reg         tp 
);

reg [`CRC_WIDTH-1:0] crc;
//reg [7:0]   total_count;
reg [175:0]  rx_app_data;
reg [3:0]    rx_state;

reg [7:0]    state_counter;
reg [95:0]   mymac;
//reg [47:0] tx_mac;
//reg [47:0] rx_mac;

reg [15:0] ip_protocol;
reg [95:0] ip_layer;

localparam 
          FS_IDLE             = 4'b0000,
          FS_SIX_55           = 4'b0001,
          FS_SPD_D5           = 4'b0010,
		  FS_GET_MAC          = 4'b0011,
		  FS_IP_Protocol      = 4'b0100,
		  FS_IP_LAYER         = 4'b0101,
          FS_GET_APP_DATA     = 4'b0110,
		  FS_FINISH           = 4'b1001;
		  

initial
begin
    //total_count = 0;
    rx_state = FS_IDLE;
	tp = 0;
	fifo_wr_req  = 0;
end

always@(posedge clk or negedge i_rst_n)
begin
    if (!i_rst_n) begin
		rx_state    <= FS_IDLE;
		fifo_wr_req <= 0;
		data_app    <= 40'h0;
    end
    else 
    begin 
        case (rx_state)
            FS_IDLE: begin
				fifo_wr_req <= 1'b0;
				if(rx_dv ==1'b1) begin                           //接收数据有效为高，开始接收数据
					if(datain[7:0]==8'h55) begin                  //接收到第一个55//
					    rx_state <= FS_SIX_55;
					    state_counter <= 0;
					end
					else
					    rx_state <= FS_IDLE;
				end
            end
            FS_SIX_55: begin
                if (datain[7:0] == 8'h55 && rx_dv) begin 
                    if (state_counter == 5)
                        rx_state <= FS_SPD_D5;
                    else
                      state_counter <= state_counter + 1'b1;
                end
            end
            FS_SPD_D5: begin
                if((datain[7:0] == 8'hD5) && (rx_dv==1'b1) ) begin
                    rx_state <= FS_GET_MAC;
                    state_counter <= 0;
                end
            end
			
			FS_GET_MAC: begin
			    if(rx_dv==1'b1)	begin
					if(state_counter < 8'd11)	begin
						mymac <= {mymac[87:0],datain};
						state_counter <= state_counter + 1'b1;
					end
				    else begin
					    state_counter <= 8'd0;
						rx_state <= FS_IP_Protocol;
				    end
				end
			end
			FS_IP_Protocol: begin
			    if(rx_dv==1'b1) begin
					if(state_counter < 8'd1) begin
						 ip_protocol <= {ip_protocol[7:0],datain[7:0]};
						 state_counter <= state_counter + 1'b1;
					end
					else begin
						 ip_protocol <= {ip_protocol[7:0],datain[7:0]};
                         state_counter <= 5'd0;
						 rx_state <= FS_IP_LAYER;
					end
				end
			end
			FS_IP_LAYER: begin
			    if(rx_dv==1'b1) begin
					if(state_counter < 8'd11)begin
						ip_layer[95:0] <= {ip_layer[87:0],datain[7:0]};
						state_counter  <= state_counter + 1'b1;
					end
					else begin
						ip_layer[95:0] <= {ip_layer[87:0],datain[7:0]};
						state_counter <= 8'd0;
						rx_state <= FS_GET_APP_DATA;
					end
				end
			end
            FS_GET_APP_DATA: begin
			    if (rx_dv == 1'b1) begin
				    if(state_counter < 8'd21)begin
					    rx_app_data   <= {rx_app_data[167:0], datain[7:0]};
						state_counter <= state_counter + 1'b1;
					end
					else begin
					    rx_app_data    <= {rx_app_data[167:0], datain[7:0]};
					    state_counter  <= 8'd0;
					    rx_state       <= FS_FINISH;
					end
				end
			end
					
			FS_FINISH: begin
                data_app[71:0] <= rx_app_data[175:104];
				eth_data       <= rx_app_data;
                fifo_wr_req    <= 1;
				rx_state       <= FS_IDLE;
            end	

            default: begin
                rx_state <= FS_IDLE;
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
