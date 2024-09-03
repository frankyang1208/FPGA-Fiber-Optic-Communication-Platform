`timescale 1ns / 1ps
/******************************************************************************************************************************/
//      UART TX Module, the input signal wrsign the the triggle of sending, the sending clock is 16 times of the real baud rate
/*******************************************************************************************************************************/
`define YES  1
`define NO   0

module uart_rx(
          //output   reg[7:0]     dataout,   //the received frame data 
          //output   reg          wreq,		  
          //output   reg       dataerror, // the rx data was wrong
          output   reg          frameerror, // the rx frame was wrong
		  
		  output   wire[7:0]    ram_wr_data,
		  output   wire[7:0]    ram_wr_addr,
		  output   wire         ram_wr_en,
		  output   reg[0:0]     state_fifo_data,
		  output   reg          state_fifo_wr_req,
		  
          input                 rx,        //uart signal incoming
		  //input                 rate_valid,
		  input    [31:0]       bit_per_pulse_data,
		  input                 bit_fifo_empty,
		  output   reg          bit_fifo_rdreq,
		  
		  output   wire          tp,
		  
		  input                 fifo_empty,
		  input                 clk
  );
  
assign ram_wr_en   = reg_ram_wr_en;  
assign ram_wr_addr = reg_ram_wr_addr;
assign ram_wr_data = reg_ram_wr_data;
//assign fifo_req    = reg_fifo_req;   
//assign fifo_data   = reg_fifo_data; 
assign tp = receive;
reg reg_tp;

reg reg_ram_wr_en;  
reg [7:0] reg_ram_wr_addr;
reg [7:0] reg_ram_wr_data;
reg reg_fifo_req;   
reg reg_fifo_data;     

reg [7:0] cnt;
reg       receive;
reg [7:0] dataout;

reg count_begin;
reg [31:0] pulse_cnt;
reg [7:0] rx_total_bytes;
reg [4:0] rate_num;
reg idle;

reg [2:0] sig_r;

always @(posedge clk)
begin
  sig_r <= {sig_r[1:0], rx};    //Tx data from differential line(RX485 chips)
end 

wire sig_fallingedge = (sig_r[2:1]==2'b10);  
wire sig_risingedge  = (sig_r[2:1]==2'b01);


localparam 
    FS_CHECK_LINE            = 3'b000,
    FS_CHECK_RX_DONE         = 3'b001,
	FS_WRITE_DATA_2_RAM      = 3'b010,
	FS_WRITE_NUMS_2_RAM      = 3'b011,
	FS_WRITE_RATE_2_RAM      = 3'b100;
	
reg [2:0] state;

initial
begin
    count_begin = 1'b0;
	state = FS_CHECK_LINE;
	rx_total_bytes = 8'd0;
	reg_fifo_req = 1'b0;
	first_data_in_frame = `YES;
	rd_rate_state = FS_CHECK_FIFO_VALID;
	reg_one_byte_done = 1'b0;
end


localparam FS_CHECK_FIFO_VALID         = 2'b00,
           FS_READ_BIT_PER_PULSE       = 2'b01,
		   FS_READ_WAIT                = 2'b10;
		   
reg [1:0] rd_rate_state;
reg [31:0] read_bit_wait_cnt;
reg [31:0] bit_per_pulse;

