module ram_dev_wr_test(
		output wire[7:0] wr_addr,
		output wire wr,
		output wire[7:0] wr_data,
		output wire req,
		output wire data_fifo,
		
		input rst_n,
		input wr_val,
		input wrclk		
); 


assign wr = reg_wr;
assign wr_addr = reg_wr_addr;
assign wr_data = reg_wr_data;
assign req = reg_req;
assign data_fifo = reg_data_fifo;


reg reg_wr;
reg[7:0] reg_wr_addr;
reg[7:0] reg_wr_data;
reg reg_req;
reg reg_data_fifo;


reg[1:0] wr_state;
reg[7:0] len;

localparam 
    FS_WRITE_IDLE              =    2'b00,
    FS_WRITE_SET_FIRST_DATA    =    2'b01,
	FS_WRITE                   =    2'b10,
	FS_WRITE_DONE              =    2'b11;

	
initial
begin
    wr_state = FS_WRITE_IDLE;
	cnt = 8'd0;
	reg_req = 1'b0;
	reg_wr = 1'b0;
end

reg [7:0] cnt;
always @(posedge wrclk or negedge rst_n)
begin
    if (!rst_n) begin
        cnt <= 1'b0;
		reg_wr <= 1'b0;
		wr_state <= FS_WRITE_IDLE; 
		len <= 10;
    end
	else begin
		case (wr_state) 
		    FS_WRITE_IDLE: begin
                if (wr_val) begin
					wr_state <= FS_WRITE_SET_FIRST_DATA;
					reg_wr_addr <= 8'h0;
					
				    reg_wr_data <= len;
					if (len < 8'd231)
					  len <= len + 10;
					else 
					  len <= 10;
					cnt <= 8'h0;
					reg_wr <= 1'b1;
		        end 
				
			end
			
			FS_WRITE_SET_FIRST_DATA: begin
			    reg_wr <= 1'b1;
			    reg_wr_addr <= 1;
				reg_wr_data <= 0;
			    wr_state <= FS_WRITE;
			end

			FS_WRITE: begin
			    if (cnt <= len) begin
				    reg_wr <= 1'b1;
			        reg_wr_addr <= reg_wr_addr + 1;
				    reg_wr_data <= reg_wr_data + 1'b1;
				    cnt <= cnt + 1'b1;
				end
				else begin
				    wr_state <= FS_WRITE_DONE;
					reg_req <= 1'b1;
					reg_wr <= 1'b0;
				end
			end
			
			FS_WRITE_DONE: begin
			    reg_req <= 1'b0;
				reg_data_fifo <= 1'b1;
				wr_state <= FS_WRITE_IDLE;
			end
			default:begin
			    wr_state <= FS_WRITE_IDLE;
			end
		endcase	
	end
end

endmodule