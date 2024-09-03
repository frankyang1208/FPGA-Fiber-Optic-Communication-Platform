module transmitter_test(
            output reg tx,
            input clk
            );  
           
reg[87:0] head = 88'h55557cd215d85555000000; 

initial
begin
   tx = 0;
end

always @(negedge clk)  
begin
        tx <=  head[87];
        head <= {head[86:0],head[87]};
end

endmodule                     