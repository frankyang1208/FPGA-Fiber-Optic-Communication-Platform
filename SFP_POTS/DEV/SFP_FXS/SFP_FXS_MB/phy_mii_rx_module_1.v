`timescale 1ns / 1ps
`define HALF_LOW  0
`define HALF_HIGH 1

module phy_mii_rx_module_1(
input                 rxclk_i,
input                 rxdv,
input       [3:0]     rxd,

output reg            wreq,
output reg            headdone,
output reg            conn,
output reg  [7:0]     data
);

parameter RX_FIVE_5           = 4'd0,
          RX_ONE_D            = 4'd1;

reg [3:0] rxstate;
reg       cnt;
reg [3:0] count_55;

reg [3:0] tdata;
reg [15:0] wait_cnt;

initial
begin
    cnt      = 0;
    wreq    = 0;
    data     = 0;
    headdone = 0;
    count_55 = 0;
    rxstate  = 0;
    wait_cnt = 0;
end

//assign rxclk_n = ~rxclk_i;
     
//always @(posedge rxclk_i)
always @(negedge rxclk_i)
if (rxdv)
begin
     if (!headdone)
     begin
         cnt   <= 0;
         wreq <= 0;
         data  <= 8'h0;
         case (rxstate)
             RX_FIVE_5:
                begin
                    if (rxd == 4'h5)
                    begin
                        count_55 <= count_55 + 1'b1;
                        if (count_55 > 11) rxstate <= RX_ONE_D;
                    end
                end
             RX_ONE_D:
                begin
                    if (rxd == 4'hd)
                    begin
                        rxstate <= RX_FIVE_5;
                        headdone <= 1;
                        wait_cnt <= 0;
                        conn <= 1;
                    end
                    else 
                    begin
                        rxstate <= RX_FIVE_5;
                        headdone <= 0;
                    end
                end
         endcase
     end
     else 
     begin
         case(cnt)
             `HALF_LOW: 
                begin 
                    tdata[3:0]  <= rxd; 
                    cnt <= 1;
                    wreq <= 0; 
                end
             `HALF_HIGH: 
                begin 
                    cnt <= 0; 
                    wreq <= 1; 
                    data[7:0] <= {rxd, tdata};
                end
             default: 
                begin 
                    data[7:0] <= 8'b0; 
                    wreq      <= 0;
                    headdone  <= 0;
                    rxstate   <= RX_FIVE_5;
                end
         endcase
     end
end
else 
  begin
      headdone <= 0;
      wreq    <= 0;
      rxstate  <= RX_FIVE_5;
      if (wait_cnt < 16'd3500)
      begin
          wait_cnt <= wait_cnt + 1'b1;
      end
      else 
          conn <= 0;
  end

endmodule