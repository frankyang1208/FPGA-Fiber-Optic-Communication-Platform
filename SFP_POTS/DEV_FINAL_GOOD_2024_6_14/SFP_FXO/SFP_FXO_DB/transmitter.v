module transmitter(
            output reg tx,
			output wire clk_tx,
            output reg rq,
			output reg tp,
			input rst_n,
            input clk,
			input clk2m,
            input [39:0] data,
			input valid
            
            );  
           
reg[39:0] head = 40'h557cd215d8; 

reg[39:0] fifodata;
reg[39:0] senddata;


reg[23:0] crc;
reg[15:0] crc_tmp;
reg[7:0] data_in;
integer i,k;
reg feedback;


reg[15:0] cnt;
reg start;
reg data_rdy;
//reg start = 1'b0;

localparam
          REQ_DATA   = 2'b00,
          GET_DATA   = 2'b01,
		  TX_DATA   = 2'b10;

reg [1:0] tx_state;

assign clk_tx = (start) ? clk2m : 1'b0;

initial
begin
   cnt = 0;
   data_rdy = 0;
   //count = 0;
   tx = 0;
   start = 0;
end

always @(negedge clk2m or negedge rst_n)  
begin
    if (!rst_n)
    begin
	    tx_state <= REQ_DATA;
		tx <= 0;
		start <= 0;
    end
    else
    case (tx_state)
		REQ_DATA: begin
            if (valid) begin
			   rq <= 1'b1;
			   tx_state <= GET_DATA;
			end
			else begin
			   tx_state <= REQ_DATA;
			   rq <= 1'b0;
			end
			tx <= 0;
			start <= 0;
		end
		GET_DATA: begin
		    rq <= 1'b0;
			fifodata <= data[39:0];
		    tx_state <= TX_DATA;
			start <= 1;
			cnt <= 0;
		end
		TX_DATA:begin
		    if (cnt < 40)   
                begin
                tx <=  head[39];
                head <= {head[38:0],head[39]};
				crc_tmp <= 16'b0;
                cnt <= cnt + 1'b1;					
                end
            else if (cnt == 40)
                 begin
				     cnt <= cnt + 1'b1;
                     tx <= 0; 
                     
	        	     for(k=0; k<5; k=k+1)
                     begin
                         if (k==0)
                            data_in = fifodata[7:0];
                         else if (k==1)
                            data_in = fifodata[15:8]; 
                         else if (k==2)
                            data_in = fifodata[23:16];
	        		     else if (k==3)
                            data_in = fifodata[31:24]; 
                         else if (k==4)
                            data_in = fifodata[39:32];
	        
                         for(i=7; i>=0; i=i-1)
                         begin
                             feedback     = crc_tmp[15] ^ data_in[i];
                             crc_tmp[15]  = crc_tmp[14];
                             crc_tmp[14]  = crc_tmp[13];
                             crc_tmp[13]  = crc_tmp[12];
                             crc_tmp[12]  = crc_tmp[11] ^ feedback;
                             crc_tmp[11]  = crc_tmp[10];
                             crc_tmp[10]  = crc_tmp[9];
                             crc_tmp[9]   = crc_tmp[8];
                             crc_tmp[8]   = crc_tmp[7];
                             crc_tmp[7]   = crc_tmp[6];
                             crc_tmp[6]   = crc_tmp[5];
                             crc_tmp[5]   = crc_tmp[4] ^ feedback;
                             crc_tmp[4]   = crc_tmp[3];
                             crc_tmp[3]   = crc_tmp[2];
                             crc_tmp[2]   = crc_tmp[1];
                             crc_tmp[1]   = crc_tmp[0];
                             crc_tmp[0]   = feedback;
                         end
                    end
                 end
            else if (cnt >= 41 && cnt< 81)  // send out the fifodata[39:0]
                 begin
				    cnt            <= cnt + 1'b1;
                    tx             <= fifodata[39];
	        		fifodata[39:0] <= {fifodata[38:0],fifodata[39]};
					if (cnt == 80) 
					     crc <= {crc_tmp, 8'h55};
                 end
            else if (cnt>= 81 && cnt < 105)
                 begin
				   cnt <= cnt + 1'b1;
                   tx  <=  crc[23];
                   crc <= {crc[22:0],crc[23]};
                 end
			else begin
			    cnt      <= cnt + 1'b1;
			    tx_state <= REQ_DATA;
				start    <= 0;
				tx       <=0;
			end
		end
	endcase
end

/***
reg[7:0] count;  

always @(posedge clk2m or negedge rst_n)  
begin
    if (!rst_n) begin
	    rq <= 1'b0;
		data_rdy <= 0;
		count <= 0;
	end
	else begin
        if (count == 8'd0)
        begin
             if (valid) 
			    rq <= 1'b1;
        end 
        else if (count == 8'd1)
        begin
            rq <= 1'b0;
            senddata <= data;
			data_rdy <= 1;
        end 
		else begin
		    data_rdy <= 0;
		end
		count <= count +  8'd1; 
    end	
end
***/

endmodule                     