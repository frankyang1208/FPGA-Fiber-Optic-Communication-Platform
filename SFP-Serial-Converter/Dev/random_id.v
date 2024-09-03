module random_id(sys_clk, reset,  Ran_clk,Fin_1024_num, Fst_01_num  ); 

input  sys_clk;
input  reset;
input  Ran_clk;
output Fin_1024_num;
output Fst_01_num;
//for  the div **********************************************************************************************
reg[13:0] K_sec_counter;
reg   K_sec_clk;


//for the  Fin_1024_num**************************************************************************************
integer  i,j,k; 
 
reg      [10:0]Mul_num[0:21];
reg      [1023:0]Fst_01_num;//the  first 01_num 1024
reg      [1023:0]Fin_01_Num; //the  finaly 01_num 1024 
reg      [19:0]Ran_count;//  the output  num[19:0]
reg      [32:0]F_Mid_resut; 
reg      [32:0]R_Mid_resut ;
 
//The SHA_1  parameter 
integer  count1,count2, 
         count5,count6,
         count7; 
         
reg      [31:0]SHA_1_ABC[0:4];
reg      [31:0]SHA_1_HHH[0:4];
reg      [31:0]SHA_1_WWW[0:79];
reg      [31:0]SHA_1_Temp;
reg      [511:0]SHA_1_Mid;
reg      [31:0]SHA_1_Swich;
reg      [31:0]SHA_1_C;
reg      [31:0]SHA_1_Swich_A;
reg      [159:0]Fin_160_num; 
reg      [1023:0]Fin_1024_num; 
 
 //test num
reg      [17:0]Test_16_1024;
integer   Mn;
//state  change
reg   [11:0]Fin_01;
reg   FLG_Fin_01;
reg   FLG_Fin_512;
reg   [10:0]Fin_512;
 
reg   Fin_SHA_1;
 
 //get  the  K_sec_clk***************************************************************************************           
