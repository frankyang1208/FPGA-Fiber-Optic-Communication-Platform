module slave_mode_op( 
			 output wire txdata,
			 
			 input tx232,
			 input input2w,
			 input input4w,
			 input slave 
             ); 

////sel = 1: 4W ;
//assign txdata = (slave == 1'b1) ? 1'b1: tx232 & input2w & input4w;
assign txdata = tx232 & input2w & input4w;
//assign output4w = (sel==1'b1)? rx485 : 1'b0;

endmodule                     

