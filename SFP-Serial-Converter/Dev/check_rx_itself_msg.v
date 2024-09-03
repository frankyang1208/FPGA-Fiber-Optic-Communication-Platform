`timescale 1ns / 1ps

`define IDLE_PULSE  160_000_000
`define DELAY_10MS  1_000_000
`define DELAY_1MS   100_000   

module check_terminate_msg( 
             input             rst_n,
			 input             clk,
			 
			 input             i_serial,
			 output reg        terminate
             ); 
			 
           
localparam 
    FS_CHECK_EDGE       = 2'b00,
	FS_WAIT             = 2'b01,
	FS_TERMINATE        = 2'b10,
	FS_OTHERS_MSG       = 2'b11;	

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
	    case (state)
		    FS_CHECK_EDGE: begin
                if (sig_risingedge || sig_fallingedge) begin
					state     <= FS_WAIT;
					counter   <= 32'd0;
		        end
				else begin
					state     <= FS_CHECK_EDGE;
				end
				terminate <= 0;
            end

            FS_WAIT: begin
                if (counter < 32'd50) begin
				    counter <= counter + 1'b1;
					state     <= FS_WAIT;
				end
                else begin
				    counter   <= 32'd0;
					state     <= FS_TERMINATE;
				end
				terminate <= 0;
            end	
			
		    FS_TERMINATE: begin
			    if (counter < 32'd20000) begin  //100M CLK, 32'd20000 is 200us
				    counter   <= counter + 1'b1;
					terminate <= 1;
				end
				else begin
				    terminate <= 0;
				end
			
			end
			
			FS_OTHERS_MSG: begin
			
			
			end
			
			default:begin
			
			
			end
		endcase
	
	
	
	
        
	end
end


always @(posedge clk or negedge rst_n)
begin
    if (!rst_n) begin
		idle_clks_cnt <= 32'h0;
    end
	else begin
		if (start_cnt) begin
		    if (idle_clks_cnt < `IDLE_PULSE) begin
		        idle_clks_cnt <= idle_clks_cnt + 1'b1;
			end
			else begin
			    idle_clks_cnt <= `IDLE_PULSE;
			end
		end
		else begin
		    idle_clks_cnt <= 32'h0;
		end
	end
end


always @(posedge clk or negedge rst_n)
begin
    if (!rst_n) begin
		o_idle <= 1;
    end
	else begin
	    if (i_delay_min) begin //default : 10ms
	        if (idle_clks_cnt > `DELAY_10MS) begin
                o_idle <= 1;
            end	
            else begin
                o_idle <= 0;
            end
		end
		else begin   //default: 1ms
		    if (idle_clks_cnt > `DELAY_1MS) begin
                o_idle <= 1;
            end	
            else begin
                o_idle <= 0;
            end
		end
	end
end


endmodule                     

