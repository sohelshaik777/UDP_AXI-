

import uvm_pkg::*;
//import test_pkg::*;
`include "uvm_macros.svh"
//------------UDP_COMMON_INTERFACE------------
`include "udp_interface.sv"
`include "axi_interface.sv"
//------------UDP_DESIGN----------------------
`include "Desig.sv"
//-----------SEQ_ITEM-------------------------
`include "udp_tx.sv"
`include "axi_tx.sv"
//-----------SEQUENCE-------------------------
`include "udp_sequence.sv"
`include "axi_sequence.sv"
//-----------SEQUENCER------------------------
`include "udp_sequencer.sv"
`include "axi_sequencer.sv"
//-----------DRIVER---------------------------
`include "udp_driver.sv"
`include "axi_driver.sv"
//-----------MONITOR---------------------------
`include "udp_monitor.sv"
`include "axi_monitor.sv"
//----------------AGENTS--------------
`include "udp_agent.sv"
`include "axi_agent.sv"
//-----------UDP_COMMON_SCOREBOARD-------------
//`include "udp_scbr.sv"
//-----------UDP_COMMON_ENV--------------------
`include "udp_env.sv"
//-----------UDP_COMMON_TEST-------------------
`include "udp_base_test.sv"


module top;
logic eth_clk;
logic axis_clk;
logic eth_srst;
logic axis_srst;

udp_interface vif(eth_clk,eth_srst);
axi_interface udif(axis_clk,axis_srst);

udp_axi  DUT(
    .eth_clk(vif.eth_clk),
    .eth_srst(vif.eth_srst),
	.hdr_src_ip(vif.hdr_src_ip),
    .hdr_dst_ip(vif.hdr_dst_ip),
	.hdr_src_ip1(vif.hdr_src_ip1),
    .hdr_dst_ip1(vif.hdr_dst_ip1),
	.hdr_valid(vif.hdr_valid),
	.hdr_ready(vif.hdr_ready),
//=========================AXI SIGNALS==============================
    .eth_tx_axis_tvalid(udif.eth_tx_axis_tvalid),
	.eth_tx_axis_tready(udif.eth_tx_axis_tready),
    .axis_clk(udif.axis_clk),
    .axis_srst(udif.axis_srst),
    .data_in_tdata(udif.data_in_tdata),
    .data_in_tdata1(udif.data_in_tdata1)
	);

initial begin
eth_srst=0;
axis_srst=0;
#5 axis_srst=1;
#5 eth_srst=1;

forever 
begin
 #10 eth_clk =~eth_clk;
 #10 axis_clk=~axis_clk;
end
end
	
initial begin
uvm_config_db#(virtual udp_interface)::set(null,"*","vif1",vif);
uvm_config_db#(virtual axi_interface)::set(null,"*","udif1",udif);
//run_test("wr_rd_test");
run_test("base_test");
end
endmodule