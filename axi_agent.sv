				

class axi_agent extends uvm_agent;
//==================CREATING HANDLES OF COMPONENTS OF AGENT========================
axi_sequencer      seqr;
axi_driver            driver;
axi_monitor          monitor;
//=============================FACTORY REGISTER====================================
`uvm_component_utils(axi_agent)
//============================FUNCTION CONSTRUCT===================================
function new(string name="axi_agent",uvm_component  parent);
super.new(name,parent);
endfunction
//===========================BUILD_PHASE===========================================
virtual function void build_phase(uvm_phase phase);
super.build_phase(phase);
seqr = axi_sequencer::type_id::create("seqr",this);
driver    = axi_driver::type_id::create("driver",this);
monitor   = axi_monitor::type_id::create("monitor",this); 
endfunction 
//========================CONNECT PHASE============================================
function void connnect_phase(uvm_phase phase);
driver.seq_item_port.connect(seqr.seq_item_export);
//driv.seq_item_port.connect(seqr.seq_item_export);
endfunction

endclass