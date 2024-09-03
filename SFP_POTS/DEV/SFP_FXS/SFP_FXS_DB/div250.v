module div250(out,
          clk
             ); 
           
output out;

input clk;


//===============================================	                                                        
  
reg [7:0] cnt;
reg out;



initial
begin
   cnt = 8'd0;
end




always @(posedge clk) 
begin
    cnt <= cnt +  8'd1;  
	//out <= cnt[7];
	if (cnt < 8'd121) begin
	    out <= 0;
	end
	else if (cnt < 8'd243) begin
	    out <= 1;
	end
	else begin
	    cnt <= 8'd0;
	end
end		  

endmodule                     

