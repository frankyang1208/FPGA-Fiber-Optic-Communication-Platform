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
`define BAUD_INVALID      20


module calbitrate_store2ram(
        //output wire cs,
		//output wire wr,
        //output wire[10:0] addr,
		output wire rate_val,
		output wire[7:0] rx_rate,  
		
		output wire req,
		input [31:0] cnts,
		input valid,
		
		input clk            //100M
); 
			 
			 
localparam FS_CHECK_FIFO_VALID    = 2'b00,
           FS_READ_PULSE_CNTS     = 2'b01,
		   FS_CAL_RATE            = 2'b10;
		   
assign rx_rate = reg_rx_rate; 
assign rate_val = reg_rate_val;
//assign wr = reg_wr;
//assign cs = reg_cs;
//assign addr = reg_addr;
assign req = reg_req;
 
//reg reg_wr, reg_cs, reg_req;
//reg [10:0] reg_addr;
reg reg_req;
reg [7:0] reg_rx_rate;
reg reg_rate_val;

reg [1:0] state;

reg[31:0] pulse_min_cnt;

initial
begin
   //reg_wr = 1'b0;
   //reg_cs = 1'b1;
   //reg_addr = 11'h0;
   reg_rate_val = 1'b0;
   reg_req = 1'b0;
   state = FS_CHECK_FIFO_VALID;
   reg_rx_rate = 8'h0;
   pulse_min_cnt = 32'h0;
end

always @(posedge clk)
begin
        case (state)
            FS_CHECK_FIFO_VALID:begin   
                if (!valid) begin
	                reg_req <= 1'b1;
	    			state <= FS_READ_PULSE_CNTS;
	        	end
				else 
	    		    reg_req <= 1'b0;
					
				//reg_wr <= 1'b0;
				//reg_cs <= 1'b1;
            end
        	
        	FS_READ_PULSE_CNTS:begin
			    pulse_min_cnt[31:0] <= cnts[31:0];
				reg_req <= 1'b0;
			    state <= FS_CAL_RATE;
        	end
	    	
			FS_CAL_RATE: begin
		        if (pulse_min_cnt <= `BAUD_300_PULSE + 3000 && pulse_min_cnt >= `BAUD_300_PULSE - 3000) begin
		            reg_rx_rate <= `BAUD_300;
					reg_rate_val <= 1'b1;
		        end
		        else if (pulse_min_cnt <= `BAUD_600_PULSE + 3000 && pulse_min_cnt >= `BAUD_600_PULSE - 3000) begin
		            reg_rx_rate <= `BAUD_600;
					reg_rate_val <= 1'b1;
		        end
		        else if (pulse_min_cnt <= `BAUD_1200_PULSE + 2000 && pulse_min_cnt >= `BAUD_1200_PULSE - 2000) begin
		            reg_rx_rate <= `BAUD_1200;
					reg_rate_val <= 1'b1;
		        end
		        else if (pulse_min_cnt <= `BAUD_2400_PULSE + 2000 && pulse_min_cnt >= `BAUD_2400_PULSE - 2000) begin
		            reg_rx_rate <= `BAUD_2400;
					reg_rate_val <= 1'b1;
		        end
		        else if (pulse_min_cnt <= `BAUD_4800_PULSE + 2000 && pulse_min_cnt >= `BAUD_4800_PULSE - 2000) begin
		            reg_rx_rate <= `BAUD_4800;
					reg_rate_val <= 1'b1;
		        end
		        else if (pulse_min_cnt <= `BAUD_9600_PULSE + 1500 && pulse_min_cnt >= `BAUD_9600_PULSE - 1500) begin
		            reg_rx_rate <= `BAUD_9600;
					reg_rate_val <= 1'b1;
		        end
		        else if (pulse_min_cnt <= `BAUD_14K_PULSE + 500 && pulse_min_cnt >= `BAUD_14K_PULSE - 500) begin
		            reg_rx_rate <= `BAUD_14K;
					reg_rate_val <= 1'b1;
		        end
		        else if (pulse_min_cnt <= `BAUD_19K_PULSE + 500 && pulse_min_cnt >= `BAUD_19K_PULSE - 500) begin
		            reg_rx_rate <= `BAUD_19K;
					reg_rate_val <= 1'b1;
		        end
		        else if (pulse_min_cnt <= `BAUD_38K_PULSE + 300 && pulse_min_cnt >= `BAUD_38K_PULSE - 300) begin
		            reg_rx_rate <= `BAUD_38K;
					reg_rate_val <= 1'b1;
		        end
		        else if (pulse_min_cnt <= `BAUD_56K_PULSE + 300 && pulse_min_cnt >= `BAUD_56K_PULSE - 20) begin
		            reg_rx_rate <= `BAUD_56K;
					reg_rate_val <= 1'b1;
		        end
		        else if (pulse_min_cnt <= `BAUD_57K_PULSE + 10 && pulse_min_cnt >= `BAUD_57K_PULSE - 200) begin
		            reg_rx_rate <= `BAUD_57K;
					reg_rate_val <= 1'b1;
		        end
		        else if (pulse_min_cnt <= `BAUD_115K_PULSE + 100 && pulse_min_cnt >= `BAUD_115K_PULSE - 20) begin
		            reg_rx_rate <= `BAUD_115K;
					reg_rate_val <= 1'b1;
		        end
		        else if (pulse_min_cnt <= `BAUD_128K_PULSE + 10 && pulse_min_cnt >= `BAUD_128K_PULSE - 200) begin
		            reg_rx_rate <= `BAUD_128K;
					reg_rate_val <= 1'b1;
		        end
		        else if (pulse_min_cnt <= `BAUD_230K_PULSE + 50 && pulse_min_cnt >= `BAUD_230K_PULSE - 10) begin
		            reg_rx_rate <= `BAUD_230K;
					reg_rate_val <= 1'b1;
		        end
		        else if (pulse_min_cnt <= `BAUD_256K_PULSE + 10 && pulse_min_cnt >= `BAUD_256K_PULSE - 50) begin
		            reg_rx_rate <= `BAUD_256K;
					reg_rate_val <= 1'b1;
		        end
		        else if (pulse_min_cnt <= `BAUD_460K_PULSE + 20 && pulse_min_cnt >= `BAUD_460K_PULSE - 20) begin
		            reg_rx_rate <= `BAUD_460K;
					reg_rate_val <= 1'b1;
		        end
		        else if (pulse_min_cnt <= `BAUD_921K_PULSE + 15 && pulse_min_cnt >= `BAUD_921K_PULSE - 2) begin
		            reg_rx_rate <= `BAUD_921K;
					reg_rate_val <= 1'b1;
		        end
		        else if (pulse_min_cnt <= `BAUD_1M_PULSE + 2 && pulse_min_cnt >= `BAUD_1M_PULSE - 10) begin
		            reg_rx_rate <= `BAUD_1M;
					reg_rate_val <= 1'b1;
		        end
		        else begin
		            reg_rx_rate <= `BAUD_2M;
					reg_rate_val <= 1'b0;
		        end
				//reg_wr <= 1'b1;
				//reg_cs <= 1'b0;
				//reg_addr[10:0] <= 11'h0; 
				//reg_rate_val <= 1'b1;
			    state <= FS_CHECK_FIFO_VALID;
		    end
		    
            default: begin
	    	    state <= FS_CHECK_FIFO_VALID;
                reg_rate_val <= 1'b0;				
            end
	    
        endcase 
end

endmodule