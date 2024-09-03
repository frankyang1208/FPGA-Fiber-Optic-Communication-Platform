module spi_master
(
    input               clk, 
    input               rst_n, 
    //input               en,
    input               fifo_rdy,
    input               fifo_wr_full,
    input        [63:0] data_in,
    output  reg  [63:0] data_out,
    output  reg         tx_done,
    output  reg         rx_done,
    
    output reg          fifo_wr_req,
    output reg          fifo_rd_req,

    input               spi_miso,
    output  reg         spi_sck,
    output  reg         spi_cs,
    output  reg         spi_mosi
);

reg [7:0]   bit_state; 
reg [63:0]  data_in_tmp;

reg [2:0]   state;

always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
        begin
            bit_state <=  8'd0;
            spi_cs    <=  1'b1;
            spi_sck   <=  1'b0;
            spi_mosi  <=  1'b0;
            tx_done   <=  1'b0;
            rx_done   <=  1'b0;
            data_out  <=  64'b0;
            data_in_tmp <= 64'b0;
            state     <=  0;
            fifo_wr_req  <= 0;
            fifo_rd_req  <= 0;
        end 
    else //if(en) 
        begin
            case (state)
            0:
                begin
                    if (fifo_rdy)
                    begin
                        fifo_rd_req <= 1;
                        state       <= 1;
                    end
                end
            1:
                begin
                    fifo_rd_req <= 0;
                    spi_cs      <= 1'b0;  // set spi_cs low
                    data_in_tmp <= data_in;
                    state       <= 2;
                    bit_state   <= 0;
                end
            2: 
                begin
                    case(bit_state)   
                    8'd1,   8'd3,   8'd5,   8'd7,   8'd9,   8'd11,  8'd13,  8'd15,  8'd17,  8'd19,
                    8'd21,  8'd23,  8'd25,  8'd27,  8'd29,  8'd31,  8'd33,  8'd35,  8'd37,  8'd39,
                    8'd41,  8'd43,  8'd45,  8'd47,  8'd49,  8'd51,  8'd53,  8'd55,  8'd57,  8'd59, 
                    8'd61,  8'd63,  8'd65,  8'd67,  8'd69,  8'd71,  8'd73,  8'd75,  8'd77,  8'd79,
                    8'd81,  8'd83,  8'd85,  8'd87,  8'd89,  8'd91,  8'd93,  8'd95,  8'd97,  8'd99,
                    8'd101, 8'd103, 8'd105, 8'd107, 8'd109, 8'd111, 8'd113, 8'd115, 8'd117, 8'd119,
                    8'd121, 8'd123, 8'd125, 8'd127:
                        begin
                            spi_sck   <=  1'b1;
                            bit_state  <=  bit_state + 1'b1;
                            data_out[63:0]   <= {data_out[62:0],spi_miso};
                            if (bit_state == 8'd127)
                            begin
                                bit_state <= 0;
                                state     <= 3;
                                rx_done   <=  1'b1;
                                if (data_out[63:0] != 64'h4a4a_4a4a_4a4a_4a4a && !fifo_wr_full)
                                begin
                                    fifo_wr_req <= 1;
                                end
                            end
                        end
                    8'd0,   8'd2,   8'd4,   8'd6,   8'd8,   8'd10,  8'd12,  8'd14,  8'd16,  8'd18,
                    8'd20,  8'd22,  8'd24,  8'd26,  8'd28,  8'd30,  8'd32,  8'd34,  8'd36,  8'd38,
                    8'd40,  8'd42,  8'd44,  8'd46,  8'd48,  8'd50,  8'd52,  8'd54,  8'd56,  8'd58, 
                    8'd60,  8'd62,  8'd64,  8'd66,  8'd68,  8'd70,  8'd72,  8'd74,  8'd76,  8'd78,
                    8'd80,  8'd82,  8'd84,  8'd86,  8'd88,  8'd90,  8'd92,  8'd94,  8'd96,  8'd98,
                    8'd100, 8'd102, 8'd104, 8'd106, 8'd108, 8'd110, 8'd112, 8'd114, 8'd116, 8'd118,
                    8'd120, 8'd122, 8'd124, 8'd126: 
                        begin
                            spi_mosi  <=  data_in_tmp[63];
                            data_in_tmp[63:0] <= {data_in_tmp[62:0], 1'b0};
                            spi_sck   <=  1'b0;
                            if (bit_state == 0) 
                            begin
                                tx_done <=  1'b0;
                                rx_done <=  1'b0;
                            end
                            if (bit_state == 126) 
                            begin
                                tx_done <=  1'b1;
                            end
                            bit_state <=  bit_state + 1'b1;
                        end
                    default:bit_state <=  8'd0;   
                    endcase
                end
            3:
                begin
                    spi_cs    <=  1'b1; 
                    bit_state <= 0;
                    state     <=  0;
                    fifo_wr_req <= 0;
                end
            endcase 
        end
        /***
    else
        begin
            bit_state <=  8'd0;
            tx_done   <=  1'b0;
            rx_done   <=  1'b0;
            spi_cs    <=  1'b1;
            spi_sck   <=  1'b0;
            spi_mosi  <=  1'b0;
            data_out  <=  64'd0;
            fifo_wr_req <= 0;
            fifo_rd_req <= 0;
        end 
        ****/     
end

endmodule