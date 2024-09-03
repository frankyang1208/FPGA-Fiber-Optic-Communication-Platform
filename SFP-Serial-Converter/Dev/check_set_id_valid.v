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
  
module check_set_id_valid 
(
 input             i_conn,
 input             i_set,
 input  [7:0]      i_id_data,
				   
 output reg [7:0]  o_id,
 output reg        o_valid,
 output reg        tp
 );
 
initial
begin
    o_id = 8'hff;
	o_valid = 1'b0;
end
 
always @(*)
begin
	if (!conn) begin
	    o_id = 8'hff;
	    o_valid = 1'b0;
	end
	else begin
	    if (i_set) begin
		    o_id = i_id_data;
	        o_valid = 1'b1;
		end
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