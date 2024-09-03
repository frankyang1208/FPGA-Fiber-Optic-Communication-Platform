module spi_master
(
    input               clk, 
    input               rst_n, 
    //input               rx_en,
    input               en,
    input        [39:0] data_in,
    output  reg  [39:0] data_out,
    output  reg         tx_done,
    output  reg         rx_done,
    
    // 四线标准spi信号定义
    input               spi_miso,
    output  reg         spi_sck,
    output  reg         spi_cs,
    output  reg         spi_mosi      
);

reg [6:0]   bit_state; 

reg [2:0]   state;

always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
        begin
            bit_state  <=  7'd0;
            spi_cs    <=  1'b1;
            spi_sck   <=  1'b0;
            spi_mosi  <=  1'b0;
            tx_done   <=  1'b0;
            rx_done   <=  1'b0;
            data_out  <=  40'b0;
            state     <=  0;
        end 
    else if(en) 
        begin
            case (state)
            0:
              begin
                spi_cs    <=  1'b0;  // set spi_cs low
                state     <=  1;
                bit_state <= 0;
              end
           
            1: 
              begin
                  case(bit_state)   
                    7'd1,  7'd3,  7'd5,  7'd7,  7'd9,  7'd11, 7'd13, 7'd15, 7'd17, 7'd19,
                    7'd21, 7'd23, 7'd25, 7'd27, 7'd29, 7'd31, 7'd33, 7'd35, 7'd37, 7'd39,
                    7'd41, 7'd43, 7'd45, 7'd47, 7'd49, 7'd51, 7'd53, 7'd55, 7'd57, 7'd59, 
                    7'd61, 7'd63, 7'd65, 7'd67, 7'd69, 7'd71, 7'd73, 7'd75, 7'd77, 7'd79:
                        begin
                            spi_sck   <=  1'b1;
                            bit_state  <=  bit_state + 1'b1;
                            data_out[39:0]   <= {data_out[38:0],spi_miso};
                            if (bit_state == 7'd79)
                            begin
                                bit_state <= 0;
                                state    <= 2;
                                rx_done   <=  1'b1;
                            end
                        end
                    7'd0:    // bit 39
                        begin
                            spi_mosi  <=  data_in[39];
                            spi_sck   <=  1'b0;
                            bit_state  <=  bit_state + 1'b1;
                            tx_done   <=  1'b0;
                            rx_done   <=  1'b0;
                        end
                    7'd2:    // bit 38
                        begin
                            spi_mosi  <=  data_in[38];
                            spi_sck   <=  1'b0 ;
                            bit_state  <=  bit_state + 1'b1;
                        end
                    7'd4:    // bit 37
                        begin
                            spi_mosi  <=  data_in[37];
                            spi_sck   <=  1'b0;
                            bit_state  <=  bit_state + 1'b1;
                        end 
                    7'd6:    // bit 36
                        begin
                            spi_mosi  <=  data_in[36];
                            spi_sck   <=  1'b0;
                            bit_state  <=  bit_state + 1'b1;
                        end 
                    7'd8:    // bit 35
                        begin
                            spi_mosi  <=  data_in[35];
                            spi_sck   <=  1'b0;
                            bit_state  <=  bit_state + 1'b1;
                        end                            
                    7'd10:    // bit 34
                        begin
                            spi_mosi  <=  data_in[34];
                            spi_sck   <=  1'b0;
                            bit_state  <=  bit_state + 1'b1;
                        end 
                    7'd12:    // bit 33
                        begin
                            spi_mosi  <=  data_in[33];
                            spi_sck   <=  1'b0;
                            bit_state  <=  bit_state + 1'b1;
                        end 
                    7'd14:    // bit 32
                        begin
                            spi_mosi  <=  data_in[32];
                            spi_sck   <=  1'b0;
                            bit_state  <=  bit_state + 1'b1;
                        end
                    7'd16:    // bit 31
                        begin
                            spi_mosi  <=  data_in[31];
                            spi_sck   <=  1'b0;
                            bit_state  <=  bit_state + 1'b1;
                        end
                    7'd18:    // bit 30
                        begin
                            spi_mosi  <=  data_in[30];
                            spi_sck   <=  1'b0;
                            bit_state  <=  bit_state + 1'b1;
                        end
                    7'd20:    // bit 29
                        begin
                            spi_mosi  <=  data_in[29];
                            spi_sck   <=  1'b0;
                            bit_state  <=  bit_state + 1'b1;
                        end
                    7'd22:    // bit 28
                        begin
                            spi_mosi  <=  data_in[28];
                            spi_sck   <=  1'b0;
                            bit_state  <=  bit_state + 1'b1;
                        end
                    7'd24:    // bit 27
                        begin
                            spi_mosi  <=  data_in[27];
                            spi_sck   <=  1'b0;
                            bit_state  <=  bit_state + 1'b1;
                        end
                    7'd26:    // bit 26
                        begin
                            spi_mosi  <=  data_in[26];
                            spi_sck   <=  1'b0;
                            bit_state  <=  bit_state + 1'b1;
                        end
                    7'd28:    // bit 25
                        begin
                            spi_mosi  <=  data_in[25];
                            spi_sck   <=  1'b0;
                            bit_state  <=  bit_state + 1'b1;
                        end
                    7'd30:    // bit 24
                        begin
                            spi_mosi  <=  data_in[24];
                            spi_sck   <=  1'b0;
                            bit_state  <=  bit_state + 1'b1;
                        end
                    7'd32:    // bit 23
                        begin
                            spi_mosi  <=  data_in[23];
                            spi_sck   <=  1'b0;
                            bit_state  <=  bit_state + 1'b1;
                            tx_done   <=  1'b0;
                        end
                    7'd34:    // bit 22
                        begin
                            spi_mosi  <=  data_in[22];
                            spi_sck   <=  1'b0;
                            bit_state  <=  bit_state + 1'b1;
                        end
                    7'd36:    // bit 21
                        begin
                            spi_mosi  <=  data_in[21];
                            spi_sck   <=  1'b0;
                            bit_state  <=  bit_state + 1'b1;
                        end
                    7'd38:    // bit 20
                        begin
                            spi_mosi  <=  data_in[20];
                            spi_sck   <=  1'b0;
                            bit_state  <=  bit_state + 1'b1;
                        end
                    7'd40:    // bit 19
                        begin
                            spi_mosi  <=  data_in[19];
                            spi_sck   <=  1'b0;
                            bit_state  <=  bit_state + 1'b1;
                        end
                    7'd42:    // bit 18
                        begin
                            spi_mosi  <=  data_in[18];
                            spi_sck   <=  1'b0;
                            bit_state  <=  bit_state + 1'b1;
                        end
                    7'd44:    // bit 17
                        begin
                            spi_mosi  <=  data_in[17];
                            spi_sck   <=  1'b0;
                            bit_state  <=  bit_state + 1'b1;
                        end
                    7'd46:    // bit 16
                        begin
                            spi_mosi  <=  data_in[16];
                            spi_sck   <=  1'b0;
                            bit_state  <=  bit_state + 1'b1;
                        end
                    7'd48:    // bit 15
                        begin
                            spi_mosi  <=  data_in[15];
                            spi_sck   <=  1'b0;
                            bit_state  <=  bit_state + 1'b1;
                        end
                    7'd50:    // bit 14
                        begin
                            spi_mosi  <=  data_in[14];
                            spi_sck   <=  1'b0;
                            bit_state  <=  bit_state + 1'b1;
                        end
                    7'd52:    // bit 13
                        begin
                            spi_mosi  <=  data_in[13];
                            spi_sck   <=  1'b0;
                            bit_state  <=  bit_state + 1'b1;
                        end
                    7'd54:    // bit 12
                        begin
                            spi_mosi  <=  data_in[12];
                            spi_sck   <=  1'b0;
                            bit_state  <=  bit_state + 1'b1;
                        end
                    7'd56:    // bit 11
                        begin
                            spi_mosi  <=  data_in[11];
                            spi_sck   <=  1'b0;
                            bit_state  <=  bit_state + 1'b1;
                        end
                    7'd58:    // bit 10
                        begin
                            spi_mosi  <=  data_in[10];
                            spi_sck   <=  1'b0;
                            bit_state  <=  bit_state + 1'b1;
                        end
                    7'd60:    // bit 9
                        begin
                            spi_mosi  <=  data_in[9];
                            spi_sck   <=  1'b0;
                            bit_state  <=  bit_state + 1'b1;
                        end
                    7'd62:    // bit 8
                        begin
                            spi_mosi  <=  data_in[8];
                            spi_sck   <=  1'b0;
                            bit_state  <=  bit_state + 1'b1;
                        end
                    7'd64:    // bit 7
                        begin
                            spi_mosi  <=  data_in[7];
                            spi_sck   <=  1'b0;
                            bit_state  <=  bit_state + 1'b1;
                        end
                    7'd66:    // bit 6
                        begin
                            spi_mosi  <=  data_in[6];
                            spi_sck   <=  1'b0;
                            bit_state  <=  bit_state + 1'b1;
                        end
                    7'd68:    // bit 5
                        begin
                            spi_mosi  <=  data_in[5];
                            spi_sck   <=  1'b0;
                            bit_state  <=  bit_state + 1'b1;
                        end
                    7'd70:    // bit 4
                        begin
                            spi_mosi  <=  data_in[4];
                            spi_sck   <=  1'b0;
                            bit_state  <=  bit_state + 1'b1;
                        end
                    7'd72:    // bit 3
                        begin
                            spi_mosi  <=  data_in[3];
                            spi_sck   <=  1'b0;
                            bit_state  <=  bit_state + 1'b1;
                        end
                    7'd74:    // bit 2
                        begin
                            spi_mosi  <=  data_in[2];
                            spi_sck   <=  1'b0;
                            bit_state  <=  bit_state + 1'b1;
                        end
                    7'd76:    // bit 1
                        begin
                            spi_mosi  <=  data_in[1];
                            spi_sck   <=  1'b0;
                            bit_state  <=  bit_state + 1'b1;
                        end
                    7'd78:    // bit 0
                        begin
                            spi_mosi  <=  data_in[0];
                            spi_sck   <=  1'b0;
                            bit_state  <=  bit_state + 1'b1;
                            tx_done   <=  1'b1;
                        end                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                
                    default:bit_state  <=  7'd0;   
                  endcase
             end
            2:
            begin
                spi_cs   <=  1'b1; 
                bit_state <= 0;
                state    <=  0;
            end
            endcase 
        end
    else
        begin
            bit_state  <=  7'd0;
            tx_done   <=  1'b0;
            rx_done   <=  1'b0;
            spi_cs    <=  1'b1;
            spi_sck   <=  1'b0;
            spi_mosi  <=  1'b0;
            data_out  <=  8'd0;
        end      
end

endmodule