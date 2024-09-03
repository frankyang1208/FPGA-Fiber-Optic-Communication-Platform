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

module direction_rs485_state_machine(
        output wire en_output_2w,
		output wire en_input_2w,
		output wire output_2w,
		
		output wire en_input_4w,
		output wire en_output_4w,
		output wire output_4w,
		
		output reg in_bitrate_req,
		output reg out_bitrate_req,
		
		//output wire clkout,
		
		input [31:0] in_bitrate_data,
		input in_bitrate_valid,
		
		input [31:0] out_bitrate_data,
		input out_bitrate_valid,
		
		input sig_2w_line,
		input sig_eth_line,
		input switch2w4w,
		input clk
		//input rst_n
); 
			 
			 
localparam FS_INIT_WAIT             = 3'b000,
           FS_LINE_IDLE             = 3'b001,
		   FS_SET_2W_RX             = 3'b010,
		   FS_CHECK_RX_DONE         = 3'b011,
		   FS_SET_2W_TX             = 3'b110,
		   FS_CHECK_TX_DONE         = 3'b100,
		   FS_OUTPUT_DONE_CHECK     = 3'b111;
		   
  
localparam FS_INPUT_RD_REQ              = 2'b00,
           FS_RD_INPUT_BITRATE_FIFO     = 2'b01,
		   FS_INPUT_WAIT_PULSE          = 2'b11; 
		   
localparam FS_OUTPUT_RD_REQ             = 2'b00,
           FS_RD_OUTPUT_BITRATE_FIFO    = 2'b01,
           FS_OUTPUT_WAIT_PULSE         = 2'b11;  		   

//reg [2:0] rs485_chip_rs485_state;
reg [2:0] rs485_state;
reg [1:0] rd_input_bitrate_rs485_state;
reg [1:0] rd_output_bitrate_rs485_state;

reg reg_en_input2w, reg_en_input4w;

assign en_input_2w = reg_en_input2w;
assign en_output_2w = reg_en_output2w;
assign en_input_4w = reg_en_input4w;

assign en_output_4w = 1'b0;  //The board set these as default
assign output_4w = 1'b0;     //The board set these as default

