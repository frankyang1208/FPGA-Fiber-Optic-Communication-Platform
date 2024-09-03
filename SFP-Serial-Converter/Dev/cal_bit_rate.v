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


//`define BAUD_2M           0    
//`define BAUD_1M           1
//`define BAUD_921K         2
//`define BAUD_460K         3 
//`define BAUD_256K         4
`define BAUD_230K         9  
//`define BAUD_128K         6   
`define BAUD_115K         8
//`define BAUD_57K          8
`define BAUD_56K          7  
`define BAUD_38K          6  
`define BAUD_19K          5  
//`define BAUD_14K          12  
`define BAUD_9600         4 
`define BAUD_4800         3 
`define BAUD_2400         2 
`define BAUD_1200         1 
`define BAUD_600          0
//`define BAUD_300          18
//`define BAUD_INVALID      20


module cal_bit_rate(
        //output wire cs,
		//output wire wr,
        //output wire[10:0] addr,
		output reg wreq,
		output reg [4:0] bit_rate,  
		
		output reg rd_req,
		input [31:0] cnts,
		input valid,
		
		input clk,            //100M
		input full
); 
			 
			 
localparam FS_CHECK_FIFO_VALID    = 2'b00,
           FS_READ_PULSE_CNTS     = 2'b01,
		   FS_CAL_RATE            = 2'b10;
		   
reg [1:0] state;

reg[31:0] pulse_min_cnt;

initial
begin
   //reg_wr = 1'b0;
   //reg_cs = 1'b1;
   //reg_addr = 11'h0;
   wreq = 1'b0;
   rd_req = 1'b0;
   state = FS_CHECK_FIFO_VALID;
   bit_rate = 5'h0;
   pulse_min_cnt = 32'h0;
end

