module recover_serial_data_test( 
             output  rx232,
			 output  rx485,
			 output reg req,
			 output   tp,
			 
			 input rst_n,
			 input master,
			 input rd_clk,    
			 input wr_clk,
			 input [143:0] appdata,
			 input valid
             ); 
           
reg[7:0]  count;
reg[31:0] data_232;
reg[31:0] data_485;
reg active_232;
reg active_485;
reg rx232t, rx485t;
reg firsttime; 

reg [7:0] wr_state;
reg [2:0] rd_state;

localparam 
    check_data        = 3'd0,
	get_data          = 3'd1,
	wait_wr_done      = 3'd3;

localparam 
    write_0           =  8'd0,
    write_1           =  8'd1,
	write_2           =  8'd2,
	write_3           =  8'd3,
	write_4           =  8'd4,
	write_5           =  8'd5,
	write_6           =  8'd6,
	write_7           =  8'd7,
	write_8           =  8'd8,
	write_9           = 8'd9,
	write_10           = 8'd10,
	write_11           = 8'd11,
	write_12           = 8'd12,
	write_13           = 8'd13,
	write_14           = 8'd14,
	write_15           = 8'd15,
	write_16           = 8'd16,
	write_17           = 8'd17,
	write_18           = 8'd18,
	write_19           = 8'd19,
	write_20           = 8'd20,
	write_21           = 8'd21,
	write_22           = 8'd22,
	write_23           = 8'd23,
	write_24           = 8'd24,
	write_25           = 8'd25,
	write_26           = 8'd26,
	write_27           = 8'd27,
	write_28           = 8'd28,
	write_29           = 8'd29,
	write_30           = 8'd30,
	write_31           = 8'd31;
	                     
assign rx232 = rx232t;   
assign rx485 = rx485t;
assign tp = write_done;

reg [31:0] data_232_tmp;
reg [31:0] data_485_tmp;

