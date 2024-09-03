module w24selector( 
			 output wire en_output2w,
			 output wire en_output4w,
			 output wire en_input2w,
			 output wire en_input4w,
			 
			 output wire output2w,
			 output wire output4w,
			 input rx485 
             ); 

////sel = 1: 4W ;
assign output2w = rx485;
//assign output4w = (sel==1'b1)? rx485 : 1'b0;
assign output4w = 1'b1; //Disable 4 wire TX

assign en_output2w = ~rx485;      //ENABLE output
assign en_input2w  = ~rx485;

assign en_input4w =  ~rx485; 
assign en_output4w = 0;  

endmodule                     