always @(posedge clk)
begin
        case (state)
            FS_CHECK_FIFO_VALID:begin   
                if (!valid) begin
	                rd_req <= 1'b1;
	    			state <= FS_READ_PULSE_CNTS;
	        	end
				else 
	    		    rd_req <= 1'b0;
			    wreq <= 1'b0;
            end
        	
        	FS_READ_PULSE_CNTS:begin
			    pulse_min_cnt[31:0] <= cnts[31:0];
				rd_req <= 1'b0;
			    state <= FS_CAL_RATE;
        	end
	    	
			FS_CAL_RATE: begin
			    /***
			    if (!full) begin
		            if (pulse_min_cnt <= `BAUD_300_PULSE + 3000 && pulse_min_cnt >= `BAUD_300_PULSE - 3000) begin
		                bit_rate <= `BAUD_300;
				    	wreq <= 1'b1;
		            end
		            else if (pulse_min_cnt <= `BAUD_600_PULSE + 3000 && pulse_min_cnt >= `BAUD_600_PULSE - 3000) begin
		                bit_rate <= `BAUD_600;
				    	wreq <= 1'b1;
		            end
		            else if (pulse_min_cnt <= `BAUD_1200_PULSE + 2000 && pulse_min_cnt >= `BAUD_1200_PULSE - 2000) begin
		                bit_rate <= `BAUD_1200;
				    	wreq <= 1'b1;
		            end
		            else if (pulse_min_cnt <= `BAUD_2400_PULSE + 2000 && pulse_min_cnt >= `BAUD_2400_PULSE - 2000) begin
		                bit_rate <= `BAUD_2400;
				    	wreq <= 1'b1;
		            end
		            else if (pulse_min_cnt <= `BAUD_4800_PULSE + 2000 && pulse_min_cnt >= `BAUD_4800_PULSE - 2000) begin
		                bit_rate <= `BAUD_4800;
				    	wreq <= 1'b1;
		            end
		            else if (pulse_min_cnt <= `BAUD_9600_PULSE + 1500 && pulse_min_cnt >= `BAUD_9600_PULSE - 1500) begin
		                bit_rate <= `BAUD_9600;
				    	wreq <= 1'b1;
		            end
		            else if (pulse_min_cnt <= `BAUD_14K_PULSE + 500 && pulse_min_cnt >= `BAUD_14K_PULSE - 500) begin
		                bit_rate <= `BAUD_14K;
				    	wreq <= 1'b1;
		            end
		            else if (pulse_min_cnt <= `BAUD_19K_PULSE + 500 && pulse_min_cnt >= `BAUD_19K_PULSE - 500) begin
		                bit_rate <= `BAUD_19K;
				    	wreq <= 1'b1;
		            end
		            else if (pulse_min_cnt <= `BAUD_38K_PULSE + 300 && pulse_min_cnt >= `BAUD_38K_PULSE - 300) begin
		                bit_rate <= `BAUD_38K;
				    	wreq <= 1'b1;
		            end
		            else if (pulse_min_cnt <= `BAUD_56K_PULSE + 300 && pulse_min_cnt >= `BAUD_56K_PULSE - 20) begin
		                bit_rate <= `BAUD_56K;
				    	wreq <= 1'b1;
		            end
		            else if (pulse_min_cnt <= `BAUD_57K_PULSE + 10 && pulse_min_cnt >= `BAUD_57K_PULSE - 200) begin
		                bit_rate <= `BAUD_57K;
				    	wreq <= 1'b1;
		            end
		            else if (pulse_min_cnt <= `BAUD_115K_PULSE + 100 && pulse_min_cnt >= `BAUD_115K_PULSE - 20) begin
		                bit_rate <= `BAUD_115K;
				    	wreq <= 1'b1;
		            end
		            else if (pulse_min_cnt <= `BAUD_128K_PULSE + 10 && pulse_min_cnt >= `BAUD_128K_PULSE - 200) begin
		                bit_rate <= `BAUD_128K;
				    	wreq <= 1'b1;
		            end
		            else if (pulse_min_cnt <= `BAUD_230K_PULSE + 50 && pulse_min_cnt >= `BAUD_230K_PULSE - 10) begin
		                bit_rate <= `BAUD_230K;
				    	wreq <= 1'b1;
		            end
		            else if (pulse_min_cnt <= `BAUD_256K_PULSE + 10 && pulse_min_cnt >= `BAUD_256K_PULSE - 50) begin
		                bit_rate <= `BAUD_256K;
				    	wreq <= 1'b1;
		            end
		            else if (pulse_min_cnt <= `BAUD_460K_PULSE + 20 && pulse_min_cnt >= `BAUD_460K_PULSE - 20) begin
		                bit_rate <= `BAUD_460K;
				    	wreq <= 1'b1;
		            end
		            else if (pulse_min_cnt <= `BAUD_921K_PULSE + 15 && pulse_min_cnt >= `BAUD_921K_PULSE - 2) begin
		                bit_rate <= `BAUD_921K;
				    	wreq <= 1'b1;
		            end
		            else if (pulse_min_cnt <= `BAUD_1M_PULSE + 2 && pulse_min_cnt >= `BAUD_1M_PULSE - 10) begin
		                bit_rate <= `BAUD_1M;
				    	wreq <= 1'b1;
		            end
		            else begin
		                bit_rate <= `BAUD_2M;
				    	wreq <= 1'b0;
		            end
				end
				***/
				if (!full) begin
				    /***
		            if (pulse_min_cnt <= 360000 && pulse_min_cnt >= 300000) begin
		                bit_rate <= `BAUD_300;
				    	wreq <= 1'b1;
		            end
		            else
                    **/					
					if (pulse_min_cnt <= 200000 && pulse_min_cnt >= 150000) begin
		                bit_rate <= `BAUD_600;
				    	wreq <= 1'b1;
		            end
		            else if (pulse_min_cnt <= 85000 && pulse_min_cnt >= 81000) begin
		                bit_rate <= `BAUD_1200;
				    	wreq <= 1'b1;
		            end
		            else if (pulse_min_cnt <= 44000 && pulse_min_cnt >= 40000) begin
		                bit_rate <= `BAUD_2400;
				    	wreq <= 1'b1;
		            end
		            else if (pulse_min_cnt <= 23000 && pulse_min_cnt >= 18000) begin
		                bit_rate <= `BAUD_4800;
				    	wreq <= 1'b1;
		            end
		            else if (pulse_min_cnt <= 12000 && pulse_min_cnt >= 9000) begin
		                bit_rate <= `BAUD_9600;
				    	wreq <= 1'b1;
		            end
		            //else if (pulse_min_cnt <= 7500 && pulse_min_cnt >= 6500) begin
		            //    bit_rate <= `BAUD_14K;
				    //	wreq <= 1'b1;
		           // end
		            else if (pulse_min_cnt <= 5700 && pulse_min_cnt >= 4700) begin
		                bit_rate <= `BAUD_19K;
				    	wreq <= 1'b1;
		            end
		            else if (pulse_min_cnt <= 2900 && pulse_min_cnt >= 2300) begin
		                bit_rate <= `BAUD_38K;
				    	wreq <= 1'b1;
		            end
		            else if (pulse_min_cnt <= 2100 && pulse_min_cnt >= 1770) begin
		                bit_rate <= `BAUD_56K;
				    	wreq <= 1'b1;
		            end
					/***
		            else if (pulse_min_cnt <= 1746 && pulse_min_cnt >= 1550) begin
		                bit_rate <= `BAUD_57K;
				    	wreq <= 1'b1;
		            end
					***/
		            else if (pulse_min_cnt <= 968 && pulse_min_cnt >= 850) begin
		                bit_rate <= `BAUD_115K;
				    	wreq <= 1'b1;
		            end
		            //else if (pulse_min_cnt <= 791 && pulse_min_cnt >= 560) begin
		            //    bit_rate <= `BAUD_128K;
				    //	wreq <= 1'b1;
		            //end
					
		            else if (pulse_min_cnt <= 480 && pulse_min_cnt >= 425) begin
		                bit_rate <= `BAUD_230K;
				    	wreq <= 1'b1;
		            end
					/***
		            else if (pulse_min_cnt <= 400 && pulse_min_cnt >= 340) begin
		                bit_rate <= `BAUD_256K;
				    	wreq <= 1'b1;
		            end
					
		            else if (pulse_min_cnt <= 237 && pulse_min_cnt >= 200) begin
		                bit_rate <= `BAUD_460K;
				    	wreq <= 1'b1;
		            end
		            else if (pulse_min_cnt <= 123 && pulse_min_cnt >= 106) begin
		                bit_rate <= `BAUD_921K;
				    	wreq <= 1'b1;
		            end
		            else if (pulse_min_cnt <= 103 && pulse_min_cnt >= 90) begin
		                bit_rate <= `BAUD_1M;
				    	wreq <= 1'b1;
		            end
					***/
		            else begin
		                bit_rate <= `BAUD_115K;
				    	wreq <= 1'b0;
		            end
				end
				else begin
				    wreq <= 1'b0;  
				end
				state <= FS_CHECK_FIFO_VALID;
		    end
		    
            default: begin
	    	    state <= FS_CHECK_FIFO_VALID;
                wreq <= 1'b0;				
            end
	    
        endcase 
end

endmodule