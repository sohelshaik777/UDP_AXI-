

module udp_axi(  
   input                    hdr_valid,
   input     [47:0]  	    hdr_src_mac,
   input     [47:0]  	    hdr_dst_mac,  
   input     [15:0]         hdr_srv_udp_port,
   input     [15:0]         hdr_dst_udp_port,
   input     [31:0]  	    hdr_src_ip,
   output    [31:0]         hdr_src_ip1,						
   input     [31:0]  	    hdr_dst_ip,
   output    [31:0]     hdr_dst_ip1,//dummy signal
   input     [15:0]	    hdr_pl_len,
   input     [15:0]	    hdr_pl_chksm,			
   input                hdr_pl_chksm_bp,
   input                hdr_ipv6_ipv4_sel,
   output  		        hdr_ready,
	
   //ETHERNET AXI stream signals
   input    		   axis_clk,
   input    		   axis_srst,
   input    [63:0] 	   data_in_tdata,
   output   [63:0] 	   data_in_tdata1,//dummy signal
   input    		   data_in_tvalid,
   input    		   data_in_tlast,
   output   		   data_in_tready,
   //ETHERNET SIGNALS
   input  					eth_clk,
   input  					eth_srst,

   //ETHERNET AXI-M SIGNALS
    input  				eth_tx_axis_tready,
    input  [7:0]		eth_tx_axis_tdata1,
   output  [7:0]		eth_tx_axis_tdata,
   output  				eth_tx_axis_tvalid,
   output  				eth_tx_axis_tlast,
   output  				eth_tx_axis_tuser	   
 );
   reg [63:0] data1_temp;
   reg [31:0] data2_temp;
   reg [31:0] data3_temp;
   
   
   always @ (posedge axis_clk) begin
 if(!axis_srst)  
  data1_temp <= 'h0;
 end
 
  always @ (posedge eth_clk) begin
 if(!eth_srst)  
data2_temp<='h0;
data3_temp <='h0;
 end
 
 always @ (posedge axis_clk) begin
 if (eth_tx_axis_tready & eth_tx_axis_tvalid)						
data1_temp <= data_in_tdata;
 else
data1_temp <= 'h0;
 end
 
 always @ (posedge eth_clk) begin
 if (hdr_ready & hdr_valid)begin					
 data2_temp <= hdr_src_ip;
 data3_temp <= hdr_dst_ip;
 end
 else begin
  data2_temp <= 'h0;
  data3_temp <= 'h0;
 end
 end
 
//---------------------------DATA OF AXI----------------------
   assign data_in_tdata = udif.data_in_tdata;
   assign data_in_tdata1 = data_in_tdata;
  // assign udif.data_in_tdata1 = data_in_tdata;
//----------------------------DATA OF UDP-----------------
    assign hdr_dst_ip = vif.hdr_dst_ip;
   assign hdr_dst_ip1 = hdr_dst_ip;
   
    assign hdr_src_ip = vif.hdr_src_ip;
    assign hdr_src_ip1 = hdr_src_ip;
//========================ASSIGNMENTS=============================
    assign data_in_tdata1 =data1_temp;
//=============================================================
	assign hdr_src_ip1 = data2_temp;
//================================================================
	assign hdr_dst_ip1 = data3_temp;
//================================================================

 
endmodule


