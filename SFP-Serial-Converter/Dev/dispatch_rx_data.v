`timescale 1ns / 1ps

`define YES  1
`define NO   0

module dispatch_rx_data( 
            input             rst_n,
			input             clk,
			
			input     [23:0]  i_rx_ring_data,
			input             i_ring_empty,
			input     [23:0]  i_rx_data,
			input             i_empty,
			
			input             conn,
            input             ring,			
			
			output reg[23:0]  o_ring_data,
			output reg        o_ring_fifo_wrreq,
			
			
			output reg        o_rd_rx_req,
			output reg        o_rd_rx_ring_req,
			output            serial,
			output reg        tp
            ); 
			
assign serial = (ring) ? ring_serial_data : serial_data;	
          
localparam 
    FS_RING_IDLE                  = 2'b00, 
	FS_RING_REQ_SERIAL            = 2'b01,
	FS_RING_READ_SERIAL_DATA      = 2'b10,
	FS_RING_PROCESS_SERIAL_DATA   = 2'b11;
	
localparam 
    FS_IDLE                  = 2'b00, 
	FS_REQ_SERIAL            = 2'b01,
	FS_READ_SERIAL_DATA      = 2'b10,
	FS_PROCESS_SERIAL_DATA   = 2'b11;	
	

reg         ring_serial_data;
reg         serial_data;	
reg [1:0]   run_state;
reg [1:0]   ring_run_state;


always @(posedge clk or negedge rst_n)  
begin
    if (!rst_n) begin
	    o_rd_rx_ring_req    <= 1'b0;
		o_rd_rx_req         <= 1'b0;
		
		o_ring_fifo_wrreq   <= 1'b0;
		
		ring_run_state      <= FS_RING_IDLE;
		run_state           <= FS_IDLE;
		
		tp                  <= 1'b0;
	end
	else begin
	    if (ring) begin
	        if (conn) begin
	            case (ring_run_state)
		            FS_RING_IDLE: begin
		    			ring_run_state <= FS_RING_REQ_SERIAL;
		        	end
		        	
		            FS_RING_REQ_SERIAL: begin
		        	    if (!i_ring_empty) begin
		            	    o_rd_rx_ring_req <= 1'b1;    
		            	    ring_run_state   <= FS_RING_READ_SERIAL_DATA; 
		    				tp <= 1;
		            	end
		            	else begin
		            	    o_rd_rx_ring_req <= 1'b0;    
		            	    ring_run_state   <= FS_RING_REQ_SERIAL;
		            	end
		    			o_ring_fifo_wrreq    <= 1'b0;
		        	end
		        	
		        	
		        	FS_RING_READ_SERIAL_DATA: begin
		        	    o_rd_rx_ring_req     <= 1'b0;
						o_ring_fifo_wrreq    <= 1'b1;
		        		o_ring_data[23:0]    <= i_rx_ring_data[23:0]; 
                        if (i_rx_ring_data[23:16] == 8'h00) begin
		    			    ring_serial_data <= 0;
		    			end
		    			else begin
		    			    ring_serial_data <= 1;
		    			end	
		        		ring_run_state <= FS_RING_REQ_SERIAL;
		        	end
		        	
		        	
		        	default: begin
		        	    ring_run_state <= FS_RING_IDLE;
		        	end
		        endcase
		    end
		    else begin
		        ring_run_state      <= FS_RING_IDLE;
		    	o_ring_fifo_wrreq   <= 1'b0;
		    end
		end
		else begin  //1-TO-1 mode
		    o_ring_fifo_wrreq   <= 1'b0;
		    case (run_state)
		        FS_IDLE: begin
		    		run_state <= FS_REQ_SERIAL;
		    	end
		    	
		        FS_REQ_SERIAL: begin
		    	    if (!i_empty) begin
		        	    o_rd_rx_req <= 1'b1;    
		        	    run_state   <= FS_READ_SERIAL_DATA; 
		        	end
		        	else begin
		        	    o_rd_rx_req <= 1'b0;    
		        	    run_state   <= FS_REQ_SERIAL;
		        	end
		    	end
		    	
		    	FS_READ_SERIAL_DATA: begin
		    	    o_rd_rx_req          <= 1'b0;
					if (i_rx_data[23:16] == 8'h00) begin
					    serial_data <= 0;
					end
					else begin
					    serial_data <= 1;
					end
		    		run_state <= FS_REQ_SERIAL;
		    	end
		    	
		    	
		    	default: begin
		    	    run_state <= FS_IDLE;
		    	end
		    endcase
		end
	end		
end
endmodule 