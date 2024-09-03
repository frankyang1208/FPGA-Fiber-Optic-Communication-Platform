`timescale 1ns / 1ps
/******************************************************************************************************************************/
//      UART Test Module
/*******************************************************************************************************************************/
module uarttest(
          input              clk,       //sampling clock, it is 16 times of the real baud rate
          output   reg[7:0]  dataout,     
          output   reg       wrsig
 );

reg [7:0] cnt;


always@(posedge clk)
begin	
   if (cnt == 8'd254)
   begin
       //dataout <= dataout + 1'b1;
       dataout <= 8'ha5;
       wrsig   <= 1'b1;
       cnt <= 8'b0;
   end
   else 
   begin
       wrsig <= 1'b0;
       cnt  <= cnt + 1'b1;
   end
end

endmodule