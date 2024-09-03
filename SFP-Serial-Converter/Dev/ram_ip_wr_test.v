module ram_ip_wr_test(
        output wire wren,
		output wire[10:0] wr_addr,
		output wire[7:0] wr_data,
		output wire notempty,
		
		output wire rden,
		output wire[10:0] rd_addr,
		
		input rst_n,
		input wr_val,
		input wrclk,
		
		input rd_val,
		input rdclk,
); 


assign wren = reg_wren;
assign wr_addr = reg_wr_addr;
assign wr_data = reg_wr_data;
assign notempty = reg_notempty;

assign rden = reg_rden;
assign rd_addr = reg_rd_addr;

reg reg_wren, reg_rden;
reg[10:0] reg_wr_addr;
reg[7:0] reg_wr_data;

reg[10:0] reg_rd_addr;

reg[1:0] state_wr;
reg[1:0] state_rd;

localparam 
    FS_WRITE_IDLE  =    2'b00;
    FS_WRITE_EN    =    2'b01,
	FS_WRITE       =    2'b10,
	FS_WRITE_DONE  =    2'b11;
	
localparam
    FS_READ_IDLE   =    2'b00,	
    FS_READ_EN     =    2'b01,
	FS_READ        =    2'b10,
	FS_READ_DONE   =    2'b11,
	
initial
begin
    state_wr = FS_WRITE_IDLE;
    state_rd = FS_READ_IDLE;	
	cnt = 8'd0;
	reg_notempty = 1'b0;
end

reg [7:0] cnt;
always @(posedge wrclk or negedge rst_n)
begin
    if (!rst_n) begin
        cnt <= 1'b0;
		reg_wren <= 1'b0;
		reg_notempty <= 1'b0'
    end
	else begin
		case (wr_state) 
		    FS_WRITE_IDLE: begin
                if (wr_val) begin
					wr_state <= FS_WRITE_EN;
		        end 
			end
			
			FS_WRITE_EN: begin
			    reg_wren <= 1'b1;
				reg_wr_addr <= 10'h0;
				wr_state <= FS_WRITE;
				reg_wr_data <= 8'h0;
			end
			
			FS_WRITE: begin
			    reg_wr_addr <= reg_wr_addr + 1'b1;    
			    reg_wr_data <= reg_wr_data + 1'b1;
				if (cnt <= 100) begin
				    cnt <= cnt + 1'b1;
				end
				else begin
				    wr_state <= FS_WRITE_DONE;
				end
			end
			
			FS_WRITE_DONE: begin
			    reg_notempty <= 1'b1;
				wr_state <= FS_WRITE_IDLE;
			end
		endcase	
	end
end