//////////////////////////////////////////////////////////////////////
// File Downloaded from http://www.nandland.com
//////////////////////////////////////////////////////////////////////
// This file contains the UART Receiver.  This receiver is able to
// receive 8 bits of serial data, one start bit, one stop bit,
// and no parity bit.  When receive is complete o_rx_dv will be
// driven high for one clock cycle.
// 
// Set Parameter CLKS_PER_BIT as follows:
// CLKS_PER_BIT = (Frequency of i_Clock)/(Frequency of UART)
// Example: 10 MHz Clock, 115200 baud UART
// (10000000)/(115200) = 87

`define YES  1
`define NO   0
  
module uart_rx_1 
(
 input             i_rst_n,
 input             i_Clock,
 input             i_Rx_Serial,
 input             i_Bit_FIFO_empty,
 input  [31:0]     i_Bit_Data,
 input             i_Uart_Fifo_Full,
				   
 output wire       o_pulse_per_bit_valid,
 output wire[31:0] o_pulse_per_bit_data,
 
 output [7:0]      o_Rx_Byte,
 output            o_Rx_DV,
 output reg        o_rd_bit_fifo_req,
 
 output wire       o_line_idle,
 output reg         tp
 );
 
assign o_Rx_DV   = r_Rx_DV;
assign o_Rx_Byte = r_Rx_Byte; 


assign o_pulse_per_bit_valid = valid_pulse_per_bit;
assign o_pulse_per_bit_data  = clks_per_bit;
//assign o_wr_ram_en = reg_ram_wr_en;
//assign o_ram_data = reg_ram_wr_data;
assign o_line_idle = line_idle_status;
  

//parameter s_WAIT         = 3'b000;  
parameter s_IDLE         = 3'b001;
parameter s_RX_START_BIT = 3'b010;
parameter s_RX_DATA_BITS = 3'b011;
parameter s_RX_STOP_BIT  = 3'b100;
parameter s_CLEANUP      = 3'b101;

parameter s_READ_INIT         = 2'b00;
parameter s_READ_REQ          = 2'b01;
parameter s_READ_CLKS_PER_BIT = 2'b10;
parameter s_READ_WAIT         = 2'b11;

 
reg           r_Rx_Data_R = 1'b1;
reg           r_Rx_Data   = 1'b1;
 
reg [31:0]    r_Clock_Count = 0;
reg [2:0]     r_Bit_Index   = 7; //8 bits total
reg [7:0]     r_Rx_Byte     = 0;
reg           r_Rx_DV       = 0;
reg [2:0]     r_SM_Main;     
reg [1:0]     r_SM_READ_BITS; 


reg [31:0] clks_per_bit;

reg [2:0] sig_r;

always @(posedge i_Clock)
begin
  sig_r <= {sig_r[1:0], i_Rx_Serial};    //Tx data from differential line(RX485 chips)
end 