always @(posedge clk)
begin
    case (rd_rate_state)
	    FS_CHECK_FIFO_VALID: begin
		    if (!bit_fifo_empty) begin
			    bit_fifo_rdreq <= 1'b1;
				rd_rate_state <= FS_READ_BIT_PER_PULSE;
			end
			else begin
			    bit_fifo_rdreq <= 1'b0;
				rd_rate_state <= FS_CHECK_FIFO_VALID;
			end
		end
		FS_READ_BIT_PER_PULSE: begin
		    bit_fifo_rdreq <= 1'b0;
			bit_per_pulse <= bit_per_pulse_data[4:0];
			read_bit_wait_cnt <= 32'd0;
			rd_rate_state <= FS_READ_WAIT;
		end
		
		FS_READ_WAIT: begin
		    if (read_bit_wait_cnt < 32'd600_000_000) begin
			    read_bit_wait_cnt <= read_bit_wait_cnt + 1'd1;
			end
		    else begin
			    rd_rate_state <= FS_CHECK_FIFO_VALID;
			end
		end
		default: begin
		    bit_fifo_rdreq <= 1'b0;
		    rd_rate_state <= FS_CHECK_FIFO_VALID;
		end
	endcase
end

reg first_data_in_frame;

reg reg_one_byte_done;
wire rx_one_byte_done;

assign rx_one_byte_done = reg_one_byte_done;

reg [2:0] one_byte_done_r;

always @(posedge clk)
begin
  one_byte_done_r <= {one_byte_done_r[1:0], rx_one_byte_done};   
end 

wire byte_done_fallingedge  = (one_byte_done_r[2:1]==2'b10);

always@(posedge clk)
begin
    if (sig_risingedge) begin
	    count_begin <= 1'b1;
	end
    if (sig_fallingedge) begin
	    count_begin <= 1'b0;
	end
end

//当信号有上升沿时， 则需要根据pulse_cnt>200来判断是不是已经发送完毕,
`define BAUD_0_PULSE            10000000
always@(posedge clk)
begin
    if (count_begin) begin
	    if (pulse_cnt < `BAUD_0_PULSE) begin
	        pulse_cnt <= pulse_cnt + 1'b1;
		end
	end	
	else begin
	    pulse_cnt <= 8'd0;
	end
end				

always@(posedge clk)
begin	
   if (sig_fallingedge && !idle) begin// && (~idle)) // checked the falling edge and the line is idle, start the receiving process
       receive <= 1'b1;
   end
   else if (cnt == 8'd159) begin// one frame already was received
       receive <= 1'b0;
   end

end

always@(posedge clk)
begin
    case (state) 
	    FS_CHECK_LINE: begin
	        if (sig_fallingedge) begin
	    		state <= FS_CHECK_RX_DONE;
	    	end
	    	rx_total_bytes <= 8'd0;
			first_data_in_frame <= `YES;
			reg_ram_wr_en <= 1'b0;
			state_fifo_wr_req <= 1'b0;
			reg_tp <= 1'b0;
	    end
	    
	    FS_CHECK_RX_DONE: begin
	    	if (byte_done_fallingedge) begin// one frame already was received
	            rx_total_bytes <= rx_total_bytes + 1'b1;
			    if (first_data_in_frame) begin
			       reg_ram_wr_addr     <= 8'd2; 
			       first_data_in_frame <= `NO;
			    end
			    else begin
			       reg_ram_wr_addr[7:0] <= reg_ram_wr_addr[7:0] + 1'b1;
			    end
				reg_ram_wr_en        <= 1'b1;
			    reg_ram_wr_data[7:0] <= dataout[7:0];
				state <= FS_CHECK_RX_DONE;
            end
			else begin
				state <= FS_CHECK_RX_DONE;
			end
	    	
            if (pulse_cnt > 8'd200) begin
                state <= FS_WRITE_NUMS_2_RAM;
	        end
			else begin
			    state <= FS_CHECK_RX_DONE;
			end
	    end
	    
		FS_WRITE_NUMS_2_RAM: begin
		    reg_ram_wr_en        <= 1'b1;
			reg_ram_wr_addr[7:0] <= 8'd0;
			reg_ram_wr_data[7:0] <= rx_total_bytes;
			state <= FS_WRITE_RATE_2_RAM;
		end
		
		FS_WRITE_RATE_2_RAM: begin
		    reg_ram_wr_en        <= 1'b1;
			reg_ram_wr_addr[7:0] <= 8'd1;
			reg_ram_wr_data[7:0] <= rate_num[4:0];
			state_fifo_wr_req <= 1'b1;
			state_fifo_data[0:0] <= 1'b1;
			state <= FS_CHECK_LINE;
		end
	    
	    default: begin
	        state <= FS_CHECK_LINE;
			state_fifo_wr_req <= 1'b0;
	    end
	endcase
end





endmodule