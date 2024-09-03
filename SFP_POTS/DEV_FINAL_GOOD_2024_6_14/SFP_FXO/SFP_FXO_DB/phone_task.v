`define fxs    0
`define fxo    1

module phone_task(
                  output reg rc,
				  output reg led,
				  
				  input      rst_n,
                  input[1:0] sender_hook,
                  input      sender,
                  input[1:0] shk,
				  input      conn,
                  input      clk
             ); 

localparam FXSONHOOK = 2'b11, FXSOFFHOOK = 2'b00;

localparam FXORINGING = 2'b00; 

localparam idle= 2'b00, tone = 2'b01, silence = 2'b10;

localparam 
    FS_RESET      =  3'b001, 
	FS_DELAY      =  3'b010, 
	FS_GET_RC     =  3'b011,
	FS_CHECK_RC   =  3'b100,
	FS_SET_RC     =  3'b101;
	
reg [2:0]  fs_state;
reg [15:0] cnt;
reg [15:0] buff_rc;
reg        rc_val;

reg flash;

initial
begin
   rc        = 1'b0;
   led       = 1'b0;
   flash     = 1'b0;
   fs_state  = FS_RESET;
   cnt       = 0;
end

always @(posedge clk or negedge rst_n) 
begin
    if (!rst_n) begin
        rc <= 1'b0;
		fs_state  <= FS_RESET;
    end
    else begin
	    case (fs_state)
		    FS_RESET: begin
			    fs_state  <= FS_DELAY;
				cnt       <= 16'h0;
				rc        <= 1'b0;
			end
			
			FS_DELAY: begin
			    if (cnt < 16'h8100) begin
				    cnt <= cnt + 1'b1;
				end
				else begin
				    fs_state  <= FS_GET_RC;
				end
			end
			
			FS_GET_RC: begin
			    if (sender == `fxs && conn) begin
                    if (sender_hook == FXSONHOOK)
                        rc_val <= 1'b0;  //模拟挂机
                    else if (sender_hook == FXSOFFHOOK)
                        rc_val <= 1'b1;  //模拟摘机
	    	        else 
	    	            rc_val <= 1'b0;
                end	
                else begin
                    rc_val <= 1'b0;
                end	
                fs_state  <= FS_CHECK_RC;
			end
			
			FS_CHECK_RC: begin
			    if (cnt < 16'd16) begin
				    buff_rc[15:0] <= {buff_rc[14:0], rc_val}; 
					cnt <= cnt + 1'b1;
					fs_state  <= FS_GET_RC;
                end	
                else begin
                    fs_state  <= FS_SET_RC;
					cnt       <= 16'h0;
                end				
			end
			
			FS_SET_RC: begin
			    if (rc_val == 1'b1 && buff_rc[15:0] == 16'hffff) begin
				    rc <= 1'b1;
				end
				else if (rc_val == 1'b0 && buff_rc[15:0] == 16'h0) begin
				    rc <= 1'b0;
				end
				fs_state  <= FS_GET_RC;
			end
		
		    default: begin
			    rc <= 1'b0;
				fs_state  <= FS_RESET;
			end
		endcase
	end
end

always @(posedge clk or negedge rst_n)
begin
    if (!rst_n) begin
	    flash <= 0;
	end
	else begin
        if (rc == 0 && shk == FXORINGING && conn) begin
            flash <= 1;  
        end
        else begin
            flash <= 0;
	    end
	end
end

reg [8:0] cnt_led;
reg switch;

always @(posedge clk or negedge rst_n) 
begin
    if (!rst_n) begin
	    switch <= 0;
	end
	else begin
        if (cnt_led==0)
            switch <= 1'b1;
        else if (cnt_led == 230)
            switch <= 1'b0; 
	    cnt_led <= cnt_led +  9'd1; 
	end
end



always @(posedge clk or negedge rst_n)	
begin
    if (!rst_n) begin
	    led <= 0;
	end 
    else if (conn) begin
	    if (flash) begin
            led <= switch;
        end
        else if (rc == 1) begin //FXS 摘机
		    led <= 1'b1;
		end
		else begin
		    led <= 1'b0;
		end
	end
	else begin
	    led <= 0;
	end
end		


endmodule                