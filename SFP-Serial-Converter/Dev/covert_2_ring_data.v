module convert_2_ring_data( 
             output rdreq,
			 output wrreq,
			 output [175:0] eth_data,
			 
			 input [175:0] data,
			 input valid,
			 input clk
             ); 

localparam 
    start = 2'b00,
	read_write  = 2'b01;
	
reg[1:0] sm = start;
			 
always @(posedge clk or negedge rst_n)  
begin
    case (sm) 
        start: begin
		    wrreq <= 1'b0;
	        if (valid) begin
                rdreq <= 1'b1;
				sm <= read_write;
            end			
			else begin
			    rdreq <= 1'b0;
			end
	    end
	    
		read_write: begin
		    rdreq <= 1'b0;
		    eth_data[175:0] <= data[175:0];    
		    wrreq <= 1'b1;
			sm <= start;
		end
    endcase    

end	 
endmodule                     
