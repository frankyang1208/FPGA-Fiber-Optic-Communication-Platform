module demo420( 
             output wire clk_o,
             input rst_n, 
             input clk2m
             ); 
           

reg[15:0] count;

assign clk_o = (start) ? clk2m : 1'b0;

reg start;
always @(posedge clk2m or negedge rst_n)  
begin
    if (!rst_n) begin
		count <= 0;
		start <= 0;
	end
	else begin
        if (count < 16'd1000)
        begin
             start <= 0;
        end 
        else 
        begin
            start <= 1'b1;
        end 
		count <= count +  16'd1; 
    end	
end


endmodule                     