assign output_2w    = (reg_en_output2w == 1'b1)? sig_eth_line : 1'b1;

//assign clkout = (pulse_16[0] == 1'b0) ? clk_even_out: clk_odd_out;
//assign clkout = clk_even_out;		   	   
           
//reg [31:0] pulse_16;      // "100M/bitrate"  is read from FIFO, 再除以16就是分频系数 )
		   
reg [2:0] sig_2w_r;
reg [2:0] sig_fiber_r;
reg reg_en_output2w;



always @(posedge clk)
begin
  sig_2w_r <= {sig_2w_r[1:0], sig_2w_line};    //Tx data from differential line(RX485 chips)
  sig_fiber_r <= {sig_fiber_r[1:0], sig_eth_line};
end 

wire sig_2w_fallingedge = (sig_2w_r[2:1]==2'b10);  // get 2w line falling edge
wire sig_2w_risingedge  = (sig_2w_r[2:1]==2'b01);  // get 2w line rising edge

wire sig_fiber_fallingedge = (sig_fiber_r[2:1]==2'b10);  // get eth line(from other party transmitting data) falling edge
wire sig_fiber_risingedge  = (sig_fiber_r[2:1]==2'b01);  // get eth line(from other party transmitting data) rising edge

//reg [31:0] init_cnt; 
//reg [31:0] init_cnt;
//reg[31:0] tmp_wait_input_cnt;
//reg[31:0] tmp_wait_output_cnt;

reg[31:0] wait_input_cnt;
reg[31:0] wait_output_cnt;

reg[31:0] input_pulse_cnt;
reg[31:0] output_pulse_cnt;


initial
begin
   rd_input_bitrate_rs485_state = FS_INPUT_RD_REQ;
   rd_output_bitrate_rs485_state = FS_OUTPUT_RD_REQ;

   in_bitrate_req = 1'b0;
   out_bitrate_req = 1'b0;
   
   //pulse_16 = 32'h0;
   
   //tmp_wait_input_cnt = `BAUD_110_PULSE;
   //tmp_wait_output_cnt = `BAUD_110_PULSE;
   
   wait_input_cnt = `BAUD_110_PULSE;
   wait_output_cnt = `BAUD_110_PULSE;
   
   rs485_state = FS_INIT_WAIT;
   
   reg_en_input2w = 1'b0;  //default rs485_state, enable 2w rs485 /RE pin
   reg_en_output2w = 1'b0;  //default rs485_state, disable 2w rs485 DE pin
   
   reg_en_input4w = 1'b0;  //default rs485_state, enable 4w rs485 /RE pin
   
   input_pulse_cnt = 32'h0;
   output_pulse_cnt = 32'h0;
end

//Check the 2W Incoming signal Bit rate by the number of minnum gap pulses
always @(posedge clk)
begin
    if (switch2w4w == `MODE_2W) begin
        case (rd_input_bitrate_rs485_state)
            FS_INPUT_RD_REQ: begin
                if (!in_bitrate_valid) begin
	    		    in_bitrate_req <= 1'b1;
	    			rd_input_bitrate_rs485_state <= FS_RD_INPUT_BITRATE_FIFO;
	    		end
	    		else begin
	    		    in_bitrate_req <= 1'b0;
	    		end
            end		
            FS_RD_INPUT_BITRATE_FIFO: begin
			    in_bitrate_req <= 1'b0;
				wait_input_cnt[31:0] <= in_bitrate_data[31:0] << 4;
				//pulse_16 <= in_bitrate_data[31:0] >> 4;  // divided by 16
	    	    //tmp_wait_input_cnt[31:0] <= in_bitrate_data[31:0];
	    	    rd_input_bitrate_rs485_state <= FS_INPUT_WAIT_PULSE; 
	    	end
			FS_INPUT_WAIT_PULSE: begin
			    //wait_input_cnt[31:0] <= tmp_wait_input_cnt[31:0] << 3;
			    rd_input_bitrate_rs485_state <= FS_INPUT_RD_REQ;
			end
			default: begin
			    rd_input_bitrate_rs485_state <= FS_INPUT_RD_REQ; 
			end
        endcase	
	end
	else begin
	    in_bitrate_req <= 1'b0;
		wait_input_cnt[31:0] <= `BAUD_110_PULSE;
	end
end

//Check the eth signal Bit rate by the number of minnum gap pulses
always @(posedge clk)
begin
    if (switch2w4w == `MODE_2W) begin
        case (rd_output_bitrate_rs485_state)
            FS_OUTPUT_RD_REQ: begin
                if (!out_bitrate_valid) begin
	    		    out_bitrate_req <= 1'b1;
	    			rd_output_bitrate_rs485_state <= FS_RD_OUTPUT_BITRATE_FIFO;
	    		end
	    		else begin
	    		    out_bitrate_req <= 1'b0;
	    		end
            end		
            FS_RD_OUTPUT_BITRATE_FIFO: begin
			    out_bitrate_req <= 1'b0;
	    	    //tmp_wait_output_cnt[31:0] <= out_bitrate_data[31:0];
				wait_output_cnt[31:0] <= out_bitrate_data[31:0]  << 4;
	    	    rd_output_bitrate_rs485_state <= FS_OUTPUT_WAIT_PULSE; 
	    	end
			FS_OUTPUT_WAIT_PULSE: begin
			    //wait_output_cnt[31:0] <= tmp_wait_output_cnt[31:0]  << 3;
			    rd_output_bitrate_rs485_state <= FS_OUTPUT_RD_REQ; 
			end
			default: begin
			    rd_output_bitrate_rs485_state <= FS_OUTPUT_RD_REQ; 
			end
        endcase	
	end
	else begin
	    out_bitrate_req <= 1'b0;
		wait_output_cnt[31:0] <= `BAUD_110_PULSE;
	end
end


always @(posedge clk)
begin
    if (switch2w4w == `MODE_4W) begin
	    reg_en_input2w  <= 1'b1;  //2w RS485 /RE pin 
        reg_en_output2w <= 1'b1;  //2w RS485 DE pin 
		reg_en_input4w  <= 1'b0;  //4w RS485 /RE pin 
	end
    else begin   //MODE_2W
	    reg_en_input4w <= 1'b1;  //Disable 4w RS485 /RE pin 
        case (rs485_state)
		    FS_INIT_WAIT: begin
			    if (input_pulse_cnt < 32'h3d0900) begin  //wait 3s
				    input_pulse_cnt <= input_pulse_cnt + 1'b1;
				end
				else begin
				    rs485_state <= FS_LINE_IDLE;
					input_pulse_cnt <= 32'h0;
				end
			
			end
            FS_LINE_IDLE: begin   //At this rs485_state, RS485 is at RX rs485_state, /RE pin set to low, and DE set to high
	            reg_en_input2w <= 1'b0;  //2w RS485 /RE pin
                reg_en_output2w <= 1'b0;  //2w disable RS485 DE pin  ONLY HALF DUPLEX				
				if (sig_fiber_fallingedge) begin //There is RX signal from diff line
	    			rs485_state <= FS_SET_2W_TX;
	    		end
	    		else if (sig_2w_fallingedge || sig_2w_risingedge) begin //There is RX signal from diff line
	    			rs485_state <= FS_SET_2W_RX;
	    		end
	        end
			
			FS_SET_2W_RX: begin
			    reg_en_input2w  <= 1'b0;  //2w enable RS485 /RE pin 
                reg_en_output2w <= 1'b0;  //2w disable RS485 DE pin  ONLY HALF DUPLEX
				input_pulse_cnt <= 32'h0;
				rs485_state <= FS_CHECK_RX_DONE;
			end
			
			FS_CHECK_RX_DONE: begin
			    if (input_pulse_cnt <= wait_input_cnt) begin
				    input_pulse_cnt <= input_pulse_cnt + 1'b1;
					if (sig_2w_fallingedge) begin
					    input_pulse_cnt <= 32'h0;
					end
				end
				else begin
				    rs485_state <= FS_LINE_IDLE;    
				end
			end
			
			FS_SET_2W_TX: begin
			    reg_en_input2w  <= 1'b1;  //2w disable RS485 /RE pin 
                reg_en_output2w <= 1'b1;  //2w enable RS485 DE pin  ONLY HALF DUPLEX
				output_pulse_cnt <= 32'h0;
				rs485_state <= FS_CHECK_TX_DONE;
			end
			
			FS_CHECK_TX_DONE: begin
			    if (output_pulse_cnt <= wait_output_cnt) begin
				    output_pulse_cnt <= output_pulse_cnt + 1'b1;
					if (sig_fiber_fallingedge || sig_fiber_risingedge) begin
					    output_pulse_cnt <= 32'h0;
					end
				end
				else begin
				    rs485_state <= FS_LINE_IDLE;    
				end
			
			end
	    	
			default: begin
			    rs485_state <= FS_LINE_IDLE;
			end
        endcase
	end
end

endmodule