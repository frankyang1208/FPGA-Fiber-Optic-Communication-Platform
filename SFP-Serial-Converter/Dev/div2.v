module div2(
   output reg div,
   input       clk
); 
           
//===============================================	                                                        
//  
reg [3:0] cnt;


always @(posedge clk) 
begin
      cnt <= cnt + 1'b1;
      div <= cnt[0];  
end

endmodule 