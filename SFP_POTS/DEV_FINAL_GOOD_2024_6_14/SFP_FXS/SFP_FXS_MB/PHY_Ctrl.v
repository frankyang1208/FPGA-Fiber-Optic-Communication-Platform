//                    MDIO Packet Format (Clause 45)
//Bit  0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10|11|12|13|14|15|16|17| ... 31|
//32   0   1 |   OP  |    PA5            |  RA5           | TA  |  DATA(16bits)


//                    MDIO Packet Format (Clause 45)
//Bit  0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10|11|12|13|14|15|16|17| ... 31|
//32   0   0 |   OP  |    PA5            |  DEVICE_TYPE   | TA  | ADDRESS/DATA


//PRE_32
//The first field in the MDIO header is the Preamble. During the preamble, the MAC sends 32 bits, all '1', on the MDIO line.

//ST: The Start field consists of 2 bits
//Clause 22:  "01";  Clause 45 "00"

//OP(clause 22): 
//                "01" -- write
//                "10" -- read
//OP(clause 45):  "00" -- Address;  
//                "01" -- Write;
//                "11" -- Read
//                "10" -- Read + address

//PA5: 5 bits, PHY address.

//DEVICE TYPE
//  00000   Reserved;
//  00001   PMD/PMA
//  00010   WIS
//  00011   PCS
//  00100   PHY XS
//  00101   DTE XS


//RA5: The Register Address field indicates the register to be written to or read from. It is 5 bits long.

//TA: The turn-around field is 2 bits long. When data is being written to the PHY, the MAC writes '10' to the MDIO line. When data is being read, the MAC releases the MDIO line.

//D16: 16 bits, data. This can be sent by either the SME or the PHY, depending on the value of the OP field.

//Z Tristate MDIO  


module phy_ctrl(
    input                         clk_i,// <= 2.5MHz
    input                         rst_i,
    
    //management signals
    input                [4:0]    phy_addr_i,
    input                [4:0]    reg_addr_i,
    input                         wr_en_i,
    input                         rd_en_i,
    input                [15:0]   din_i,
    output    reg        [15:0]   dout_o,
    
    //PHY signals
    output                        phy_nrst_o,
    inout                         mdio_io,
    output                        mdc_o
    );
    
    wire mdc_n; 
	 
    assign mdc_o = clk_i;
    assign mdc_n = ~clk_i;
    assign phy_nrst_o = ~rst_i;
    
    reg                 mdo_en;
    reg                 mdo;
    assign mdio_io = mdo_en ? mdo : 1'bz;
    
    reg     [6:0]       bit_cnt;
    wire    [3:0]       byte_sel;
    reg     [7:0]       current_byte;
    reg                 op_is_write;
    
    assign byte_sel[0] = (bit_cnt == 32);
    assign byte_sel[1] = (bit_cnt == 40);
    assign byte_sel[2] = (bit_cnt == 48);
    assign byte_sel[3] = (bit_cnt == 56);
    
    always @(posedge mdc_n, posedge rst_i)
        if (rst_i)
            current_byte <= 0;
        else
            if (byte_sel)//current byte's value must be maintained
                case (byte_sel)
                    4'b0001: current_byte <= {1'b0, 1'b1, ~op_is_write, op_is_write, phy_addr_i[4:1]};
                    4'b0010: current_byte <= {phy_addr_i[0],reg_addr_i[4:0],1'b1,1'b0};
                    4'b0100: current_byte <= din_i[15:8];
                    4'b1000: current_byte <= din_i[7:0];
                endcase
    
    always@(posedge mdc_n, posedge rst_i)
        if (rst_i)
            begin
                bit_cnt <= 0;
                op_is_write <= 0;
                mdo_en <= 1;
            end
        else
            case (bit_cnt)
                0:
                    if (wr_en_i | rd_en_i)
                        begin
                            bit_cnt <= 1;
                            mdo_en <= 1;
                            op_is_write <= wr_en_i;
                        end
                47:
                    begin
                        mdo_en <= op_is_write;
                        bit_cnt <= 48;
                    end
                65:
                    begin
                        mdo_en <= 1;
                        bit_cnt <= 0;
                    end
                default:
                    bit_cnt <= bit_cnt + 1'b1;
            endcase
            
    always @(posedge mdc_n, posedge rst_i)
        if (rst_i)
            begin
                mdo <= 1;
                dout_o <= 0;
            end
        else
            if (1 <= bit_cnt && bit_cnt <= 32)//preamble
                mdo <= 1;
            else if (33 <= bit_cnt && bit_cnt <= 40)
                mdo <= current_byte[40 - bit_cnt];
            else if (41 <= bit_cnt && bit_cnt <= 48)
                mdo <= current_byte[48 - bit_cnt];
            else if (49 <= bit_cnt && bit_cnt <= 56)
                if (op_is_write)
                    mdo <= current_byte[56 - bit_cnt];
                else
                    dout_o[64 - bit_cnt] <= mdio_io;
            else if (57 <= bit_cnt && bit_cnt <= 64)
                if (op_is_write)
                    mdo <= current_byte[64 - bit_cnt];
                else
                    dout_o[64 - bit_cnt] <= mdio_io;
        
endmodule