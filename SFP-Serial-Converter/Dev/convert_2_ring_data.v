//Designing this module is to avoid mux clock, then in module local_ring_data we don't need to mux clock. We can use the same clock source.
module convert_2_ring_data( 
             
			 output reg wrreq,
			 output reg [47:0] eth_data,
			 output reg rdreq,
			 
			 input [47:0] data,
			 input empty,
			 input clk
             ); 

localparam 
    start = 2'b00,
	read_write  = 2'b01;
	
reg[1:0] sm = start;
			 
always @(posedge clk)  
begin
    case (sm) 
        start: begin
		    wrreq <= 1'b0;
	        if (!empty) begin
                rdreq <= 1'b1;
				sm <= read_write;
            end			
			else begin
			    rdreq <= 1'b0;
			end
	    end
	    
		read_write: begin
		    rdreq <= 1'b0;
		    eth_data[47:0] <= data[47:0];    
		    wrreq <= 1'b1;
			sm <= start;
		end
    endcase    

end	 
endmodule                     
