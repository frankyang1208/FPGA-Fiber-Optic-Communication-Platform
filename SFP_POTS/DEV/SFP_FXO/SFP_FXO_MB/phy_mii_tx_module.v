`timescale 1ns / 1ps
module phy_mii_tx_module(
     input                     txclk_i,
     output                    txen_o,
     output                    txer_o,
     output reg    [3:0]       txd_o,
 
     input         [3:0]       tx_din_i,
     input                     tx_en_i
     );
     
assign txer_o = 0; //required!

reg cnt;

initial
begin
    cnt = 0; 
end

assign txen_o = tx_en_i;

always @(posedge txclk_i)
         case(cnt)
            0: txd_o <= tx_din_i[7:4]; 
            1: txd_o <= tx_din_i[3:0]; 
        endcase

 endmodule