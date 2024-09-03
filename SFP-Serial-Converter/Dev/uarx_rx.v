`timescale 1ns / 1ps

`define MODE_4W           0
`define MODE_2W           1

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

module uart_rx(
        output reg[7:0] data, //1024 BYTES MAX
		output reg[10:] addr, 
		
		output reg rdreq_br, //read req to fifo of bit rate
		
		input bt_fifo_val,
		input [31:0] bitrate,
		input txdata,
		input clk
); 
			 
			 
localparam FS_RD_REQ              = 2'b00,
           FS_RD_BITRATE_FIFO     = 2'b01,
		   FS_PULSE_PER_BIT       = 2'b11; 
		   
reg [1:0]  rd_bitrate_state;	
reg [31:0] pulse_16;

initial
begin
    rdreq_br = 1'b0;
    pulse_16 = 32'h0;  // Every bit need 16 pulse_16 pulses. 每接收一个BIT需要打16个 pulse_16 节拍，
end

//Check the 2W Incoming signal Bit rate by the number of minnum gap pulses
always @(posedge clk)
begin
    if (switch2w4w == `MODE_2W) begin
        case (rd_bitrate_state)
            FS_RD_REQ: begin
                if (in_bitrate_valid) begin
	    		    rdreq_br <= 1'b1;
	    			rd_bitrate_state <= FS_RD_BITRATE_FIFO;
	    		end
	    		else begin
	    		    rdreq_br <= 1'b0;
	    		end
            end		
            FS_RD_BITRATE_FIFO: begin
			    rdreq_br <= 1'b0;
				pulse_16[31:0] <= bitrate[31:0] >> 4;  // divided by 16
	    	    rd_bitrate_state <= FS_PULSE_PER_BIT; 
	    	end
			FS_PULSE_PER_BIT: begin
			    //wait_input_cnt[31:0] <= tmp_wait_input_cnt[31:0] << 3;
			    rd_bitrate_state <= FS_RD_REQ;
			end
			default: begin
			    rd_bitrate_state <= FS_RD_REQ; 
			end
        endcase	
	end
	else begin
	    rdreq_br <= 1'b0;
	end
end	   