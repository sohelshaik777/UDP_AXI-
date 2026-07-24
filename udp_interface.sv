


interface udp_interface (input logic  eth_clk, 
						 input logic eth_srst);
logic [31:0] hdr_src_ip;
logic [31:0] hdr_dst_ip;
logic [31:0] hdr_src_ip1;
logic [31:0] hdr_dst_ip1;									
 logic       hdr_valid;
logic        hdr_ready;

clocking driver_cb @(posedge eth_clk);
    default input #1ns output #2ns;
    output   hdr_src_ip;
    output   hdr_dst_ip;
	input    hdr_ready;
    input    hdr_src_ip1;
	input    hdr_dst_ip1;
	output   hdr_valid;
  endclocking
  
  //---------------------------------------
  //monitor clocking block
  //---------------------------------------
  clocking monitor_cb @(posedge eth_clk);
    default input #1ns output #2ns;
    input hdr_src_ip;
    input hdr_dst_ip;
	input hdr_src_ip1;
	input hdr_dst_ip1;
	input hdr_valid;
	input hdr_ready;
  endclocking
	  
  //---------------------------------------
  //monitor clocking block
  //---------------------------------------
 
  
        modport udp_driver (clocking  driver_cb,  input eth_srst,eth_clk);
        modport udp_monitor(clocking  monitor_cb, input eth_srst,eth_clk);
        

endinterface