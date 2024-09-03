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


module bitclk_div(
		output wire clkout,
		output reg rd_req,
		
		input rst_n,
		input clk,
		input empty,
		input [4:0] data
); 

assign clkout = (div_num[0] == 1'b0) ? clk_even_out: clk_odd_out;
			 
reg [15:0]  div_num;      // "100M/bitrate"  is read from FIFO, 再除以16就是分频系数 )
reg [4:0] bitrate;

initial
begin
    div_num = 16'd54;
    state = FS_CHECK_FIFO_VALID;
	bitrate = 5'h0;
end

localparam FS_CHECK_FIFO_VALID    = 2'b00,
           FS_READ_BIT_RATE       = 2'b01,
		   FS_CAL_DIVIDED_NUM     = 2'b10;
		   
reg [1:0] state;

always @(posedge clk or negedge rst_n)
begin
    if (!rst_n) begin
        div_num <= 3;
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
				state <= FS_CAL_DIVIDED_NUM;
			end	
			
			FS_CAL_DIVIDED_NUM: begin
                case (bitrate)
				    5'd0:  begin div_num = 10417;   end//600 - 10416.6
				    5'd1:  begin div_num = 5208;    end//1200 - 5208.3
				    5'd2:  begin div_num = 2604;    end//2400 - 2604.1
					5'd3:  begin div_num = 1302;    end//4800 - 1302.0
					5'd4:  begin div_num = 651;     end//9600 - 651.0
					5'd5:  begin div_num = 325;     end//19200 - 325.5
					5'd6:  begin div_num = 163;     end//38400 - 162.76
				    5'd7: begin div_num = 112;     end//56000 - 111.6
                    5'd8: begin div_num = 54;      end //115200 - 54.2
					5'd9: begin div_num = 27;      end //230400 -27.1
					default: begin div_num = 54; end
				endcase
				state <= FS_CHECK_FIFO_VALID;
            end			
        endcase
	end
end	

reg clk_even_out;
reg[31:0] cnt;

always @(posedge clk or negedge rst_n)
begin
    if (!rst_n) begin
        cnt     <= 0;
        clk_even_out <= 1'b0;
    end
    else begin
	    if (cnt == (div_num/2 - 1)) begin
            cnt     <= 0;
            clk_even_out <= ~clk_even_out;
        end
        else 
           cnt <= cnt + 1;
	end
end
 
reg  [31:0] cnt_p, cnt_n;  //posedge, negedge count
reg  clk_p, clk_n;         //posedge, negedge generate clock
wire clk_odd_out;
//====================================================  clk_p unit
always @(posedge clk or negedge rst_n) begin
   if (!rst_n) begin
       cnt_p  <= 0;
       clk_p  <= 1'b0;
   end
   else if (cnt_p == (div_num-1)/2) begin
       clk_p  <= ~clk_p;
       cnt_p  <= cnt_p + 1;
   end
   else if (cnt_p == (div_num-1)) begin
       cnt_p  <= 0;
       clk_p  <= ~clk_p;
   end
   else
       cnt_p  <= cnt_p + 1;
end

//====================================================  clk_n unit
always @(negedge clk or negedge rst_n) begin
   if (!rst_n) begin
       cnt_n  <= 0;
       clk_n  <= 1'b0;
   end
   else if (cnt_n == (div_num-1)/2) begin
       clk_n  <= ~clk_n;
       cnt_n  <= cnt_n + 1;
   end  
   else if (cnt_n == (div_num-1)) begin
       cnt_n  <= 0;
       clk_n  <= ~clk_n;
   end
   else
       cnt_n  <= cnt_n + 1;   
end

assign clk_odd_out = clk_p | clk_n;

endmodule
