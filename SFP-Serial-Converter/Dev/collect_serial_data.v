`define BAUD_0_PULSE     10_000_000
`define IDLE_PULSE       160_000_000
`define YES  1
`define NO   0

module collect_serial_data( 
             input             rst_n,
			 
			 input             i_tx_serial,
			 output reg[23:0]  o_eth_data,
			 output reg        o_wreq,
			 
			 input             clk
             ); 
			 
          
localparam 
    FS_IDLE             = 2'b00,
	FS_CHECK_SIGNAL     = 2'b10,
	FS_WR_FIFO          = 2'b11;	
	
reg [1:0]   run_state;

//Data format  FF/00/55 + OWNER_ID[7:0] + TTL[7:0]
always @(posedge clk or negedge rst_n)  
begin
    if (!rst_n) begin
	    o_wreq          <= 1'b0;
		run_state       <= FS_IDLE;
	end
	else begin
	        case (run_state)
			    FS_IDLE: begin
					run_state <= FS_CHECK_SIGNAL;
					o_wreq <= 1'b0; 
				end
				
		    	FS_CHECK_SIGNAL: begin
		            if (sig_risingedge || sig_fallingedge) begin
		                if (sig_risingedge) begin
		                    o_eth_data[23:0]  <= {8'hFF, 8'hFF, 8'hFF};  
		                end
		                else if (sig_fallingedge) begin
		                    o_eth_data[23:0]  <= {8'h00, 8'hFF, 8'hFF};  
		                end
						
						o_wreq <= 1'b1;
		            	run_state   <= FS_WR_FIFO;
		            end
				end
				
		        FS_WR_FIFO: begin
		            o_wreq    <= 1'b0;
					run_state <= FS_CHECK_SIGNAL;
		        end
		        
		        default: begin
		            run_state <= FS_IDLE;
		        end    
		    endcase	//case (run_state)
    end	
end

reg [2:0] tx_serial_r;

wire sig_fallingedge = (tx_serial_r[2:1]==2'b10);  // to detect sig falling edges
wire sig_risingedge  = (tx_serial_r[2:1]==2'b01);  // to detect sig rising edges

always @(posedge clk or negedge rst_n)
begin
    if (!rst_n) begin 
        tx_serial_r <= 3'b0;
    end	
    else begin	 
        tx_serial_r <= {tx_serial_r[1:0], i_tx_serial};
	end
end 


endmodule                     