always @(posedge rd_clk or negedge rst_n)  
begin
    if (!rst_n) begin
		rd_state <= check_data;
		data_232_tmp[31:0] <= 32'h0;
		data_485_tmp[31:0] <= 32'h0;
		//data_rdy <= 1'b0;
	end
	else begin
	    case (rd_state) 
		check_data: begin
		    if (valid && write_done) begin
			    req <= 1'b1;
				rd_state <= get_data;
			end
			else 
			    req <= 1'b0;
		end
		
		get_data: begin
		    req   <= 1'b0;
            data_232_tmp[31:0] <= appdata[143:112];
			active_232 <= appdata[111];
			data_485_tmp[31:0] <= appdata[110:79];
			active_485 <= appdata[78];
			rd_state <= wait_wr_done;
			//count <= 0;
			//data_rdy <= 1'b1;
		end
		
		wait_wr_done: begin
			//if (count < 5) 
		    //   count <= count + 1'b1;
			//else 
			//   rd_state <= check_data;
			if (write_done == 1'b0) 
			    rd_state <= check_data;
		end
		endcase
	end
end

reg write_done;

always @(posedge wr_clk or negedge rst_n)  
begin
    if (!rst_n) begin
	    rx232t <= 1'b1;
		rx485t <= 1'b1;
		//active_232 <= 0;
		//active_485 <= 0;
	    //req   <= 1'b0;
		wr_state <= write_0;
		write_done = 1'b0;
	end
	else begin
	    case (wr_state)
		write_0: begin
		    data_232 <= data_232_tmp;
			data_485 <= data_485_tmp;
		    write_done <= 1'b0;
		    rx232t  <= data_232_tmp[31];
			rx485t  <= data_485_tmp[31];
			wr_state <= write_1;
		end
		
		write_1: begin
		    rx232t  <= data_232[30];
			rx485t  <= data_485[30];
			wr_state <= write_2;
		end
		
		write_2: begin
		    rx232t  <= data_232[29];
			rx485t  <= data_485[29];
     	    wr_state <= write_3;
		end
		
		
		write_3: begin
		    rx232t  <= data_232[28];
			rx485t  <= data_485[28];
			wr_state <= write_4;
		end
		
		write_4: begin
		    rx232t  <= data_232[27];
			rx485t  <= data_485[27];
			wr_state <= write_5;
		end
		
		write_5: begin
		    rx232t  <= data_232[26];
			rx485t  <= data_485[26];
			wr_state <= write_6;
		end
		
		write_6: begin
		    rx232t  <= data_232[25];
			rx485t  <= data_485[25];
			wr_state <= write_7;
		end
		
		write_7: begin
		    rx232t  <= data_232[24];
			rx485t  <= data_485[24];
			wr_state <= write_8;
		end
		
		write_8: begin
		    rx232t  <= data_232[23];
			rx485t  <= data_485[23];
			wr_state <= write_9;
		end
		
		write_9: begin
		    rx232t  <= data_232[22];
			rx485t  <= data_485[22];
			wr_state <= write_10;
		end
		
		write_10: begin
		    rx232t  <= data_232[21];
			rx485t  <= data_485[21];
			wr_state <= write_11;
		end
		
		write_11: begin
		    rx232t  <= data_232[20];
			rx485t  <= data_485[20];
			wr_state <= write_12;
		end
		
		write_12: begin
		    rx232t  <= data_232[19];
			rx485t  <= data_485[19];
			wr_state <= write_13;
		end
		
		write_13: begin
		    rx232t  <= data_232[18];
			rx485t  <= data_485[18];
		    wr_state <= write_14;
				
		end
		
		write_14: begin
		    rx232t  <= data_232[17];
			rx485t  <= data_485[17];
			wr_state <= write_15;
		end
		
		write_15: begin
		    rx232t  <= data_232[16];
			rx485t  <= data_485[16];
			wr_state <= write_16;
		end
		
		write_16: begin
		    rx232t  <= data_232[15];
			rx485t  <= data_485[15];
			wr_state <= write_17;
		end
		
		write_17: begin
		    rx232t  <= data_232[14];
			rx485t  <= data_485[14];
			wr_state <= write_18;
		end
		
		write_18: begin
		    rx232t  <= data_232[13];
			rx485t  <= data_485[13];
			wr_state <= write_19;
		end
		
		write_19: begin
		    rx232t  <= data_232[12];
			rx485t  <= data_485[12];
			wr_state <= write_20;
		end
		
		write_20: begin
		    rx232t  <= data_232[11];
			rx485t  <= data_485[11];
			wr_state <= write_21;
		end
		
		write_21: begin
		    rx232t  <= data_232[10];
			rx485t  <= data_485[10];
			wr_state <= write_22;
		end
		
		write_22: begin
		    rx232t  <= data_232[9];
			rx485t  <= data_485[9];
			wr_state <= write_23;
		end
		
		write_23: begin
		    rx232t  <= data_232[8];
			rx485t  <= data_485[8];
			wr_state <= write_24;
		end
		
		write_24: begin
		    rx232t  <= data_232[7];
			rx485t  <= data_485[7];
			wr_state <= write_25;
		end
		
		write_25: begin
		    rx232t  <= data_232[6];
			rx485t  <= data_485[6];
			wr_state <= write_26;
		end
		
		write_26: begin
		    rx232t  <= data_232[5];
			rx485t  <= data_485[5];
			wr_state <= write_27;
		end
		
		write_27: begin
		    rx232t  <= data_232[4];
			rx485t  <= data_485[4];
			wr_state <= write_28;
		end
		
		write_28: begin
		    rx232t  <= data_232[3];
			rx485t  <= data_485[3];
			wr_state <= write_29;
		end
		
		write_29: begin
		    rx232t  <= data_232[2];
			rx485t  <= data_485[2];
			wr_state <= write_30;
		end
		
		write_30: begin
		    rx232t  <= data_232[1];
			rx485t  <= data_485[1];
			wr_state <= write_31;
			write_done <= 1'b1;
		end
		
		write_31: begin
		    rx232t  <= data_232[0];
			rx485t  <= data_485[0];
			wr_state <= write_0;
		end
		
	    endcase
	end	
end
/***
always @(*)  
begin
    if (master == 0) begin

        if (active_232 && !active_485) 
	    begin
	        rx232 = rx232t;  
	    	rx485 = rx232t;
	    end
	    else if (active_485 && !active_232) 
	    begin
	        rx232 = rx485t;
	    	rx485 = rx485t;
	    end
	    else if (active_232 && active_485) 
	    begin
	        rx232 = rx232t;
	    	rx485 = rx485t;
	    end
	    else begin
	        rx232 = 1'b1; 
            rx485 = 1'b1; 
	    end
		

		rx232 = rx232t;  
	    rx485 = rx232t;
    end
    else begin
        rx232 = 1'b1; 
        rx485 = 1'b1;    
	end
end
***/


endmodule                     

