module spi_master(
            output reg cs,
            output reg mosi,
			output wire sclk,
			input rst_n,
            input clk,
            input [63:0] data
            );  
           
reg[47:0] head = 48'h5555_5555_5555;  //The data will be sent out

reg[15:0] cnt;
reg start;


//assign sclk = (start) ? clk : 1'b1; 

initial
begin
   cnt = 0;
   //count = 0;
   mosi = 0;
   start = 0;
   cs <= 1;
end

//SPI mode 0 (CPOL =0; CPHA=0)
//assign sclk = (start) ? clk : 1'b0;
//always @(negedge clk or negedge rst_n) 
assign sclk = (start) ? clk : 1'b0;
always @(negedge clk or negedge rst_n)   //negedge will be SPI mode 0 (CPOL =0; CPHA=0)
begin
    if (!rst_n)
    begin
	   // tx_state <= tx_start;
		mosi <= 0;
		start <= 0;
		cnt <= 0;
		cs <= 1;
    end
    else begin
	    if (cnt < 48) begin 
		    start <= 1;   
			cs <= 0;
            mosi <=  head[47];
            head <= {head[46:0],head[47]};
            cnt <= cnt + 1'b1;					
        end
		else begin
		    if (cnt>200) 
			    cnt <= 0;
		    cnt <= cnt + 1'b1;
			start <= 0; 
			mosi <= 0;
			cs <= 1;
		end
	end
end
		
		
/****		
//SPI mode 1 (CPOL =0; CPHA=1)
assign sclk = (start) ? clk : 1'b0;
always @(posedge clk or negedge rst_n)  		
begin
    if (!rst_n)
    begin
	    tx_state <= tx_start;
		mosi <= 0;
		start <= 0;
		cnt <= 0;
    end
    else begin
	    if (cnt < 48) begin 
		    start <= 1;   
            mosi <=  head[47];
            head <= {head[46:0],head[47]};
            cnt <= cnt + 1'b1;					
        end
		else begin
		    if (cnt>200) 
			    cnt <= 0;
		    cnt <= cnt + 1'b1;
			start <= 0; 
			mosi <= 0;
		end
	end
end

//SPI mode 2 (CPOL =1; CPHA=0)
assign sclk = (start) ? clk : 1'b1;
always @(posedge clk or negedge rst_n) 
begin
    if (!rst_n)
    begin
	    tx_state <= tx_start;
		mosi <= 0;
		start <= 0;
		cnt <= 0;
    end
    else begin
	    if (cnt < 48) begin 
		    start <= 1;   
            mosi <=  head[47];
            head <= {head[46:0],head[47]};
            cnt <= cnt + 1'b1;					
        end
		else begin
		    if (cnt>200) 
			    cnt <= 0;
		    cnt <= cnt + 1'b1;
			start <= 0; 
			mosi <= 0;
		end
	end
end

//SPI mode 3 (CPOL =1; CPHA=1)
assign sclk = (start) ? clk : 1'b1;
always @(negedge clk or negedge rst_n)  
begin
    if (!rst_n)
    begin
	    tx_state <= tx_start;
		mosi <= 0;
		start <= 0;
		cnt <= 0;
    end
    else begin
	    if (cnt < 48) begin 
		    start <= 1;   
            mosi <=  head[47];
            head <= {head[46:0],head[47]};
            cnt <= cnt + 1'b1;					
        end
		else begin
		    if (cnt>200) 
			    cnt <= 0;
		    cnt <= cnt + 1'b1;
			start <= 0; 
			mosi <= 0;
		end
	end
end

****/

endmodule                     