module reset( output reg rst,
             input clk
             ); 
           
parameter FS_RESET_START    = 2'b00,
          FS_KEEP_LOW_RST   = 2'b01,
          FS_RST_END        = 2'b10,
		  FS_RST_CHECK      = 2'b11;


reg [1:0] state;
reg [31:0] count;

initial
begin
   rst <= 1'b0;
end
 
always @(posedge clk) 
begin
    case(state)
        FS_RESET_START: 
           begin
              state <= FS_KEEP_LOW_RST;
              rst   <= 1'b0;
              count <= 32'b0;
           end
 
        FS_KEEP_LOW_RST:  //at least 20ms to keep low pulse when power up
            begin
               if (count == 32'h98_9680) //reset for 5s, let serial line stable
               begin
                   state <= FS_RST_END;
                   rst   <= 1'b1;
                   count <= 32'b0;
               end
               else 
               begin
                   count <= count + 1'b1;
                   state <= FS_KEEP_LOW_RST;
               end
           end
        FS_RST_END:
            begin
               rst   <= 1'b1;
               //state <= FS_RST_CHECK;
            end
			
		//FS_RST_CHECK: begin
		//    if (rst_demand) begin
		//	    state <= FS_RESET_START;
		//	end
		//	else begin
		//	    state <= FS_RST_CHECK;
		//	end
		//end
		
       default:
           begin
              rst <= 1'b1;  
           end
    endcase 
end


endmodule                     

