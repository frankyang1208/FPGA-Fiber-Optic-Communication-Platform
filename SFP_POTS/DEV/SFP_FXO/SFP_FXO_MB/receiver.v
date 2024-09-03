`timescale 1ns / 1ps

module receiver(
		output reg  ready,
        output reg[175:0] eth,
		output reg tp,
		input rst_n,
        input rx,
	    input clk
		);
           
             
reg[7:0] cnt;
reg[31:0] q;
reg[7:0]  sn_pots;

reg [15:0] crc;
integer    i,k;
reg        feedback;
reg [15:0] crc_tmp;
reg[7:0]   data_in;
reg[39:0]  data_rx;

reg [2:0]  rx_state;

localparam
          FS_CHECK_HEAD  = 3'b000,
          FS_RX_FRAME    = 3'b001,
          FS_RX_CRC      = 3'b010,
          FS_CAL_CRC     = 3'b011,
		  FS_WR_FIFO     = 3'b100,
          FS_DONE        = 3'b101;
         

initial
begin
   cnt   = 0;
   ready = 0;
   tp    = 0;
   rx_state = FS_CHECK_HEAD;
end



always @(posedge clk)  //recv 4 byte
begin
      q[31:0] = {q[30:0],rx};
end

always @(posedge clk or negedge rst_n) 
begin
    if (!rst_n) begin
	    rx_state <= FS_CHECK_HEAD;
	    ready    <= 0;
		tp       <= 0;
		cnt      <= 0;
    end
    else begin
        case (rx_state)
            FS_CHECK_HEAD: begin
			    if (q == 32'h7cd215d8) begin
				    rx_state <= FS_RX_FRAME;
					cnt      <= 0;
					tp <= 1;
				end
				ready <= 1'b0;
			end

            FS_RX_FRAME: begin
			    if (cnt < 8'd39) begin
			       data_rx[39:0] <= {data_rx[38:0],rx};
				   cnt <= cnt + 1'b1;
				end
				else begin
				   data_rx[39:0] <= {data_rx[38:0],rx};
				   cnt <= 0;
				   rx_state <= FS_RX_CRC;
				end
			end
			
			FS_RX_CRC: begin
			    tp <= 0;
			    if (cnt < 8'd15) begin
			        crc[15:0] <= {crc[14:0], rx};
					cnt <= cnt + 1'b1;
                end
                else begin
				   crc[15:0] <= {crc[14:0], rx};
				   cnt <= 0;
				   rx_state <= FS_CAL_CRC;
				   crc_tmp = 16'b0;
				end				
			end
			
			FS_CAL_CRC: begin
			    for(k=0; k<5; k=k+1) begin
                    if (k==0)
                       data_in = data_rx[7:0];
                    else if (k==1)
                       data_in = data_rx[15:8]; 
                    else if (k==2)
                       data_in = data_rx[23:16];
	    			else if (k==3)
                       data_in = data_rx[31:24];
	    			else if (k==4)
                       data_in = data_rx[39:32];
	    			 						   
                    for(i=7; i>=0; i=i-1) begin
                        feedback     = crc_tmp[15] ^ data_in[i];
                        crc_tmp[15]  = crc_tmp[14];
                        crc_tmp[14]  = crc_tmp[13];
                        crc_tmp[13]  = crc_tmp[12];
                        crc_tmp[12]  = crc_tmp[11] ^ feedback;
                        crc_tmp[11]  = crc_tmp[10];
                        crc_tmp[10]  = crc_tmp[9];
                        crc_tmp[9]   = crc_tmp[8];
                        crc_tmp[8]   = crc_tmp[7];
                        crc_tmp[7]   = crc_tmp[6];
                        crc_tmp[6]   = crc_tmp[5];
                        crc_tmp[5]   = crc_tmp[4] ^ feedback;
                        crc_tmp[4]   = crc_tmp[3];
                        crc_tmp[3]   = crc_tmp[2];
                        crc_tmp[2]   = crc_tmp[1];
                        crc_tmp[1]   = crc_tmp[0];
                        crc_tmp[0]   = feedback;
                    end
                end
				
				rx_state <= FS_WR_FIFO; 
			end

            FS_WR_FIFO: begin
			    if (crc_tmp == crc) begin
                     ready <= 1'b1; 
	    			 eth[175:0] <= {data_rx[39:0], sn_pots[7:0], 124'b0, 4'h6};
					 //eth[175:0] <= {data_rx[39:32], 32'h5555_5555, sn_pots[7:0], 124'b0, 4'h6};
					 sn_pots <= sn_pots + 1'b1;
	    		end	 
                else begin
                     ready <= 1'b0;
                     eth[175:0] <= eth[175:0];					 
	    		end
                rx_state <= FS_CHECK_HEAD;				
			end

            default: begin
			    rx_state <= FS_CHECK_HEAD;
			end
        endcase
	end
end    

endmodule                     

