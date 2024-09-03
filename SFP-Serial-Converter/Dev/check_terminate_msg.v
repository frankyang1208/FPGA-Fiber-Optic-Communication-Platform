`timescale 1ns / 1ps

`define IDLE_PULSE  160_000_000
`define DELAY_10MS  1_000_000
`define DELAY_1MS   100_000   

module check_pass_msg( 
             input             rst_n,
			 input             clk,
			 
			 input             i_serial,
			 output reg        pass
             ); 
			 
           
localparam 
    FS_CHECK_EDGE       = 2'b00,
	FS_WAIT             = 2'b01,
	FS_TERMINATE        = 2'b10;

reg [1:0] state;
// sync tx232 to the FPGA clock using a 3-bits shift register
reg [2:0] serial_r;

wire sig_fallingedge = (serial_r[2:1]==2'b10);  // to detect sig falling edges
wire sig_risingedge  = (serial_r[2:1]==2'b01);  // to detect sig rising edges

always @(posedge clk or negedge rst_n)
begin
    if (!rst_n) begin 
        serial_r <= 3'b0;
    end	
    else begin	 
        serial_r <= {serial_r[1:0], i_serial};
	end
end 


reg [31:0] counter;
//Get clks_per_bit from FIFO
always @(posedge clk or negedge rst_n)
begin
    if (!rst_n) begin
		state    <= FS_CHECK_EDGE;
		counter  <= 32'd0;
    end
	else begin
	    if (sig_risingedge || sig_fallingedge) begin
			state     <= FS_WAIT;
			counter   <= 32'd0;
			pass      <= 1;
		end
		else begin
	        case (state)
                FS_WAIT: begin //这段时间内，该机器正在发送中
                    if (counter < 32'd50) begin 
		    		    counter <= counter + 1'b1;
		    			state     <= FS_WAIT;
		    		end
                    else begin
		    		    counter   <= 32'd0;
		    			state     <= FS_TERMINATE;
		    		end
		    		pass <= 1;
                end	
		    	
		        FS_TERMINATE: begin
		    	    if (counter < 32'd20000) begin  //100M CLK, 32'd20000 is 200us， In 200us, the msg it sent out should be back
		    		    counter   <= counter + 1'b1;
		    			pass <= 0; //It is its message, so can not pass it to the next node.
		    		end
		    		else begin
		    		    pass <= 1; //允许ring FIFO 接收其他节点发送的信息
		    		end
		    	end
		    	
		    	default:begin
		    	    pass <= 1;
		    	end
		    endcase
	    end
	end
end

endmodule                     

