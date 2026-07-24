
interface axi_interface(input logic axis_clk,
                         input logic axis_srst);
 logic [7:0] data_in_tdata;
 logic [7:0] data_in_tdata1;
 logic    eth_tx_axis_tvalid;
 logic    eth_tx_axis_tready;

clocking driv_cb @(posedge axis_clk);
    default input #1ns output #2ns;
  
    output data_in_tdata;		//Master to Slave
	input data_in_tdata1;		//Slave to Master
	input eth_tx_axis_tready; 
	output   eth_tx_axis_tvalid;
  endclocking
    
clocking mon_cb @(posedge axis_clk);
    default input #1ns output #2ns;
   
    input data_in_tdata;
    input data_in_tdata1; 
	input eth_tx_axis_tready;
	input eth_tx_axis_tvalid;
  endclocking
  
  
  modport axi_driver (clocking  driv_cb, input axis_srst);
  modport axi_monitor(clocking  mon_cb, input axis_srst);
  
endinterface
