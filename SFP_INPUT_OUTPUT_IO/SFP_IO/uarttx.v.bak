`timescale 1ns / 1ps
/******************************************************************************************************************************/
//      UART TX Module, the input signal wrsign the the triggle of sending, the sending clock is 16 times of the real baud rate
/*******************************************************************************************************************************/

module uarttx(
				  input              clk,
          input [7:0]        datain,  //the data needed to be sent
          input              wrsig,  //sending signal, rising edge is valid    
          output   reg       idle,    // line status, high is busy, low is idle
          output   reg       tx       // the signal of sending out
	  );

reg        send;
reg        wrsigbuf, wrsigrise;
reg        presult;
reg [7:00] cnt;

parameter paritymode = 1'b0;

//check the command of tx is valid or not 
always@(posedge clk)
begin	
   wrsigbuf  <= wrsig;
   wrsigrise <= (~wrsigbuf) & wrsig;
end


always@(posedge clk)
begin	
   if (wrsigrise && (~idle)) // if the Tx command is valid and the line is idle, then begin sending
   begin
       send <= 1'b1;
   end
   else if (cnt == 8'd176) // one frame already is sent out
   begin
       send <= 1'b0;
   end
end


always@(posedge clk)
begin		
    if (send == 1'b1)
    begin
        case (cnt)
        8'd0:   //generate a start bit
            begin
                tx   <= 1'b0;
                idle <= 1'b1;
                cnt  <= cnt + 1'b1;
            end
            
        8'd16:  //the 1st bit  
            begin
                tx <= datain[0];
                presult <= datain[0] ^ paritymode;
                idle <= 1'b1;
                cnt  <= cnt + 1'b1;
            end
            
        8'd32:  // the 2nd bit 
            begin   
                tx <= datain[1];
                presult <= datain[1] ^ presult;
                idle <= 1'b1;
                cnt  <= cnt + 1'b1;        
            end 
              
        8'd48:  // the 3rd bit  
            begin  
                tx <= datain[2];
                presult <= datain[2] ^ presult;
                idle <= 1'b1;
                cnt  <= cnt + 1'b1;        
            end

        8'd64:  // the 4th bit 
            begin   
                tx <= datain[3];
                presult <= datain[3] ^ presult;
                idle <= 1'b1;
                cnt  <= cnt + 1'b1;        
            end
            
        8'd80:  // the 5th bit    
            begin
                tx <= datain[4];
                presult <= datain[4] ^ presult;
                idle <= 1'b1;
                cnt  <= cnt + 1'b1;        
            end
            
        8'd96:  // the 6th bit    
            begin
                tx <= datain[5];
                presult <= datain[5] ^ presult;
                idle <= 1'b1;
                cnt  <= cnt + 1'b1;        
            end
            
        8'd112:  // the 7th bit 
            begin   
                tx <= datain[6];
                presult <= datain[6] ^ presult;
                idle <= 1'b1;
                cnt  <= cnt + 1'b1;        
            end

        8'd128:  // the 8th bit 
            begin   
                tx <= datain[7];
                presult <= datain[7] ^ presult;
                idle <= 1'b1;
                cnt  <= cnt + 1'b1;        
            end

        8'd144:  // the parity bit 
            begin   
                tx <= presult;
                idle <= 1'b1;
                cnt  <= cnt + 1'b1;        
            end

        8'd160:  // the stop bit 
            begin   
                tx <= 1'b1;
                idle <= 1'b1;
                cnt  <= cnt + 1'b1;        
            end            

        8'd176:  // one frame already sent out 
            begin   
                tx <= 1'b1;
                idle <= 1'b0;
                cnt  <= cnt + 1'b1;      
            end 
        default:
            begin
                cnt  <= cnt + 1'b1; 
            end
        endcase
    end
    else 
    begin
        tx <= 1'b1;
        cnt <= 8'b0;
        idle <= 1'b0;
    end
end
endmodule