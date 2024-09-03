module led(o_led,
          sig,
          clk
             ); 
           
output reg o_led;

input clk;
input sig;
reg [2:0] sig_r;

reg [31:0] cnt;

//reg led_begin;
reg [1:0] state;

localparam FS_CHECK_FALLING_EDGE    = 2'b00,
           FS_LED_ON_QUART_S        = 2'b01,
		   FS_LED_OFF_QUART_S       = 2'b10;
		  


always @(posedge clk)
begin
  sig_r <= {sig_r[1:0], sig};
end   

//wire sig_risingedge = (sig_r[2:1]==2'b01);  // now we can detect sig rising edges
wire sig_fallingedge = (sig_r[2:1]==2'b10);  // and falling edges

initial
begin
   cnt = 32'h0;
end

always @(posedge clk)
begin
    case (state)
	    FS_CHECK_FALLING_EDGE: begin
	       if (sig_fallingedge) begin
			    if (cnt <= 32'h10) begin
			        cnt <= cnt + 1'b1;
			    end
				else begin
			      state <= FS_LED_ON_QUART_S;
				  cnt <= 32'h0;
				end
	       end
		end
		
		FS_LED_ON_QUART_S:begin
		    o_led <= 1'b1;
		    if (cnt < 32'd0200_000) begin
		    	cnt <= cnt + 1;
		    end
			else begin
			    cnt <= 32'd0;
			    state <= FS_LED_OFF_QUART_S;
			end
		end
		
		FS_LED_OFF_QUART_S:begin
		    o_led <= 1'b0;
		    if (cnt < 32'd0200_000) begin
		    	cnt <= cnt + 1;
		    end
			else begin
			    state <= FS_CHECK_FALLING_EDGE;
				cnt <= 32'h0;
			end
		end
    endcase
end

endmodule