always@(negedge sys_clk or posedge reset)
    begin 
       if(reset)
         begin 
           K_sec_counter <= 14'b00000000000000;
           K_sec_clk <= 1'b0;
           end
        else
          if (K_sec_counter>=14'b10011100001111)//14'b10011100001111=9999
          begin
            K_sec_counter <=14'b00000000000000;
            K_sec_clk <= ~K_sec_clk;
          end
        else K_sec_counter<=K_sec_counter+1'b1;
     end      
 
 //initial     begin
always@(posedge  reset) 
              begin    
              Mul_num[0]<=11'b1000_0001_001; //1033
              Mul_num[1]<=11'b1000_0111_001; //1081
              Mul_num[2]<=11'b1000_1001_001; //1097
              Mul_num[3]<=11'b1001_0101_001; //1193
              Mul_num[4]<=11'b1001_1000_001; //1217
              Mul_num[5]<=11'b1101_1000_111; //1223
              Mul_num[6]<=11'b1001_1101_011; //1259
              Mul_num[7]<=11'b1010_0010_101; //1301
              Mul_num[8]<=11'b1010_0010_111; //1303
              Mul_num[9]<=11'b1010_1100_101; //1381
              Mul_num[10]<=11'b1011_1111_011; //1531
              Mul_num[11]<=11'b1100_0000_111; //1543
              Mul_num[12]<=11'b1100_0011_111; //1567
              Mul_num[13]<=11'b1100_1010_101; //1621
              Mul_num[14]<=11'b1100_1111_111; //1663
              Mul_num[15]<=11'b1101_0100_001; //1697
              Mul_num[16]<=11'b1101_0101_101; //1709
              Mul_num[17]<=11'b1101_1110_001; //1777
              Mul_num[18]<=11'b1101_1110_101; //1783
              Mul_num[19]<=11'b1101_1111_101; //1789
              Mul_num[20]<=11'b1110_1000_101; //1861
              Mul_num[21]<=11'b1111_1100_001; //2017 
            end 
//initial     begin
always@(posedge  reset)
            begin
              SHA_1_HHH[0]<=32'h67452301;
              SHA_1_HHH[1]<=32'hEFCDAB89;
              SHA_1_HHH[2]<=32'h98BADCFE;
              SHA_1_HHH[3]<=32'h10325476;
              SHA_1_HHH[4]<=32'hC3D2E1f0;
            end                
 //get  counter number         
always@(posedge K_sec_clk or posedge reset )
   begin
     if(reset)  Ran_count<=20'b0000_0000_0000_0000_0000;
                 
    /*  else
          It depends on the real;??????????????????????????????????????????????????????????????????????? 
             */
             
        else     
             if(Ran_count>=20'b1111_1111_1111_1111_1011)  //1048571
                 begin
                   Ran_count<=20'b0000_0000_0000_0000_0000;
                 end
             else                                                   
                Ran_count<=Ran_count+1'b1;
     end  
    
     
 //build  the  0101       
 always@(posedge Ran_clk )//or  Ran_count
      begin 
       // Fin_01=0;
       /* if(Ran_count==20'b1111_1111_1111_1111_1011)//1048571
             Ran_count=20'hzzzzz;//how to do ?????????????????????????????????????????????????????????????????????????????? */           
              F_Mid_resut = Ran_count;
              for(i=0;i<1024;i=i+1)
               begin                 
                 F_Mid_resut = (Mul_num[ F_Mid_resut%22]*F_Mid_resut)%1048571;
                 Fst_01_num[i%1024] = F_Mid_resut%2;
               end  
         // Fin_01=1;            
       end
 //Rebuild  the 0101  number      
always@(posedge Ran_clk )
    begin
          // Fin_512=0;
           R_Mid_resut=127;
       for(j=0;j<512;j=j+1)
          begin 
             Fin_01_Num[R_Mid_resut]=Fst_01_num[j]; 
             R_Mid_resut=(201*R_Mid_resut +(2*Ran_count[9:0]+1))%512;                     
          end
            R_Mid_resut=283;
       for(k=512;k<1024;k=k+1)
          begin
             Fin_01_Num[R_Mid_resut+512]=Fst_01_num[k]; 
             R_Mid_resut=(445*R_Mid_resut +(2*Ran_count[19:10]+1))%512;          
          end 
         // Fin_512=1;  
    end 
// SHA_1 opration to the  0101_number
always@(posedge Ran_clk )
begin  
     //Fin_SHA_1=0;  
     for(count1=0;count1<6;count1=count1+1)//opreation  the  1024/6 ...64 number  512 
       begin
                                         if(count1==0)begin
                SHA_1_Mid[511:352]=Fin_01_Num[1023:864];end
                                         if(count1==1)begin
                SHA_1_Mid[511:352]=Fin_01_Num[863:704];end
                                         if(count1==2)begin
                SHA_1_Mid[511:352]=Fin_01_Num[703:544];end
                                         if(count1==3)begin
                SHA_1_Mid[511:352]=Fin_01_Num[543:384];end
                                         if(count1==4)begin
                SHA_1_Mid[511:352]=Fin_01_Num[383:224];end
                                         if(count1==5)begin
                SHA_1_Mid[511:352]=Fin_01_Num[223:64];end
                 
                      SHA_1_Mid[351]=1'b1;
                      SHA_1_Mid[350:64]=0;
                      SHA_1_Mid[63:0]=64'h0000000000000096; 
     for(count1=0;count1<6;count1=count1+1)//opreation  the  1024/6 ...64 number  512 
       begin
                                         if(count1==0)begin
                SHA_1_Mid[511:352]=Fin_01_Num[1023:864];end
                                         if(count1==1)begin
                SHA_1_Mid[511:352]=Fin_01_Num[863:704];end
                                         if(count1==2)begin
                SHA_1_Mid[511:352]=Fin_01_Num[703:544];end
                                         if(count1==3)begin
                SHA_1_Mid[511:352]=Fin_01_Num[543:384];end
                                         if(count1==4)begin
                SHA_1_Mid[511:352]=Fin_01_Num[383:224];end
                                         if(count1==5)begin
                SHA_1_Mid[511:352]=Fin_01_Num[223:64];end
                 
                      SHA_1_Mid[351]=1'b1;
                      SHA_1_Mid[350:64]=0;
                      SHA_1_Mid[63:0]=64'h0000000000000096; 
                 
             for(count2=0;count2<16;count2=count2+1)//give 512 number  from  SHA_1_Addnum[511:0] to  SHA_1_WWW[0:15]
                    begin
                                                    if(count2==0)begin
                           SHA_1_WWW[count2] = SHA_1_Mid[511:480]; end
                                                   else if(count2==1)begin
                           SHA_1_WWW[count2] = SHA_1_Mid[479:448]; end
                                                   else if(count2==2)begin
                           SHA_1_WWW[count2] = SHA_1_Mid[447:416]; end
                                                   else if(count2==3)begin
                           SHA_1_WWW[count2] = SHA_1_Mid[415:384]; end
                                                   else if(count2==4)begin
                           SHA_1_WWW[count2] = SHA_1_Mid[383:352]; end
                                                   else if(count2==5)begin
                           SHA_1_WWW[count2] = SHA_1_Mid[351:320]; end
                                                   else if(count2==6)begin
                           SHA_1_WWW[count2] = SHA_1_Mid[319:288]; end
                                                  else  if(count2==7)begin
                           SHA_1_WWW[count2] = SHA_1_Mid[287:256]; end
                                                   else if(count2==8)begin
                           SHA_1_WWW[count2] = SHA_1_Mid[255:224]; end
                                                    else if(count2==9)begin
                           SHA_1_WWW[count2] = SHA_1_Mid[223:192]; end
                                                     else if(count2==10)begin
                           SHA_1_WWW[count2] = SHA_1_Mid[191:160]; end
                                                   else if(count2==11)begin
                           SHA_1_WWW[count2] = SHA_1_Mid[159:128]; end
                                                   else if(count2==12)begin
                           SHA_1_WWW[count2] = SHA_1_Mid[127:96]; end
                                                    else if(count2==13)begin
                           SHA_1_WWW[count2] = SHA_1_Mid[95:64]; end
                                                   else if(count2==14)begin
                           SHA_1_WWW[count2] = SHA_1_Mid[63:32]; end
                                                    else if(count2==15)begin
                           SHA_1_WWW[count2] = SHA_1_Mid[31:0]; end
                  
                    end 
             for(count5=16;count5<80;count5=count5+1)//initial the  SHA_1_WWW[79:16]
                    begin
                       SHA_1_Swich=(SHA_1_WWW[count5-3])^(SHA_1_WWW[count5-8])^(SHA_1_WWW[count5-14])^(SHA_1_WWW[count5-16]);
                       SHA_1_WWW[count5]={SHA_1_Swich[30:0],SHA_1_Swich[31]};//move left(1)   
                    end           
             for(count6=0;count6<5;count6=count6+1)//initial  the  HHH and  ABCDE
                    begin
                               SHA_1_ABC[ count6]=SHA_1_HHH[count6];                           
                    end                     
             for(count7=0;count7<80;count7=count7+1)  //opreation  to  the  SHA_1_WWW[79:0]
                   begin
                       SHA_1_Swich_A={SHA_1_ABC[0][27:0],SHA_1_ABC[0][31:28]};//move  left
                       if(count7>=0&&count7<=19)
                             begin
                                SHA_1_Swich=(SHA_1_ABC[1]&SHA_1_ABC[2])|(~SHA_1_ABC[1]&SHA_1_ABC[3]); //(B&C)|(~B&D)
                                SHA_1_C =32'h5A827999; 
                             end
                        else if(count7>=20&&count7<=39) 
                             begin
                                 SHA_1_Swich=SHA_1_ABC[1]^SHA_1_ABC[2]^SHA_1_ABC[3];//B^C^D
                                 SHA_1_C=32'h6ED9EBA1;
                             end
                        else if(count7>=40&&count7<=59)
                             begin
                                 SHA_1_Swich=(SHA_1_ABC[1]&SHA_1_ABC[2])|(SHA_1_ABC[1]&SHA_1_ABC[3])|(SHA_1_ABC[3]&SHA_1_ABC[2]);//(B&C)|(B&D)|(D&C)
                                 SHA_1_C=32'h8F1BBCDC;
                             end
                        else 
                             begin
                                 SHA_1_Swich=SHA_1_ABC[1]^SHA_1_ABC[2]^SHA_1_ABC[3];//B^C^D
                                 SHA_1_C=32'h CA62C1D6; 
                            end 
                          SHA_1_Temp=SHA_1_Swich_A+SHA_1_Swich+SHA_1_ABC[4]+SHA_1_WWW[count7]+SHA_1_C;//Temp=S5(A)+Ft(B,C,D)+E+Wt+Kt;
                          SHA_1_ABC[4]=SHA_1_ABC[3];//E=D
                          SHA_1_ABC[3]=SHA_1_ABC[2];//D=C
                          SHA_1_ABC[2]={SHA_1_ABC[1][1:0],SHA_1_ABC[1][31:2]}; //C=S30(b)        
                          SHA_1_ABC[1]=SHA_1_ABC[0];//B=A;
                          SHA_1_ABC[0]=SHA_1_Temp;//A=Temp       
                   end     
                          SHA_1_HHH[0]=SHA_1_ABC[0]+SHA_1_HHH[0];
                          SHA_1_HHH[1]=SHA_1_ABC[1]+SHA_1_HHH[1];
                          SHA_1_HHH[2]=SHA_1_ABC[2]+SHA_1_HHH[2];
                          SHA_1_HHH[3]=SHA_1_ABC[3]+SHA_1_HHH[3];
                          SHA_1_HHH[4]=SHA_1_ABC[4]+SHA_1_HHH[4];            
          
                          Fin_160_num[31:0]=SHA_1_HHH[0];
                          Fin_160_num[63:32]=SHA_1_HHH[1];
                          Fin_160_num[95:64]=SHA_1_HHH[2];
                          Fin_160_num[127:96]=SHA_1_HHH[3];
                          Fin_160_num[159:128]=SHA_1_HHH[4]; 
                          
                                              if(count1==0)begin
                          Fin_1024_num[1023:864]=Fin_160_num;end
                                             if(count1==1) begin
                          Fin_1024_num[863:704]=Fin_160_num; end
                                             if(count1==2) begin
                          Fin_1024_num[703:544]=Fin_160_num; end
                                             if(count1==3) begin
                          Fin_1024_num[543:384]=Fin_160_num; end
                                             if(count1==4) begin
                          Fin_1024_num[383:224]=Fin_160_num; end
                                            if(count1==5)  begin
                          Fin_1024_num[223:64]=Fin_160_num;  end

          end  
                          Fin_1024_num[63:0]= Fin_01_Num[63:0]; 
                          Mn=0;
    end                      // Fin_SHA_1=1; 
end   
endmodule                        