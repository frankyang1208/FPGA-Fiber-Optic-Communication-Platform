module div_flash(
   output reg div,
   input       clk
); 
           
//===============================================	                                                        
//  
reg [17:0] cnt;


always @(posedge clk) 
begin
      cnt <= cnt + 1'b1;
      div <= cnt[17];  
end

endmodule 