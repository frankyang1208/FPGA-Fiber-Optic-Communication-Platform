`timescale 1ns / 1ps

module connection_status(
input                 rxclk_i,
input                 rxdv,
output reg            conn
);

reg [15:0] wait_cnt;

initial
begin
    wait_cnt = 0;
end

    
always @(negedge rxclk_i)
begin
    //wait_cnt <= wait_cnt + 1'b1;
	if (wait_cnt < 16'd16000)
	    wait_cnt <= wait_cnt + 1'b1;
    if (rxdv)
    begin
        wait_cnt <= 0;
    end
end


always @(negedge rxclk_i)
begin
    if (wait_cnt < 16'd15000)
    begin
        conn <= 1;
    end
	else 
	    conn <= 0;
end

endmodule