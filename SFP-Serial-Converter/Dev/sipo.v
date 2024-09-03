module collect_serial_data( output reg[175:0] eth_data,
             output reg wrreq,
			 
             input rst_n,
             input full,			 
			 input tx_232,
			 input tx_485,
             input clk32m          //need to pick 16 bits with 32M clk
             ); 
           

reg[4:0] count;
reg[7:0] sn;
reg[31:0] data;
reg active_232;
reg active_485;


always @(posedge clk32m or negedge rst_n)  
begin
    if (!rst_n) begin
	    eth_data[175:0] <= 176'b0;
		data <= 32'b0;
	    wrreq <= 1'b0;
		count <= 0;
		sn <= 8'h0;
	end
	else begin
        if (count >=5'd0 && count < 5'd31)
        begin
	    	data[15:0]   <= {data[14:0],  tx_232};
            data[31:16]  <= {data[30:16], tx_485};
			wrreq <= 1'b0;
        end 
		else if (count == 5'd31) 
			begin
			    if (!full) begin
			        wrreq <= 1'b1;
				    eth_data[175:0] <= {data[14:0], tx_232, data[30:16], tx_485, sn[7:0], active_232, active_485, 130'h5, 4'b0111}; //42 bits app-data
                    sn <= sn + 1'b1;
				end
				else begin
				    wrreq <= 1'b0;
				end
			end
        else 
        begin
            wrreq <= 1'b0;
        end 
		count <= count + 1'b1;
    end	
end

// sync tx232 to the FPGA clock using a 3-bits shift register
reg [2:0] tx_232_r;
reg [2:0] tx_485_r;

wire sig_232_fallingedge = (tx_232_r[2:1]==2'b10);  // to detect 232 falling edges
wire sig_485_fallingedge = (tx_485_r[2:1]==2'b10);  // to detect 485 falling edges


always @(posedge clk32m or negedge rst_n)
begin
    if (!rst_n) begin 
        tx_232_r <= 3'b0;
		tx_485_r <= 3'b0;
    end	
    else begin	 
        tx_232_r <= {tx_232_r[1:0], tx_232};
		tx_485_r <= {tx_485_r[1:0], tx_485};
	end
end 


localparam 
    start_232         = 3'd0,
    wait_232_3s       = 3'd1,
    check_232_falling = 3'd2,
    check_232_done    = 3'd3;
	
localparam 
    start_485         = 3'd0,
    wait_485_3s       = 3'd1,
    check_485_falling = 3'd2,
    check_485_done    = 3'd3;	

reg [2:0]   check_232_active_state;
reg [2:0]   check_485_active_state;
reg [31:0]  cnt_232, cnt_485;

always @(posedge clk32m or negedge rst_n)
begin
    if (!rst_n) begin 
        check_232_active_state <= start_232;
		cnt_232 <= 32'h0;
		active_232 <= 1'b0;
    end	
    else begin	 
        case (check_232_active_state)
		    start_232: begin
			    cnt_232 <= 32'h0;
			    check_232_active_state <= wait_232_3s;
			end
			
			wait_232_3s: begin
			    cnt_232 <= cnt_232 + 1'b1;
                if (cnt_232 > 32'h600_0000) begin   //3s ==> 5B8_D800
                    check_232_active_state <= check_232_falling; 
                end
				else 
				    check_232_active_state <= wait_232_3s;
			end
			
			check_232_falling: begin
			    if (sig_232_fallingedge) begin
                    check_232_active_state <= check_232_done;
					active_232 <= 1'b1;
				end
				else begin
				    active_232 <= 1'b0;
				end
			end
			
			check_232_done: begin
			    //stop here
			end
		endcase
	end
end 

always @(posedge clk32m or negedge rst_n)
begin
    if (!rst_n) begin 
        check_485_active_state <= start_485;
		cnt_485 <= 32'h0;
		active_485 <= 1'b0;
    end	
    else begin	 
        case (check_485_active_state)
		    start_485: begin
			    cnt_485 <= 32'h0;
			    check_485_active_state <= wait_485_3s;
			end
			
			wait_485_3s: begin
			    cnt_485 <= cnt_485 + 1'b1;
                if (cnt_485 > 32'h600_0000) begin   //3s ==> 5B8_D800
                    check_485_active_state <= check_485_falling; 
                end
				else 
				    check_485_active_state <= wait_485_3s;
			end
			
			check_485_falling: begin
			    if (sig_485_fallingedge) begin
                    check_485_active_state <= check_485_done;
					active_485 <= 1'b1;
				end
				else begin
				    active_485 <= 1'b0;
				end
			end
			
			check_485_done: begin
			    //stop here
			end
		endcase
	end
end 




endmodule                     

