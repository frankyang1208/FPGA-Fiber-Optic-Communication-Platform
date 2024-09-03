`timescale 1ns / 1ps
module phy_mux_interface(
     input                 select,
     input                 rgmii_tx_ctr,
     input                 mii_tx_en,
     input       [7:0]     rgmii_rx_data,
     input       [7:0]     mii_rx_data,
     
     input       [3:0]     rgmii_tx_data,
     input       [3:0]     mii_tx_data,
	  
	  input                 gmii_rxdv,
	  input                 mii_rx_ready, 
	  
	  input                 gmii_rxer,
	  input                 mii_er,
     
     output  wire           tx_ctr,
     output  wire [7:0]     rx_data,
     output  wire [3:0]     tx_data,
	  output  wire           rxdv,
	  output  wire           rxer
     );
     
    assign tx_ctr  = select? rgmii_tx_ctr  : mii_tx_en;
    assign rx_data = select? rgmii_rx_data : mii_rx_data;
    assign tx_data = select? rgmii_tx_data : mii_tx_data;
	 assign rxdv    = select? gmii_rxdv     : mii_rx_ready;
	 assign rxer    = select? gmii_rxer     : mii_er;
     
/****     
     reg           mtx_ctr;
     reg [7:0]     mrx_data;
     reg [3:0]     mtx_data;
     
     
     always @(*)
     begin
        if (select)
          begin
              mtx_ctr  = rgmii_tx_ctr;
              mrx_data = rgmii_rx_data;
              mtx_data = rgmii_tx_data;
          end
        else 
          begin
              mtx_ctr  = mii_tx_en;
              mrx_data = mii_rx_data;
              mtx_data = mii_tx_data;
          end
     end

     assign tx_ctr =   mtx_ctr;  
     assign rx_data =  mrx_data; 
     assign tx_data =  mtx_data; 
 ***/    

 endmodule