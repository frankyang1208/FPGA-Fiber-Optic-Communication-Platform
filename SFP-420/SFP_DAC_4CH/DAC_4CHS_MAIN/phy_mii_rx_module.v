`timescale 1ns / 1ps
//`define HALF_LOW  0
//`define HALF_HIGH 1

module phy_mii_rx_module(
input                 rxclk_i,
input                 rxdv,
input       [3:0]     rxd,

output reg            wreq,
output reg            headdone,
output reg  [7:0]     data
);

parameter RX_FIVE_5           = 4'd0,
          RX_ONE_D            = 4'd1,
          HALF_LOW            = 4'd2,
          HALF_HIGH           = 4'd3;
          
     

reg [3:0] rxstate;
reg       cnt;
reg [7:0] count_55;
reg [15:0] total_count;

reg [3:0] tdata;
wire rxclk_n;

initial
begin
    cnt      = 0;
    wreq    = 0;
    data     = 0;
    headdone = 0;
    count_55 = 0;
    rxstate  = 0;
    total_count = 0;
end

assign rxclk_n = ~rxclk_i;
     
always @(posedge rxclk_n)
//always @(negedge rxclk_i)
//if (rxdv)
begin
         case (rxstate)
             RX_FIVE_5:
                begin
                    total_count = 0;
                    if (rxd == 4'h5 && rxdv)
                    begin
                        headdone = 0;
                        count_55 = count_55 + 1'b1;
                        if (count_55 > 11) rxstate <= RX_ONE_D;
                    end
                end
             RX_ONE_D:
                begin
                    if (rxd == 4'hd && rxdv)
                    begin
                        rxstate <= HALF_LOW;
                        headdone = 1;
                        count_55 = 0;
                    end
                    else 
                    begin
                        rxstate <= RX_FIVE_5;
                        headdone <= 0;
                    end
                end
            HALF_LOW:
                begin
                    tdata[3:0]  <= rxd; 
                    wreq <= 0; 
                    rxstate <= HALF_HIGH;                
                end
            HALF_HIGH:
                begin
                    wreq <= 1; 
                    data[7:0] <= {rxd, tdata}; 
                    
                    total_count = total_count + 1;
                    if  (total_count == 67) 
                    begin
                         rxstate <= RX_FIVE_5; 
                         count_55 = 0;
                         total_count = 0;
                         headdone = 0;
                    end
                    else 
                         rxstate <= HALF_LOW;           
                end    
            default:
                begin
                    data[7:0] <= 8'b0; 
                    wreq     <= 0;
                    headdone  <= 0;
                    rxstate   <= RX_FIVE_5;                
                end        
             
         endcase
end
/****
else 
begin
    rxstate <= RX_FIVE_5;
    headdone  <= 0;
end
****/

endmodule