module ctrled(clk10,
          clk8k
             ); 
           
output clk10;

input clk8k;


//===============================================	                                                        
// ¼Ä´æÆ÷    
reg [31:0] pck_cyc;
reg clk10;



initial
begin
   pck_cyc = 32'd0;
end

always @(posedge clk8k) 
begin
   if (pck_cyc < 32'hf4240)
       clk10 <= 1'b1;
   else //if (pck_cyc > 32'hf4240)
       clk10 <= 1'b0; 
   pck_cyc <= pck_cyc +  1'b1; 
   if (pck_cyc >32'hffff_ff00)
      pck_cyc <= 0;
end
endmodule