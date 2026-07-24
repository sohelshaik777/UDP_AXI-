 

class axi_tx extends uvm_sequence_item;
   //ETHERNET SIGNALS
   //input  					eth_clk,
   //input  					eth_srst,
   //ETHERNET AXI-M SIGNALS
    //input    		   axis_clk,
   //input    		   axis_srst,
//=====================DECLARING     VARIABLES===========================================================
  
 rand bit  [63:0] 	   data_in_tdata;			//Input
 rand bit     		   data_in_tvalid;				
 rand bit     		   data_in_tlast;
 rand bit   		   eth_tx_axis_tready;
 rand bit  [7:0]	   eth_tx_axis_tdata1;
      bit          	   data_in_tready;
      bit  [63:0] 	   data_in_tdata1;
      bit  [7:0]	   eth_tx_axis_tdata;		//Output
      bit  			   eth_tx_axis_tvalid;
      bit 			   eth_tx_axis_tlast;
      bit  			   eth_tx_axis_tuser;
//===================================FACTORY REGISTER====================================================
`uvm_object_utils_begin(axi_tx)
`uvm_field_int(data_in_tdata,UVM_ALL_ON)
`uvm_field_int(data_in_tvalid,UVM_ALL_ON)
`uvm_field_int(data_in_tlast,UVM_ALL_ON)
`uvm_field_int(eth_tx_axis_tready,UVM_ALL_ON)
`uvm_field_int(eth_tx_axis_tdata1,UVM_ALL_ON)
`uvm_field_int(eth_tx_axis_tdata,UVM_ALL_ON)
`uvm_field_int(data_in_tready,UVM_ALL_ON)
`uvm_field_int(data_in_tdata1,UVM_ALL_ON)
//`uvm_field_intg(eth_tx_axis_tvalid,UVM_ALL_ON)
//`uvm_field_int(eth_tx_axis_tlast,UVM_ALL_ON)
//`uvm_field_int(eth_tx_axis_tuser,UVM_ALL_ON)
`uvm_object_utils_end
//===============================================FUNCTION CONSTRUCT======================================
function new(string name="axi_tx");
super.new(name);
endfunction
endclass