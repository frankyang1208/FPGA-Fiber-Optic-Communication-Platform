`timescale 1ns / 1ps

`define MIN_COUNT_TIMES   15

`define BAUD_2M_PULSE           50    
`define BAUD_1M_PULSE           100
`define BAUD_921K_PULSE         108
`define BAUD_460K_PULSE         217 
`define BAUD_256K_PULSE         390
`define BAUD_230K_PULSE         434  
`define BAUD_128K_PULSE         781   
`define BAUD_115K_PULSE         868
`define BAUD_57K_PULSE          1736
`define BAUD_56K_PULSE          1786  
`define BAUD_38K_PULSE          2604  
`define BAUD_19K_PULSE          5208  
`define BAUD_14K_PULSE          6944
`define BAUD_9600_PULSE         10417 
`define BAUD_4800_PULSE         20833 
`define BAUD_2400_PULSE         41667 
`define BAUD_1200_PULSE         83333 
`define BAUD_600_PULSE          166667
`define BAUD_300_PULSE          333333
`define BAUD_110_PULSE          909090
`define BAUD_0_PULSE            10000000

module count_min_pulse(
		output reg[31:0] min_cnts,
        output reg wr_req,		
		
		//input switch2w4w,
		input signal,
		input clk            //100M
); 
			 
			 
localparam FS_CHECK_FALLING_EDGE    = 2'b00,
           FS_CHECK_RISING_EDGE     = 2'b01,
		   FS_GET_MIN_CNTS          = 2'b10,
		   FS_RESET                 = 2'b11;
		   
		   	   
reg [1:0] state;

reg [7:0] total_cnt_times; 

reg[31:0] low_pulse_cnt;
reg[31:0] high_pulse_cnt;
reg[31:0] min_pulse_cnt;

reg low_count_begin;
reg high_count_begin;

reg [2:0] sig_r;

always @(posedge clk)
begin
  sig_r <= {sig_r[1:0], signal};    //Tx data from differential line(RX485 chips)
end 

wire sig_fallingedge = (sig_r[2:1]==2'b10);  
wire sig_risingedge  = (sig_r[2:1]==2'b01);

initial
begin
   low_count_begin = 1'b0;
   high_count_begin = 1'b0;
   low_pulse_cnt = 32'h0;
   high_pulse_cnt = 32'h0;
   wr_req = 1'b0;
   min_pulse_cnt = `BAUD_0_PULSE;
   state = FS_CHECK_FALLING_EDGE;
end


always @(posedge clk)
begin
    //if (switch2w4w == 1'b1) begin  //ONLY FOR 2W, default is 2W
        case (state)
            FS_CHECK_FALLING_EDGE:begin 
                if (sig_fallingedge) begin
	                low_count_begin <= 1'b1;
					high_count_begin <= 1'b0;
	    			low_pulse_cnt <= 32'h0;
	    			state <= FS_CHECK_RISING_EDGE;
	    		
	    		    if (total_cnt_times < `MIN_COUNT_TIMES) begin
	    		        total_cnt_times <= total_cnt_times + 1'b1;
	    		    	if (high_pulse_cnt < min_pulse_cnt) begin
	    		    	    min_pulse_cnt <= high_pulse_cnt;
	    		    	end
	    		    end
	    		    else begin
	    		    	total_cnt_times <= 8'h0;
	    		    	state <= FS_GET_MIN_CNTS;
	    		    end
	    		end
	    		else begin
	    		    state <= FS_CHECK_RISING_EDGE;
	    		end
            end
        	
        	FS_CHECK_RISING_EDGE:begin
			    if (sig_risingedge) begin
	                high_count_begin <= 1'b1;
					low_count_begin  <= 1'b0;
	    			high_pulse_cnt <= 32'h0;
	    			state <= FS_CHECK_FALLING_EDGE;
	    		
	    		    if (total_cnt_times < `MIN_COUNT_TIMES) begin
	    		        total_cnt_times <= total_cnt_times + 1'b1;
	    		    	if (low_pulse_cnt < min_pulse_cnt) begin
	    		    	    min_pulse_cnt <= low_pulse_cnt;
	    		    	end
	    		    	state <= FS_CHECK_FALLING_EDGE;
	    		    end
	    		    else begin
	    		    	total_cnt_times <= 8'h0;
	    		    	state <= FS_GET_MIN_CNTS;
	    		    end
	    		end
	    		else begin
	    		    state <= FS_CHECK_FALLING_EDGE;
	    		end
        	end

		    FS_GET_MIN_CNTS: begin
			    wr_req <= 1'b1;
			    min_cnts <= min_pulse_cnt;
				//min_cnts <= 32'h12345678;
		    	state <= FS_RESET;	
		    end
			
			FS_RESET: begin
			    wr_req <= 1'b0;
			    min_pulse_cnt <= `BAUD_110_PULSE;
			    state <= FS_CHECK_FALLING_EDGE;	
			end
			
            default: begin
	    	    state <= FS_CHECK_FALLING_EDGE;	
            end
        endcase 
	    
	    if (low_count_begin) begin
		    if (low_pulse_cnt < `BAUD_0_PULSE) begin
	            low_pulse_cnt <= low_pulse_cnt + 1'b1;
			end
			else begin
			    low_pulse_cnt <= `BAUD_0_PULSE;
			end
	    end	
		
		if (high_count_begin) begin 
		    if (high_pulse_cnt < `BAUD_0_PULSE) begin
	           high_pulse_cnt <= high_pulse_cnt + 1'b1;
			end
			else begin
			    high_pulse_cnt <= `BAUD_0_PULSE;
			end
	    end	
	//end
end

endmodule