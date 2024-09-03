module spi_debug
(
    input               clk,    
    input               rst_n, 
    output reg          tx_en,
    output reg   [63:0] data_out,
    output reg   [63:0] data_test, 
    
    input [63:0]        data_in,
    input               rx_done,
    input               tx_done 
);

reg[3:0] state;
reg[7:0] cnt;

always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
        begin
            data_out  <=  64'd0;
            tx_en     <=  0;
            state     <=  0;
            cnt       <=  0;
        end 
    else 
        begin
           if (rx_done)
              data_test <= data_in; 
           
           case (state)
           0:
             begin  
               state <= 1;
               tx_en <= 0;
             end
           1:
             begin  
               tx_en <= 1;
               data_out  <=  64'h5555_5567_553c_55a5;
               state <= 2;
             end
           2:
             begin
                 if (tx_done)
                 begin
                    state <= 3;
                    cnt   <= 0;
                    tx_en <= 0;
                 end             
             end
           3:
             begin
                if (cnt < 30)
                   cnt <= cnt + 1'b1;
                else 
                   begin
                      cnt   <= 0;
                      state <= 0;
                   end   
             end
           endcase
       end
end

endmodule