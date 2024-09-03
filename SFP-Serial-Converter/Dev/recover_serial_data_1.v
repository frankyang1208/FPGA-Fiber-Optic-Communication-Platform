`timescale 1ns / 1ps

`define NORMAL_MODE       1
`define RING_MODE         0
`define MASTER       1
`define SLAVE        0


module recover_serial_data_1( 
             output reg rx232,
			 output reg req,
			 input      rst_n,
			 input      clk,    
			 input      [23:0] appdata,
			 input      empty
             ); 
           
//reg[7:0]  count;
//reg [111:0] bit_recovery;

reg [1:0] state;
//reg [7:0] bit_counter;

localparam 
    FS_START          = 2'd0,
	FS_RECOVER        = 2'd1,
	FS_DONE           = 2'd2;
	
always @(posedge clk or negedge rst_n)  
begin
    if (!rst_n) begin
		state <= FS_START;
		rx232 <= 1'b1;
	end
	else begin
	    case (state) 
		FS_START: begin
		    if (!empty) begin
			    req <= 1'b1;
				state <= FS_RECOVER;
			end
			else 
			    req <= 1'b0;
		end
		
		FS_RECOVER: begin
		    req      <= 1'b0;
		    if (appdata[23:16] == 8'h00) begin
			    rx232 <= 1'b0;
			end
			else begin
			    rx232 <= 1'b1;
			end
			state <= FS_START;
		end
        
		endcase
	end
end   
   
   
/*****   
always @(posedge clk or negedge rst_n)  
begin
    if (!rst_n) begin
		state <= FS_START;
		bit_recovery <= 112'hFFFF_FFFF_FFFF_FFFF_FFFF_FFFF_FF;
	end
	else begin
	    case (state) 
		FS_START: begin
		    if (!empty) begin
			    req <= 1'b1;
				state <= FS_RECOVER;
				bit_counter <= 0;
			end
			else 
			    req <= 1'b0;
		end
		
		FS_RECOVER: begin
		    if (bit_counter == 0) begin
			    req      <= 1'b0;
			    bit_recovery[111:0] <= {appdata[110:0], 1'b1};
			    rx232    <= appdata[111];
				bit_counter <= bit_counter + 1'b1;
			end
			else if (bit_counter > 0 && bit_counter <111) begin
			    rx232    <= bit_recovery[111];
			    bit_recovery[111:0] <= {bit_recovery[110:0], 1'b1};
				bit_counter <= bit_counter + 1'b1;
			end
			else if (bit_counter == 111) begin
			    rx232    <= bit_recovery[111];
				if (!empty) begin
					req   <= 1'b1;
					state <= FS_RECOVER;
				end
				else begin
				   req   <= 1'b0;
				   state <= FS_START;
				end
				bit_counter <= 0;
			end
		end
		
        FS_DONE: begin
		    state <= FS_START;
		end
		endcase
	end
end
****/

endmodule                     

