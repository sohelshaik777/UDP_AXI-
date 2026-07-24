

class udp_tx extends uvm_sequence_item;
//====================DECLARATION OF VARIABLES============================================  
   rand bit             hdr_valid;
   rand bit  [47:0]     hdr_src_mac;
   rand bit  [47:0]     hdr_dst_mac;  
   rand bit  [15:0]     hdr_srv_udp_port;

   rand bit  [15:0]     hdr_dst_udp_port;
   rand bit  [31:0]     hdr_src_ip;
   rand bit  [31:0]  	hdr_dst_ip;
        bit  [31:0]     hdr_src_ip1;
        bit  [31:0]     hdr_dst_ip1;
   rand bit  [15:0]	    hdr_pl_len;
   rand bit  [15:0]	    hdr_pl_chksm;
   rand bit             hdr_pl_chksm_bp;
   rand bit             hdr_ipv6_ipv4_sel;
        bit             hdr_ready;
   
//==========================FACTORY REGISTERATION==========================================
`uvm_object_utils_begin(udp_tx)
`uvm_field_int(hdr_src_ip,UVM_ALL_ON)  
`uvm_field_int(hdr_dst_ip,UVM_ALL_ON)  
`uvm_field_int(hdr_src_ip1,UVM_ALL_ON)   
`uvm_field_int(hdr_dst_ip1,UVM_ALL_ON) 
`uvm_field_int(hdr_valid,UVM_ALL_ON) 
`uvm_field_int(hdr_ready,UVM_ALL_ON)    
`uvm_field_int(hdr_src_mac,UVM_ALL_ON)   
`uvm_field_int(hdr_dst_mac,UVM_ALL_ON)  
`uvm_field_int(hdr_srv_udp_port,UVM_ALL_ON)  
`uvm_field_int(hdr_dst_udp_port,UVM_ALL_ON)  
`uvm_field_int(hdr_pl_len,UVM_ALL_ON)  
`uvm_field_int(hdr_pl_chksm,UVM_ALL_ON)  
`uvm_field_int(hdr_pl_chksm_bp,UVM_ALL_ON)  
`uvm_field_int(hdr_ipv6_ipv4_sel,UVM_ALL_ON)  
`uvm_object_utils_end
//================================================FUNCTION CONSTRUCT========================
function new(string name ="udp_tx");
super.new(name);
endfunction
endclass


