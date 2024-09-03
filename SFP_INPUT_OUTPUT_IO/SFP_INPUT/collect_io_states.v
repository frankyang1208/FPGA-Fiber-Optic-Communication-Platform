//
module collect_io_states( 
             output reg        wrreq,
			 output reg[175:0]  eth_data,
             
             input rst_n,
             input full,			 
			 input [7:0] io,
             input clk          
             ); 
           
  
always @(posedge clk or negedge rst_n)  
begin
    if (!rst_n) begin
	    eth_data[175:0] <= 48'b0;
	    wrreq <= 1'b0;
	end
	else begin
		if (!full) begin
		    wrreq <= 1'b1;
		    eth_data[175:0] <= {164'h0, ~io[7],~io[6],~io[5],~io[4],~io[3],~io[2],~io[1],~io[0], 4'b0}; 
		end
		else begin
		    wrreq <= 1'b0;
		end
    end	
end


endmodule                     

