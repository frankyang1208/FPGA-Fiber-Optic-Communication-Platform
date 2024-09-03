`timescale 1ns / 1ps

`define IDLE_PULSE  160_000_000
`define DELAY_10MS  1_000_000
`define DELAY_1MS   100_000   

module check_line_idle( 
             input             rst_n,
			 input             clk,
			 
			 input             i_serial,
			 input             i_delay_min,
			 output reg        o_idle
             ); 
			 
           
localparam 
    FS_IDLE             = 2'b00,
	FS_READ_SIGNAL      = 2'b01;	


// sync tx232 to the FPGA clock using a 3-bits shift register
reg [2:0] serial_r;

wire sig_fallingedge = (serial_r[2:1]==2'b10);  // to detect sig falling edges
wire sig_risingedge  = (serial_r[2:1]==2'b01);  // to detect sig rising edges

always @(posedge clk or negedge rst_n)
begin
    if (!rst_n) begin 
        serial_r <= 3'b0;
    end	
    else begin	 
        serial_r <= {serial_r[1:0], i_serial};
	end
end 


reg start_cnt;
//Get clks_per_bit from FIFO
always @(posedge clk or negedge rst_n)
begin
    if (!rst_n) begin
		start_cnt <= 0;
    end
	else begin
        if (sig_risingedge || i_serial == 1) begin
		    start_cnt <= 1;
		end
		else if (sig_fallingedge || i_serial == 0) begin
		    start_cnt <= 0;
		end
	end
end

reg [31:0] idle_clks_cnt;
always @(posedge clk or negedge rst_n)
begin
    if (!rst_n) begin
		idle_clks_cnt <= 32'h0;
    end
	else begin
		if (start_cnt) begin
		    if (idle_clks_cnt < `IDLE_PULSE) begin
		        idle_clks_cnt <= idle_clks_cnt + 1'b1;
			end
			else begin
			    idle_clks_cnt <= `IDLE_PULSE;
			end
		end
		else begin
		    idle_clks_cnt <= 32'h0;
		end
	end
end


always @(posedge clk or negedge rst_n)
begin
    if (!rst_n) begin
		o_idle <= 1;
    end
	else begin
	    if (i_delay_min) begin //default : 10ms
	        if (idle_clks_cnt > `DELAY_10MS) begin
                o_idle <= 1;
            end	
            else begin
                o_idle <= 0;
            end
		end
		else begin   //default: 1ms
		    if (idle_clks_cnt > `DELAY_1MS) begin
                o_idle <= 1;
            end	
            else begin
                o_idle <= 0;
            end
		end
	end
end


endmodule                     

