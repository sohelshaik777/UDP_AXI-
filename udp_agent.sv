

class udp_agent extends uvm_agent;
//------------------------HANDLES OF COMPONENTS-------------------
udp_sequencer sequencer_2;
udp_driver   driver_1;
udp_monitor   monitor_1;
`uvm_component_utils(udp_agent)
//------------FUNCTION CONSTRUCT-------------------------
function new(string name="uvm_agent",uvm_component  parent);
super.new(name,parent);
endfunction
//------------------BUILD PHASE------------------------
function void build_phase(uvm_phase  phase);
super.build_phase(phase);
sequencer_2 = udp_sequencer::type_id::create("sequencer_2",this);
driver_1    = udp_driver::type_id::create("driver_1",this);
monitor_1   = udp_monitor::type_id::create("monitor_1",this);
endfunction
//-----------------------------CONNECT PHASE------------------------
function void connect_phase(uvm_phase  phase);
driver_1.seq_item_port.connect(sequencer_2.seq_item_export);
endfunction
endclass