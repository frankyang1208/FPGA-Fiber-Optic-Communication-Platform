`timescale 1ns / 1ps
//`define HALF_LOW  0
//`define HALF_HIGH 1

module rx_rgmii_if(
input                 rxclk_i,
input                 rxdv,
input       [7:0]     rxd,

output reg            wreq,
output reg            headdone,
output reg  [7:0]     data
);

parameter RX_55           = 4'd0,
          RX_D5           = 4'd1,
          RX_DATA         = 4'd2;


reg [3:0] rxstate;
reg [7:0] count_55;

reg [3:0] tdata;
wire rxclk_n;

initial
begin
    wreq    = 0;
    data     = 0;
    headdone = 0;
    count_55 = 0;
    rxstate  = 0;
end

assign rxclk_n = ~rxclk_i;
     
always @(posedge rxclk_i)
begin
    if (rxdv)
    begin
         case (rxstate)
             RX_55:
                begin
                    if (rxd == 8'h55)
                    begin
                        headdone <= 0;
                        count_55 = count_55 + 1'b1;
                        if (count_55 > 4) rxstate <= RX_D5;
                    end
                end
             RX_D5:
                begin
                    if (rxd == 8'hD5)
                    begin
                        headdone <= 1;
                        count_55 = 0;
                        rxstate <= RX_DATA; 
                    end
                    else 
                    begin
                        rxstate <= RX_55;
                        headdone <= 0;
                    end
                end
            RX_DATA:
                begin
                    wreq <= 1; 
                    data[7:0] <= rxd; 
                    rxstate <= RX_DATA; 
                    headdone  <= 0;          
                end    
            default:
                begin 
                    data[7:0] <= 8'b0; 
                    wreq     <= 0;
                    headdone  <= 0;
                    rxstate   <= RX_55;                
                end        
             
         endcase
     end
     else 
     begin
        wreq     <= 0;
        headdone  <= 0;
        rxstate   <= RX_55;
     end
end

endmodule