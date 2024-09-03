`define BAUD_2M           0    
`define BAUD_1M           1
`define BAUD_921K         2
`define BAUD_460K         3 
`define BAUD_256K         4
`define BAUD_230K         5  
`define BAUD_128K         6   
`define BAUD_115K         7
`define BAUD_57K          8
`define BAUD_56K          9  
`define BAUD_38K          10  
`define BAUD_19K          11  
`define BAUD_14K          12  
`define BAUD_9600         13 
`define BAUD_4800         14 
`define BAUD_2400         15 
`define BAUD_1200         16 
`define BAUD_600          17
`define BAUD_300          18


module test_baud( 
			 output wire led,
			 
			 input valid,
			 input [4:0] rate,
			 input clk
             ); 

reg reg_led;

assign led =  reg_led;

always @(posedge clk)
begin
    if (valid) begin
	    if (rate == `BAUD_1M) begin
            reg_led <= 1'b1; 
		end
		else begin
		    reg_led <= 1'b0;
		end
	end

end
endmodule    