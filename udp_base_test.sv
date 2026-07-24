
class base_test extends uvm_test;
`uvm_component_utils(base_test)
udp_env  env;
//-------------------FUNCTION---CONSTRUCT----------------------------
function new(string name="base_test",uvm_component parent);
super.new(name,parent);
endfunction
//--------------------BUILD_PHASE----------------------------------------------------------------------
function void build_phase (uvm_phase  phase);
super.build_phase(phase);
env = udp_env::type_id::create("env",this);
//if(!uvm_config_db#(virtual   udp_interface)::get(this,"","intf",vif))
//`uvm_fatal("NO_VIF",{"virtual interface must be set:",get_full_name(),".vif"});
endfunction
//-----------------------END_OF_ELOBRATION--------------------------------------------------------------
function void end_of_elaboration_phase(uvm_phase phase);
super.end_of_elaboration_phase(phase);
print();
endfunction

function void report_phase(uvm_phase phase);
 uvm_report_server svr;
super.report_phase(phase);
 svr = uvm_report_server::get_server();
if(svr.get_severity_count(UVM_FATAL)+svr.get_severity_count(UVM_ERROR)>0)begin
`uvm_info(get_type_name,"------------------------------------------",UVM_NONE)
`uvm_info(get_type_name,"-----------------TEST_FAIL----------------",UVM_NONE)
`uvm_info(get_type_name,"------------------------------------------",UVM_NONE)
end
else begin
`uvm_info(get_type_name,"------------------------------------------",UVM_NONE)
`uvm_info(get_type_name,"-----------------TEST_PASS----------------",UVM_NONE)
`uvm_info(get_type_name,"------------------------------------------",UVM_NONE)
end
endfunction
endclass
















class wr_rd_test extends base_test;

`uvm_component_utils(wr_rd_test)

axi_sequence      seq1;
udp_sequence      seq2;

function new(string name="wr_rd_test",uvm_component  parent);
super.new(name,parent);
endfunction

function void build_phase(uvm_phase  phase);
super.build_phase(phase);
seq1 =axi_sequence::type_id::create("seq1",this);
seq2 =udp_sequence::type_id::create("seq2",this);
endfunction

task run_phase(uvm_phase phase);
phase.raise_objection(this);
//repeat(5)begin
fork
//begin
//`uvm_info(get_type_name,"--------------in actual test----------------------------",UVM_NONE)

seq1.start(env.a_agent.seqr);
`uvm_info(get_type_name,"------------- ACTUAL SEQ ENDED----------------------------",UVM_NONE)
`uvm_info(get_type_name,"------------- seq2 started----------------------------",UVM_NONE)
seq2.start(env.u_agent.sequencer_2);
`uvm_info(get_type_name,"------------- seq1 ended----------------------------",UVM_NONE)

//end

`uvm_info(get_type_name,"------------DROP OBJECTION STARTED------------------------------",UVM_NONE)
join
//end
#10;
phase.drop_objection(this);
`uvm_info(get_type_name,"------------end------------------------------",UVM_NONE)

phase.phase_done.set_drain_time(this,50);
endtask
endclass