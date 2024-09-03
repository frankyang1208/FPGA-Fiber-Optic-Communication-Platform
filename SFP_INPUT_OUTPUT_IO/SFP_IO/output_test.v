module output_test(
   output wire [3:0] led,
   output wire [3:0] relay
);


assign led   = 4'b1000; 
assign relay = 4'b1111;

endmodule