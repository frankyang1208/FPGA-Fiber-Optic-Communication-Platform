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


module switch_baudrate_clk(
		output reg rxclk,
		output reg txclk,
		output reg rd_req,
		
		input rst_n,
		input clk,
		input empty,
		
		input [4:0] data,
		input rxclk_600,
		input txclk_600,
		input rxclk_1200,
		input txclk_1200,
		input rxclk_2400,
		input txclk_2400,
		input rxclk_4800,
		input txclk_4800,
		input rxclk_9600,
		input txclk_9600,
		input rxclk_19k,
		input txclk_19k,
		input rxclk_38k,
		input txclk_38k,
		input rxclk_56k,
		input txclk_56k,
		input rxclk_115k,
		input txclk_115k,
		input rxclk_230k,
		input txclk_230k
		
);

localparam FS_CHECK_FIFO_VALID    = 2'b00,
           FS_READ_BIT_RATE       = 2'b01,
		   FS_CAL_DIVIDED_NUM     = 2'b10;
		   
reg [1:0] state;
reg [4:0] bitrate;

always @(posedge clk or negedge rst_n)
begin
    if (!rst_n) begin
		state <= FS_CHECK_FIFO_VALID;
    end
    else begin
	    case (state) 
		    FS_CHECK_FIFO_VALID: begin
			    if (!empty) begin
				    rd_req <= 1'b1;
				    state <= FS_READ_BIT_RATE;	
				end
				else begin
				    rd_req <= 1'b0;
				    state <= FS_CHECK_FIFO_VALID;
				end
			end
			
			FS_READ_BIT_RATE: begin
			    rd_req <= 1'b0;
			    bitrate[4:0] <= data[4:0];
				state <= FS_CHECK_FIFO_VALID;
			end	
			
			default: begin
			    state <= FS_CHECK_FIFO_VALID;
			end
        endcase
	end
end	

always @(*)
begin
    case (bitrate) 
	0: begin
        rxclk = rxclk_600;
		txclk = txclk_600;
    end
	
	1: begin
        rxclk = rxclk_1200;
		txclk = txclk_1200;
    end
	
	2: begin
        rxclk = rxclk_2400;
		txclk = txclk_2400;
    end
	
	3: begin
        rxclk = rxclk_4800;
		txclk = txclk_4800;
    end
	
	4: begin
        rxclk = rxclk_9600;
		txclk = txclk_9600;
    end
	
	5: begin
        rxclk = rxclk_19k;
		txclk = txclk_19k;
    end
	
	6: begin
        rxclk = rxclk_38k;
		txclk = txclk_38k;
    end
	
	7: begin
        rxclk = rxclk_56k;
		txclk = txclk_56k;
    end
	
	8: begin
        rxclk = rxclk_115k;
		txclk = txclk_115k;
    end
    
	9: begin
        rxclk = rxclk_230k;
		txclk = txclk_230k;
    end
    
    default: begin
	    rxclk = rxclk_115k;
		txclk = txclk_115k;
	end
	endcase
end


endmodule