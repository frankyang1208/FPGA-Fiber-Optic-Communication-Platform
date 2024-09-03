module local_ring_data( 
             output  wire   wrreq,
			 output wire [47:0] eth_data,
             
			 input ring_wreq,
			 input [47:0] ring_data,
			 
			 input local_wreq,			 
			 input [47:0] local_data,
			 
			 input normal_ring_mode,
			 input master_slave_mode
             ); 
			 
	 
 assign wrreq    = (normal_ring_mode == 1'b0 && master_slave_mode == 1'b0)? ring_wreq : local_wreq; 
 assign eth_data = (normal_ring_mode == 1'b0 && master_slave_mode == 1'b0)? ring_data : local_data;

endmodule                     

