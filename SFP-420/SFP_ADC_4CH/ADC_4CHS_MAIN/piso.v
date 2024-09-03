module piso(output reg[3:0] dr,
            output reg[3:0] fsr,
	          output reg rdreq,
            
            input[31:0] data,
            input valid,
            input status,
	          input clk2m); 
           

reg[7:0] cnt=0;
reg [31:0] q = 32'b0;
reg[7:0] data0;
reg[7:0] data1;
reg[7:0] data2;
reg[7:0] data3;

always @(posedge clk2m) 
begin
    if (cnt == 8'd0)
    begin
          rdreq = 1'b1;
		 end
     else if (cnt == 8'd1)
     begin
          rdreq = 1'b0;
          q = data;
          data0[7:0] = q[7:0];
          data1[7:0] = q[15:8];
          data2[7:0] = q[23:16];
          data3[7:0] = q[31:24];
     end
     else if (cnt == 8'd2)
     begin
         fsr = 4'b1111;
     end
     else if (cnt > 8'd2  && cnt < 8'd11)
      begin   
          if (status)  
          begin
             data0[7:1]   <= data0[6:0]; 
             dr[0]    <= data0[7];
             
             data1[7:1]   <= data1[6:0]; 
             dr[1]    <= data1[7];
             
             data2[7:1]   <= data2[6:0]; 
             dr[2]    <= data2[7];
             
             data3[7:1]   <= data3[6:0]; 
             dr[3]    <= data3[7];
             fsr = 4'b0000;
          end
          else 
            begin
               dr[3:0] <= 4'bzzzz;
            end
      end
      
      cnt = cnt +  8'd1; 
end


endmodule                     
