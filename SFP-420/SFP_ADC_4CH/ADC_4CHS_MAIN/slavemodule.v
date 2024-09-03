//从机接收mosi的数据   在上升沿的时候采样数据
module slavemodule(rst_n,sck,cs,rx_en,mosi,rx_data, rx_done, tx_en,tx_data,miso,tx_done);
    input rst_n;
    input sck;
    input cs;
    input mosi;
    input rx_en;
    output reg [7:0] rx_data;
    output reg rx_done;
    
    input tx_en;
    input [7:0] tx_data;
    output reg miso; 
    output reg tx_done;
    
//reg[7:0] rx_data  = 8'd0;
reg[3:0] rx_state = 4'd0;
reg[3:0] tx_state = 4'd0;

parameter d7_state = 4'd0;
parameter d6_state = 4'd1;
parameter d5_state = 4'd2;
parameter d4_state = 4'd3;
parameter d3_state = 4'd4;
parameter d2_state = 4'd5;
parameter d1_state = 4'd6;
parameter d0_state = 4'd7;

always@(posedge sck or negedge rst_n)
begin
    if(rst_n)
    begin
        tx_state  <=  4'd0;
        rx_state  <=  4'd0;
        miso      <=  1'b0;
        tx_done   <=  1'b0;
        rx_done   <=  1'b0;
        rx_data   <=  8'd0;
    end 
    else if(rx_en) 
        begin
            if(cs == 0 && sck == 1)  //cs is high, not valid   rx_data <= 8'b0000_0000;
            begin
                case(rx_state)
                d7_state:
                    begin 
                        rx_data[7] <= mosi; 
                        rx_state<= d6_state;
                    end
                d6_state:
                    begin 
                        rx_data[6] <= mosi; 
                        rx_state<= d5_state;
                    end
                d5_state:
                    begin 
                        rx_data[5] <= mosi; 
                        rx_state<= d4_state;
                    end
                d4_state:
                    begin 
                        rx_data[4] <= mosi; 
                        rx_state<= d3_state;
                    end
                d3_state:
                    begin 
                        rx_data[3] <= mosi; 
                        rx_state<= d2_state;
                    end
                d2_state:
                    begin 
                        rx_data[2] <= mosi; 
                        rx_state<= d1_state;
                    end   
                d1_state:
                    begin 
                        rx_data[1] <= mosi; 
                        rx_state<= d0_state;
                    end
                d0_state:
                    begin 
                        rx_data[0] <= mosi; 
                        rx_state<= d7_state;
                        rx_done   <=  1'b1;
                    end          
                default:
                    begin
                        rx_state<= d7_state;
                    end                                  
                endcase
            end  //if(cs == 0 && sck == 1)
            else 
                begin
                    rx_data <= 8'b0000_0000;
                    rx_state<= d7_state;
                    rx_done   <=  1'b0;
                end
        end //  if (rx_en)
    else if (tx_en)
        begin
            if(cs == 0 && sck == 1)   
            begin
                case(tx_state)
                d7_state: 
                    begin 
                        miso <= tx_data[7];
                        tx_state<= d6_state;
                    end
                d6_state:
                    begin 
                        miso <= tx_data[6];
                        tx_state<= d5_state;
                    end
                d5_state:
                    begin 
                        miso <= tx_data[5];
                        tx_state<= d4_state;
                    end
                d4_state:
                    begin 
                        miso <= tx_data[4];
                        tx_state<= d3_state;
                    end
                d3_state:
                    begin 
                        miso <= tx_data[3];
                        tx_state<= d2_state;
                    end
                d2_state:
                    begin 
                        miso <= tx_data[2];
                        tx_state<= d1_state;
                    end   
                d1_state:
                    begin 
                        miso <= tx_data[1];
                        tx_state<= d0_state;
                    end
                d0_state:
                    begin 
                        miso <= tx_data[0];
                        tx_state<= d7_state;
                        tx_done   <=  1'b1;
                    end          
                default:
                    begin
                        x_state<= d7_state;
                    end                                  
                endcase
            end //if(cs == 0 && sck == 1)  
        end //if (tx_en)
    else 
        begin
            tx_state<= d7_state;
            tx_done   <=  1'b0; 
            miso <= 0; 
        end
end
endmodule