wire sig_fallingedge = (sig_r[2:1]==2'b10);  
wire sig_risingedge  = (sig_r[2:1]==2'b01);

reg [32:0] init_wait_cnt;
reg valid_pulse_per_bit;

always @(posedge i_Clock or negedge i_rst_n)
begin
    if (!i_rst_n) begin
		o_rd_bit_fifo_req <= 1'b0;
		r_SM_READ_BITS <= s_READ_REQ;
		init_wait_cnt <= 33'd0;
		valid_pulse_per_bit <= 1'b0;
    end
	else begin
        case (r_SM_READ_BITS) 
	        s_READ_REQ: begin
	    	    if (!i_Bit_FIFO_empty) begin
	    		    o_rd_bit_fifo_req <= 1'b1;
	    	        r_SM_READ_BITS <= s_READ_CLKS_PER_BIT;
	    		end
	    	end
	    	
	    	s_READ_CLKS_PER_BIT: begin
	    	    o_rd_bit_fifo_req <= 1'b0;
	    		clks_per_bit <= i_Bit_Data;
				valid_pulse_per_bit <= 1'b1;
	    	    r_SM_READ_BITS <= s_READ_WAIT;
	    		init_wait_cnt <= 33'h0;
	    	end
	    	
	    	s_READ_WAIT: begin
	    	    if (init_wait_cnt <33'd600_000_000) begin //6 seconds
	    		    init_wait_cnt <= init_wait_cnt + 1'd1;
	    		end
	    		else begin
	    		    r_SM_READ_BITS <= s_READ_REQ;
	    		end
	    	end
	    	
	    	default: begin
	    	    r_SM_READ_BITS <= s_READ_REQ;
	    	end
        endcase
	end
end
	
	
// Purpose: Double-register the incoming data.
// This allows it to be used in the UART RX Clock Domain.
// (It removes problems caused by metastability)
always @(posedge i_Clock)
begin
  r_Rx_Data_R <= i_Rx_Serial;
  r_Rx_Data   <= r_Rx_Data_R;
end
 
 
// Purpose: Control RX state machine
always @(posedge i_Clock or negedge i_rst_n)
begin
    if (!i_rst_n) begin
	    r_Rx_DV       <= 1'b0;
        r_Clock_Count <= 0;
        r_Bit_Index   <= 0; 
        r_SM_Main	  <= s_IDLE;
	end
	else begin
        case (r_SM_Main )
            s_IDLE: begin
                r_Rx_DV       <= 1'b0;
                r_Clock_Count <= 0;
                r_Bit_Index   <= 0;
                if (r_Rx_Data == 1'b0)          // Start bit detected
                    r_SM_Main <= s_RX_START_BIT;
                  else
                    r_SM_Main <= s_IDLE;
            end
             
            // Check middle of start bit to make sure it's still low
            s_RX_START_BIT : begin
                  if (r_Clock_Count ==  (clks_per_bit- 1'b1)/2) begin
                      if (r_Rx_Data == 1'b0) begin
                          r_Clock_Count <= 0;  // reset counter, found the middle
                          r_SM_Main     <= s_RX_DATA_BITS;
                        end
                      else
                        r_SM_Main <= s_IDLE;
                  end
                  else begin
                      r_Clock_Count <= r_Clock_Count + 1'b1;
                      r_SM_Main     <= s_RX_START_BIT;
                  end
              end // case: s_RX_START_BIT
             
             
            // Wait CLKS_PER_BIT-1 clock cycles to sample serial data
            s_RX_DATA_BITS : begin
                if (r_Clock_Count < clks_per_bit - 1'b1) begin
                  r_Clock_Count <= r_Clock_Count + 1'b1;
                  r_SM_Main     <= s_RX_DATA_BITS;
                end
                else begin
                    r_Clock_Count          <= 0;
                    r_Rx_Byte[r_Bit_Index] <= r_Rx_Data;
                     
                    // Check if we have received all bits
                    if (r_Bit_Index < 7) begin
                        r_Bit_Index <= r_Bit_Index + 1'b1;
                        r_SM_Main   <= s_RX_DATA_BITS;
                    end
                    else begin
                        r_Bit_Index <= 7;
                        r_SM_Main   <= s_RX_STOP_BIT;
                    end
                end
            end // case: s_RX_DATA_BITS
        
        
            // Receive Stop bit.  Stop bit = 1
            s_RX_STOP_BIT : begin
                // Wait CLKS_PER_BIT-1 clock cycles for Stop bit to finish
                if (r_Clock_Count < clks_per_bit - 1'b1) begin
                    r_Clock_Count <= r_Clock_Count + 1'b1;
                    r_SM_Main     <= s_RX_STOP_BIT;
                end
                else begin
                    //if (!i_Uart_Fifo_Full) 
					r_Rx_DV       <= 1'b1;
                    r_Clock_Count <= 0;
                    r_SM_Main     <= s_CLEANUP;
                end
            end // case: s_RX_STOP_BIT
          
             
            // Stay here 1 clock
            s_CLEANUP : begin
                r_SM_Main <= s_IDLE;
                r_Rx_DV   <= 1'b0;
            end
             
            default :
                r_SM_Main <= s_IDLE;
           
        endcase
	end
end   
 

reg count_begin;
reg line_idle_status;
reg [31:0] pulse_cnt;

`define BAUD_0_PULSE            10000000
always@(posedge i_Clock or negedge i_rst_n)
begin
    if (!i_rst_n) begin
	    pulse_cnt <= 8'd0;
		line_idle_status <= 1'b0;
	end
	else begin
        if (sig_risingedge == 1'b1) begin
		    count_begin <= 1'b1;	
	    end
		
		if (sig_fallingedge == 1'b1) begin
		    count_begin <= 1'b0;
		end
	    		
		if (count_begin) begin
		    if (pulse_cnt < `BAUD_0_PULSE) 
		       pulse_cnt <= pulse_cnt + 1'd1;
		end
		else begin
		    pulse_cnt <= 32'd0;
		end
		
		if (pulse_cnt > clks_per_bit << 5) begin
		    line_idle_status <= `YES;
			tp <= 1'b1;
		end
		else begin
		    line_idle_status <= `NO;
			tp <= 1'b0;
		end
	end	
end

   
endmodule // uart_rx