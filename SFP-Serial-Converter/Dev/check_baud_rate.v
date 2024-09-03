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


`define BAUD_2M           0    
`define BAUD_1M           1
`define BAUD_921K         2
`define BAUD_460K         3 
`define BAUD_256K         4
`define BAUD_230K         5  
`define BAUD_128K         6   
`define BAUD_115K         7
`define BAUD_57K          8
`define BAUD_56K          9  
`define BAUD_38K          10  
`define BAUD_19K          11  
`define BAUD_14K          12  
`define BAUD_9600         13 
`define BAUD_4800         14 
`define BAUD_2400         15 
`define BAUD_1200         16 
`define BAUD_600          17
`define BAUD_300          18


module check_baud_rate(
		output wire[31:0] cnts,
        output wire in_valid,		
		
		input switch2w4w,
		input signal,
		input clk            //100M
); 
			 
			 
localparam FS_CHECK_FALLING_EDGE    = 2'b00,
           FS_CHECK_RISING_EDGE     = 2'b01,
		   FS_RESET                 = 2'b10;
		   
		   	   
assign in_valid = reg_in_valid; 
assign cnts = reg_cnts;  

reg reg_in_valid;

reg [31:0] reg_cnts;
reg [1:0] state;

reg [7:0] total_cnt_times; 

reg[31:0] pulse_cnt;
reg[31:0] pulse_min_cnt;

reg count_begin;

reg [2:0] sig_r;

always @(posedge clk)
begin
  sig_r <= {sig_r[1:0], signal};    //Tx data from differential line(RX485 chips)
end 

wire sig_fallingedge = (sig_r[2:1]==2'b10);  
wire sig_risingedge  = (sig_r[2:1]==2'b01);

initial
begin
   count_begin = 1'b0;
   pulse_cnt = 32'h0;
   pulse_min_cnt = `BAUD_300_PULSE;
   total_cnt_times = 8'h0;
   reg_in_valid = 1'b0;
   state = FS_CHECK_FALLING_EDGE;
end


always @(posedge clk)
begin
    if (switch2w4w == 1'b1) begin  //ONLY FOR 2W, default is 2W
        case (state)
            FS_CHECK_FALLING_EDGE:begin   
                if (sig_fallingedge) begin
	                count_begin <= 1'b1;
	    			pulse_cnt <= 32'h0;
	    			state <= FS_CHECK_RISING_EDGE;
	        	end
	    		reg_in_valid <= 1'b0;
            end
        	
        	FS_CHECK_RISING_EDGE:begin
        	    if (sig_risingedge) begin //There is RX data on diff line
        			count_begin <= 1'b0;
	    		
	    		    if (total_cnt_times < `MIN_COUNT_TIMES) begin
	    		        total_cnt_times <= total_cnt_times + 1'b1;
	    		    	if (pulse_cnt < pulse_min_cnt) begin
	    		    	    pulse_min_cnt <= pulse_cnt;
	    		    	end
	    		    	state <= FS_CHECK_FALLING_EDGE;
	    		    end
	    		    else begin
	    		        reg_in_valid <= 1'b1; 
	    		    	total_cnt_times <= 8'h0;
	    		    	reg_cnts <= pulse_min_cnt;
	    		    	state <= FS_RESET;
	    		    end
	    		end
	    		else begin
	    		    state <= FS_CHECK_RISING_EDGE;
	    		end
        	end

		    FS_RESET: begin
		        reg_in_valid <= 1'b0; 
		    	pulse_min_cnt <= `BAUD_110_PULSE;
		    	state <= FS_CHECK_FALLING_EDGE;	
		    end
			
            default: begin
	    	    state <= FS_CHECK_FALLING_EDGE;	
            end
	    
        endcase 
	    
	    if (count_begin) begin
	        pulse_cnt <= pulse_cnt + 1'b1;
	    end	
	end
	else begin
	    reg_in_valid <= 1'b0;
	    reg_cnts <= `BAUD_110_PULSE;
	end
end

endmodule