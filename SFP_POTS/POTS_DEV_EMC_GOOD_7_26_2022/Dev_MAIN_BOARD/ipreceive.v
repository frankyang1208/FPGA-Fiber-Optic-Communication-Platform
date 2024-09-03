`timescale 1ns / 1ps
`define board_input  0
`define board_output 1
`define board_adc    2
`define board_dac    3
`define board_4wire  4
`define board_fxs    5
`define board_fxo    6

`define CRC_WIDTH         32
`define INPUT_DATA_WIDTH  8

/****************************************/
//      gmii udp data receive           //
/****************************************/
module ipreceive(
            input              clk,                   //rx clk, 
            input      [7:0]   datain,                //data from DDIO[7..0]
            input              rx_dv,
            input              rx_err,
            
            input      [3:0]   board,
            input              fifo_full,
            
            output reg [63:0]  data_app,                  //udp rx app data
            output reg [7:0]   io_data,                  //udp rx app data
            
            output reg         fifo_wr_req,            //udp data is valid 
            //output reg         req_pots,
            //output reg         req_wire,
            //output reg         req_dac,
            output reg [3:0]   sender,
            output reg [7:0]   rxdata,                 //receive data
            output reg         headdone,           
            output reg         test 
);

reg [7:0] total_count;
reg [175:0] rx_app_data;
reg       goodudpframe;
reg [`CRC_WIDTH-1:0] crc;
reg [7:0]   count_55;
reg [3:0]   rx_state;
reg [7:0]   pre_sn;



parameter idle          = 4'd0,
          six_55        = 4'd1,
          spd_d5        = 4'd2,
          get_app_data  = 4'd3,
          rx_IP_Protocol= 4'd4,
          rx_IP_layer   = 4'd5,
          rx_UDP_layer  = 4'd6,
          rx_data       = 4'd7,
          rx_finish     = 4'd8;


initial
begin
    data_app = 64'b0;
    rx_app_data = 176'b0;
    fifo_wr_req = 0;
    //req_pots = 0;
    //req_wire = 0;
    //req_dac = 0;
    test = 0;
    total_count = 0;
    goodudpframe = 0;
    headdone = 0;
    count_55 = 8'h0;
    rx_state = 0;
    pre_sn = 8'b0;
end

//udp receiver
always@(posedge clk)
begin
  //if (rx_dv)
  begin 
     case (rx_state)
     idle:
         begin  
            test <= 0;
            if (datain[7:0] == 8'h55 && rx_dv)
            begin
                rx_state <= six_55;
                count_55 <= 0;
            end
            else 
            begin
                //headdone <= 0;
            end
        end
     six_55:
        begin
            if (datain[7:0] == 8'h55 && rx_dv) 
            begin
                if (count_55 == 5) 
                  begin
                      rx_state <= spd_d5;
                      headdone <= 0;
                  end
                else
                  count_55 <= count_55 + 1'b1;
            end
            else
                rx_state <= idle;
        end
     spd_d5:
        begin
            if(datain[7:0] == 8'hD5 && rx_dv) 
            begin
                rx_state <= get_app_data;
                headdone <= 1;
                total_count <= 0;
                goodudpframe = 1;
            end
            else 
            begin
                rx_state <= idle;
                headdone <= 0;
            end
        end
     get_app_data:
         begin
            case (total_count)
            0:
                if (datain[7:0] != 8'hff)
                   goodudpframe = 0;   
            1:
                if (datain[7:0] != 8'hff)
                   goodudpframe = 0;
            2:
                if (datain[7:0] != 8'hff)
                   goodudpframe = 0;   
            3:
                if (datain[7:0] != 8'hff)
                   goodudpframe = 0;
            4:
                if (datain[7:0] != 8'hff)
                   goodudpframe = 0;   
            5:
                if (datain[7:0] != 8'hff)
                   goodudpframe = 0;                                      
            6:
                if (datain[7:0] != 8'h00)
                   goodudpframe = 0;   
            7:
                if (datain[7:0] != 8'h0a)
                   goodudpframe = 0;
            8:
                if (datain[7:0] != 8'h35)
                   goodudpframe = 0;   
            9:
                if (datain[7:0] != 8'h01)
                   goodudpframe = 0;
            10:
                if (datain[7:0] != 8'hFE)
                   goodudpframe = 0;   
            11:
                if (datain[7:0] != 8'hC0)
                   goodudpframe = 0;
            12:
                if (datain[7:0] != 8'h08)
                   goodudpframe = 0;
            13:
                if (datain[7:0] != 8'h00)
                   goodudpframe = 0; 
            26:
                if (datain[7:0] != 8'hC0)
                   goodudpframe = 0;             
            27:
                if (datain[7:0] != 8'hA8)
                   goodudpframe = 0;             
            28:
                if (datain[7:0] != 8'h01)
                   goodudpframe = 0;             
            29:
                if (datain[7:0] != 8'hFE)
                   goodudpframe = 0;             
            30:
                if (datain[7:0] != 8'hC0)
                   goodudpframe = 0;             
            31:
                if (datain[7:0] != 8'hA8)
                   goodudpframe = 0;             
            32:
                if (datain[7:0] != 8'h01)
                   goodudpframe = 0;
            33:
                if (datain[7:0] != 8'hA9)
                   goodudpframe = 0;
            34:
                if (datain[7:0] != 8'h1F)
                   goodudpframe = 0;
            35:
                if (datain[7:0] != 8'h90)
                   goodudpframe = 0;
            36:
                if (datain[7:0] != 8'h1F)
                   goodudpframe = 0;
            37:
                if (datain[7:0] != 8'h90)
                   goodudpframe = 0; 
            42,43,44,45,46, 47,48,49,50,51, 52,53,54,55,56, 57,58,59,60,61, 62,63: 
                begin
                    rx_app_data <= {rx_app_data[167:0], datain[7:0]}; 
                    headdone <= 0;
                    test <= goodudpframe;  
                end
                
            64:
                begin
                    if (datain[7:0] != {~crc[24], ~crc[25], ~crc[26], ~crc[27], ~crc[28], ~crc[29], ~crc[30], ~crc[31]}) 
                      goodudpframe <= 0;
                end
            
            65:
                begin
                    if (datain[7:0] != {~crc[16], ~crc[17], ~crc[18], ~crc[19],~crc[20], ~crc[21], ~crc[22], ~crc[23]}) 
                      goodudpframe <= 0;
                end
            66:
                begin
                    if (datain[7:0] != {~crc[8], ~crc[9], ~crc[10], ~crc[11],~crc[12], ~crc[13], ~crc[14], ~crc[15]}) 
                        goodudpframe <= 0;
                end
            67:
                begin
                    if (datain[7:0] != {~crc[0], ~crc[1], ~crc[2], ~crc[3], ~crc[4], ~crc[5], ~crc[6], ~crc[7]}) 
                        goodudpframe <= 0;
                    total_count <= 68;
                end
            68:
                begin  
                    test <= goodudpframe;
                    if (goodudpframe) 
                    begin
                        sender <= rx_app_data[3:0];
                        if (rx_app_data[3:0] == `board_4wire)
                            begin
                                if (pre_sn != rx_app_data[87:80] && !fifo_full) 
                                begin
                                    data_app[63:0] <= {rx_app_data[127:88], 24'b0};
                                    fifo_wr_req  <= 1;
                                    pre_sn <= rx_app_data[87:80];
                                end
                            end
                        else if (rx_app_data[3:0] == `board_fxo || rx_app_data[3:0] == `board_fxs) 
                            begin
                                if (pre_sn != rx_app_data[135:128] && !fifo_full) 
                                begin
                                    data_app[63:0] <= {rx_app_data[175:136], 24'b0};
                                    fifo_wr_req  <= 1;
                                    pre_sn <= rx_app_data[135:128];
                                end                       
                            end
                        else if (rx_app_data[3:0] == `board_input)
                            begin
                                io_data <= rx_app_data[15:8];
                                fifo_wr_req  <= 0;
                            end    
                        else if (rx_app_data[3:0] == `board_adc) 
                            begin   
                                data_app[63:0] <= rx_app_data[79:16];
                                fifo_wr_req  <= 1;
                            end
                        else 
                           fifo_wr_req  <= 0; 
                    end
                    else 
                        fifo_wr_req  <= 0;
                end               
            endcase
         
         
            if (total_count == 37)  
            begin
                rxdata <= datain[7:0];
            end
                  
            if (total_count > 68) 
            begin
                rx_state <= idle; 
                total_count <= 0;
                fifo_wr_req  <= 0;
            end
            else 
            begin
                if (rx_dv)
                   total_count <= total_count + 1'b1;
            end 
            
            if (total_count == 0)
                crc = crc_data(datain[7:0], 32'hffff_ffff);
            else if (total_count > 0 && total_count < 64)
            begin 
                crc = crc_data(datain[7:0], crc);
            end
         end    
       
     default:
         begin
            rx_state <= idle; 
            total_count = 0;
         end
     endcase
   end
end 

//This one is correct
function [`CRC_WIDTH-1:0] crc_data;
    input [`INPUT_DATA_WIDTH-1:0] data_in;
    input [`CRC_WIDTH-1:0] crc;
    reg [7:0] Data;
    begin
        Data= {data_in[0],data_in[1],data_in[2],data_in[3],data_in[4],data_in[5],data_in[6],data_in[7]};
        crc_data[0] = crc[24] ^ crc[30] ^ Data[0] ^ Data[6];
        crc_data[1] = crc[24] ^ crc[25] ^ crc[30] ^ crc[31] ^ Data[0] ^ Data[1] ^ Data[6] ^ Data[7];
        crc_data[2] = crc[24] ^ crc[25] ^ crc[26] ^ crc[30] ^ crc[31] ^ Data[0] ^ Data[1] ^ Data[2] ^ Data[6] ^ Data[7];
        crc_data[3] = crc[25] ^ crc[26] ^ crc[27] ^ crc[31] ^ Data[1] ^ Data[2] ^ Data[3] ^ Data[7];
        crc_data[4] = crc[24] ^ crc[26] ^ crc[27] ^ crc[28] ^ crc[30] ^ Data[0] ^ Data[2] ^ Data[3] ^ Data[4] ^ Data[6];
        crc_data[5] = crc[24] ^ crc[25] ^ crc[27] ^ crc[28] ^ crc[29] ^ crc[30] ^ crc[31] ^ Data[0] ^ Data[1] ^ Data[3] ^ Data[4] ^ Data[5] ^ Data[6] ^ Data[7];
        crc_data[6] = crc[25] ^ crc[26] ^ crc[28] ^ crc[29] ^ crc[30] ^ crc[31] ^ Data[1] ^ Data[2] ^ Data[4] ^ Data[5] ^ Data[6] ^ Data[7];
        crc_data[7] = crc[24] ^ crc[26] ^ crc[27] ^ crc[29] ^ crc[31] ^ Data[0] ^ Data[2] ^ Data[3] ^ Data[5] ^ Data[7];
        crc_data[8] = crc[0] ^ crc[24] ^ crc[25] ^ crc[27] ^ crc[28] ^ Data[0] ^ Data[1] ^ Data[3] ^ Data[4];
        crc_data[9] = crc[1] ^ crc[25] ^ crc[26] ^ crc[28] ^ crc[29] ^ Data[1] ^ Data[2] ^ Data[4] ^ Data[5];
        crc_data[10] = crc[2] ^ crc[24] ^ crc[26] ^ crc[27] ^ crc[29] ^ Data[0] ^ Data[2] ^ Data[3] ^ Data[5];
        crc_data[11] = crc[3] ^ crc[24] ^ crc[25] ^ crc[27] ^ crc[28] ^ Data[0] ^ Data[1] ^ Data[3] ^ Data[4];
        crc_data[12] = crc[4] ^ crc[24] ^ crc[25] ^ crc[26] ^ crc[28] ^ crc[29] ^ crc[30] ^ Data[0] ^ Data[1] ^ Data[2] ^ Data[4] ^ Data[5] ^ Data[6];
        crc_data[13] = crc[5] ^ crc[25] ^ crc[26] ^ crc[27] ^ crc[29] ^ crc[30] ^ crc[31] ^ Data[1] ^ Data[2] ^ Data[3] ^ Data[5] ^ Data[6] ^ Data[7];
        crc_data[14] = crc[6] ^ crc[26] ^ crc[27] ^ crc[28] ^ crc[30] ^ crc[31] ^ Data[2] ^ Data[3] ^ Data[4] ^ Data[6] ^ Data[7];
        crc_data[15] =  crc[7] ^ crc[27] ^ crc[28] ^ crc[29] ^ crc[31] ^ Data[3] ^ Data[4] ^ Data[5] ^ Data[7];
        crc_data[16] = crc[8] ^ crc[24] ^ crc[28] ^ crc[29] ^ Data[0] ^ Data[4] ^ Data[5];
        crc_data[17] = crc[9] ^ crc[25] ^ crc[29] ^ crc[30] ^ Data[1] ^ Data[5] ^ Data[6];
        crc_data[18] = crc[10] ^ crc[26] ^ crc[30] ^ crc[31] ^ Data[2] ^ Data[6] ^ Data[7];
        crc_data[19] = crc[11] ^ crc[27] ^ crc[31] ^ Data[3] ^ Data[7];
        crc_data[20] = crc[12] ^ crc[28] ^ Data[4];
        crc_data[21] = crc[13] ^ crc[29] ^ Data[5];
        crc_data[22] = crc[14] ^ crc[24] ^ Data[0];
        crc_data[23] = crc[15] ^ crc[24] ^ crc[25] ^ crc[30] ^ Data[0] ^ Data[1] ^ Data[6];
        crc_data[24] = crc[16] ^ crc[25] ^ crc[26] ^ crc[31] ^ Data[1] ^ Data[2] ^ Data[7];
        crc_data[25] = crc[17] ^ crc[26] ^ crc[27] ^ Data[2] ^ Data[3];
        crc_data[26] = crc[18] ^ crc[24] ^ crc[27] ^ crc[28] ^ crc[30] ^ Data[0] ^ Data[3] ^ Data[4] ^ Data[6];
        crc_data[27] = crc[19] ^ crc[25] ^ crc[28] ^ crc[29] ^ crc[31] ^ Data[1] ^ Data[4] ^ Data[5] ^ Data[7];
        crc_data[28] = crc[20] ^ crc[26] ^ crc[29] ^ crc[30] ^ Data[2] ^ Data[5] ^ Data[6];
        crc_data[29] = crc[21] ^ crc[27] ^ crc[30] ^ crc[31] ^ Data[3] ^ Data[6] ^ Data[7];
        crc_data[30] = crc[22] ^ crc[28] ^ crc[31] ^ Data[4] ^ Data[7];
        crc_data[31] = crc[23] ^ crc[29] ^ Data[5];
    end
endfunction

  
endmodule
