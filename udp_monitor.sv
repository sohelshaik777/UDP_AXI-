

class udp_monitor extends uvm_monitor;
udp_tx    data_collect;
virtual udp_interface  vif;

`uvm_component_utils(udp_monitor)
uvm_analysis_port#(udp_tx) udp_data_collect;
//---------------------------FUNCTION CONSTRUCT------------------------------------------------------
function new(string name="udp_monitor",uvm_component  parent);
super.new(name,parent);
endfunction
//----------------------------BUILD_PHASE------------------------------------------------------------
function void build_phase(uvm_phase phase);
super.build_phase(phase);
//----------------------GETTING INTERFACE HANDLE FROM CONFIG_DB------------------------------------------
if(!uvm_config_db#(virtual udp_interface)::get(this,"","vif1",vif))
`uvm_fatal("NO_VIF",{"virtual interface must be set:",get_full_name(),".vif"})
endfunction
//------------------------RUN_PHASE----------------------------------------------------------------------
virtual task run_phase(uvm_phase phase);
data_collect=udp_tx::type_id::create("data_collect",this);
forever begin
@(posedge vif.eth_clk)
if(vif.eth_srst==1) begin
data_collect.hdr_src_ip = vif.hdr_src_ip;
data_collect.hdr_dst_ip = vif.hdr_dst_ip;
//udp_data_collect.hdr_valid = vif.hdr_valid;
`uvm_info(get_full_name(),$sformatf("[MONITOR] monitor_data: vif.hdr_src_ip=%0d,vif.hdr_dst_ip=%0d,vif.hdr_src_ip1=%0d,vif.hdr_dst_ip1=%0d",vif.hdr_src_ip,vif.hdr_dst_ip,vif.hdr_src_ip1,vif.hdr_dst_ip1),UVM_LOW)
udp_data_collect.write(data_collect);
end
end
endtask
endclass

