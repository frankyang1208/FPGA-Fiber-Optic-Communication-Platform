`timescale 1ns / 1ps

`define board_input  0
`define board_output 1
`define board_adc    2
`define board_dac    3
`define board_4wire  4
`define board_fxs    5
`define board_fxo    6



module receiver(
	    output reg  headdone,
		output reg  ready,
        output reg[175:0] eth,
		output reg tp,
		input rst_n,
        input rx,
	    input clk,
		input full
		);
           
             
reg[7:0] cnt;
reg[31:0] q;
reg[7:0]  sn_pots;
reg receivingmsg;


reg[15:0] crc;
integer i,k;
reg feedback;
reg [15:0] crc_tmp;
reg[7:0] data_in;
reg[39:0] data_rx;

initial
begin
   cnt = 0;
   headdone = 0;
   ready = 0;
   tp <= 0;
   receivingmsg = 0;
end



always @(posedge clk)  //recv 4 byte
begin
      q[31:0] = {q[30:0],rx};
end

always @(posedge clk) 
begin
    if (q == 32'h7cd215d8) begin 
	    headdone = 1'b1;
	end
	else 
	if (receivingmsg == 1'b0)
	    headdone = 1'b0;
end

always @(posedge clk or negedge rst_n) 
begin
    if (!rst_n) begin
        cnt = 0;
    end
	else begin
	    if (q == 32'h7cd215d8) begin 
	        cnt = 31;
	    end
		cnt = cnt + 1'b1;
	end
end	


always @(posedge clk or negedge rst_n) 
begin
    if (!rst_n) begin
		receivingmsg = 1'b0;
    end
	else begin
	    if (q == 32'h7cd215d8) begin 
			receivingmsg = 1'b1;
	    end
		else if (cnt >= 90) 
		   receivingmsg = 1'b0;
	end
end	

always @(posedge clk or negedge rst_n) 
begin
    if (!rst_n) begin
	      ready <= 0;
		  tp <= 0;
    end
    else begin	
        if (!headdone) begin
	        ready <= 0;
			crc_tmp = 16'b0;
        end
        else 
        begin
	    	if (cnt >= 32 && cnt< 72) begin
                  data_rx[39:0] <= {data_rx[38:0],rx};
            end
            else if (cnt >= 72 && cnt < 88) begin
                  crc[15:0] <= {crc[14:0], rx};
            end
            else if (cnt == 88) begin
                for(k=0; k<5; k=k+1) begin
                    if (k==0)
                       data_in = data_rx[7:0];
                    else if (k==1)
                       data_in = data_rx[15:8]; 
                    else if (k==2)
                       data_in = data_rx[23:16];
	    			else if (k==3)
                       data_in = data_rx[31:24];
	    			else if (k==4)
                       data_in = data_rx[39:32];
	    			 						   
                    for(i=7; i>=0; i=i-1) begin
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
            else if (cnt == 89)begin
                if (crc_tmp == crc) begin
                     ready <= 1'b1; 
	    			 eth[175:0] <= {data_rx[39:0], sn_pots[7:0], 124'b0, 4'h5};
					 sn_pots <= sn_pots + 1'b1;
	    		end	 
                else begin
                     ready <= 1'b0;
                     eth[175:0] <= eth[175:0];					 
	    		end
            end
	    	else begin
	    	    ready <= 1'b0;
	    	end
	            
        end
	end
end    

endmodule                     

