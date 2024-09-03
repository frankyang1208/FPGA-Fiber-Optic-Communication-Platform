`timescale 1ns / 1ps
/******************************************************************************************************************************/
//      UART TX Module, the input signal wrsign the the triggle of sending, the sending clock is 16 times of the real baud rate
/*******************************************************************************************************************************/

module uartrx(
          input                 clk,       //sampling clock, it is 16 times of the real baud rate
          input                 rx,        //uart signal incoming
		  input                 val,
		  input    [7:0]        rate,
		  
		  
          output   reg[7:0]     dataout,   //the received frame data 
          output   reg          wreq,		  
          //output   reg       dataerror, // the rx data was wrong
          output   reg       frameerror // the rx frame was wrong
  );

reg [7:0] cnt;
reg       receive;
//reg [7:0] dataout;

reg count_begin;
reg [7:0] pulse_cnt;
reg [9:0] rx_total_bytes;
reg [4:0] rate_num;

reg [2:0] sig_r;

always @(posedge clk)
begin
  sig_r <= {sig_r[1:0], rx};    //Tx data from differential line(RX485 chips)
end 

wire sig_fallingedge = (sig_r[2:1]==2'b10);  
wire sig_risingedge  = (sig_r[2:1]==2'b01);

localparam 
    FS_CHECK_LINE    = 2'b00,
    FS_CHECK_RX_DONE = 2'b01,
	FS_WRITE_FIFO    = 2'b10,
	FS_WRITE_RATE    = 2'b11;
	
reg [1:0] state;

initial
begin
    count_begin = 1'b0;
	state = FS_CHECK_LINE;
	rx_total_bytes = 10'd0;
	wreq = 1'b0;
end

always @(val, rate)
begin
    if (val) 
	    rate_num[4:0] = rate[4:0];
    else 
        rate_num[4:0] = 18;
end

always@(posedge clk)
begin
    if (count_begin) begin
	    pulse_cnt <= pulse_cnt + 1'b1;
	end	
	else begin
	    pulse_cnt <= 8'd0;
	end
end		

always@(posedge clk)
begin
    case (state) 
	    FS_CHECK_LINE: begin
	        if (sig_fallingedge && val) begin
	    		state <= FS_CHECK_RX_DONE;
	    	end
	    	rx_total_bytes <= 10'd0;
			//wreq <= 1'b0;
	    end
	    
	    FS_CHECK_RX_DONE: begin
	    	if (cnt == 8'd152) begin// one frame already was received
	            rx_total_bytes <= rx_total_bytes + 1'b1;
            end
	    	
            if (sig_risingedge) begin
	    	    count_begin <= 1'b1;
	    		state <= FS_CHECK_RX_DONE;
	    	end
            else if (sig_fallingedge) begin
	    	    count_begin <= 1'b0;
	    	end
	        
            if (pulse_cnt > 8'd20) begin
                state <= FS_WRITE_FIFO;			
	        end
	    end
	    
	    FS_WRITE_FIFO: begin
	        //wreq <= 1'b1;
	    	state <= FS_CHECK_LINE;
	    end
	    
	    default: begin
	        state <= FS_CHECK_LINE;
	    end
	endcase
end

always@(posedge clk)
begin	
   if (sig_fallingedge) begin// && (~idle)) // checked the falling edge and the line is idle, start the receiving process
       receive <= 1'b1;
   end
   else if (cnt == 8'd160) begin// one frame already was received
       receive <= 1'b0;
   end

end


always@(posedge clk)
begin
    if (receive == 1'b1)
    begin
        case (cnt)
        8'd0:   
            begin
                //idle  <= 1'b1;
                cnt  <= cnt + 1'b1;
            end
            
        8'd24:  //the 1st bit  
            begin
                //idle  <= 1'b1;
                dataout[0] <= rx;
                //presult <= paritymode ^ rx;
                cnt  <= cnt + 1'b1;
            end
            
        8'd40:  // the 2nd bit 
            begin   
                //idle  <= 1'b1;
                dataout[1] <= rx;
                //presult <= presult ^ rx;
                cnt  <= cnt + 1'b1;
            end 
              
        8'd56:  // the 3rd bit  
            begin  
                //idle  <= 1'b1;
                dataout[2] <= rx;
                //presult <= presult ^ rx;
                cnt  <= cnt + 1'b1;
            end

        8'd72:  // the 4th bit 
            begin   
                //idle  <= 1'b1;
                dataout[3] <= rx;
                //presult <= presult ^ rx;
                cnt  <= cnt + 1'b1;
            end
            
        8'd88:  // the 5th bit    
            begin
                //idle  <= 1'b1;
                dataout[4] <= rx;
                //presult <= presult ^ rx;
                cnt  <= cnt + 1'b1;
            end
            
        8'd104:  // the 6th bit    
            begin
                //idle  <= 1'b1;
                dataout[5] <= rx;
                //presult <= presult ^ rx;
                cnt  <= cnt + 1'b1;
            end
            
        8'd120:  // the 7th bit 
            begin   
                //idle  <= 1'b1;
                dataout[6] <= rx;
                //presult <= presult ^ rx;
                cnt  <= cnt + 1'b1;
            end

        8'd136:  // the 8th bit 
            begin   
                //idle  <= 1'b1;
                dataout[7] <= rx;
                //presult <= presult ^ rx;
                cnt  <= cnt + 1'b1;
            end

        //8'd152:  // the parity bit 
        //    begin   
        //        if (presult == rx)
        //           dataerror <= 0;
        //        else 
        //           dataerror <= 1;
        //        idle <= 1'b1;
        //        cnt  <= cnt + 1'b1;
        //    end

        8'd152:  // the stop bit 
            begin   
                //idle <= 1'b1;
                cnt  <= cnt + 1'b1; 
                if (1'b1 == rx)
                    frameerror <= 0;
                else 
                    frameerror <= 1; 
				wreq <= 1'b1;	
            end            

        default:
            begin
                cnt  <= cnt + 1'b1; 
				wreq <= 1'b0;
            end
        endcase
    end
    else 
    begin
        cnt <= 8'b0;
        //idle <= 1'b0;
    end
end
endmodule