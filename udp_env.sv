

class udp_env extends uvm_env;
//-----------------------HANDLES OF TWO AGENTS----------------------
axi_agent    a_agent;
udp_agent    u_agent;
//-----------------ANALYSIS PORT-------------------------------------
uvm_analysis_port#(udp_tx)      udp_data_collect;
uvm_analysis_port#(axi_tx)      axi_data_collect;
//-----------------------FACTROY REGISTER---------------------------
`uvm_component_utils(udp_env)
//-------------------FUNCTION CONSTRUCT------------------------------
function new(string name ="udp_env",uvm_component   parent);
super.new(name,parent);
udp_data_collect = new("udp_data_collect",this);
axi_data_collect = new("axi_data_collect",this);
endfunction
//------------------------BUILD PHASE---------------------------------
virtual function void build_phase(uvm_phase phase);
super.build_phase(phase);
a_agent  = axi_agent::type_id::create("a_agent",this);
u_agent  = udp_agent::type_id::create("u_agent",this);
endfunction
//--------------------CONNNECT PHASE-----------------------------------
/*
function void connect_phase(uvm_phase  phase);
axi_agent.axi_monitor.data_collect.connect(udp_scbr.axi_data_collect);
udp_agent.udp_monitor.data_collect.connect(udp_scbr.udp_data_collect);

endfunction*/
endclass