
class axi_monitor extends uvm_monitor;

axi_tx  data_collect1;
virtual interface axi_interface  udif;

`uvm_component_utils(axi_monitor)
uvm_analysis_port #(axi_tx) axi_data_collect;
//=====================FUNCTION CONSTRUCT=========================================
function new(string name="uvm_monitor",uvm_component    parent);
super.new(name,parent);
//axi_data_collect=new("axi_data_collect",this);
endfunction
//--------------BUILD PHASE-------------------------------------------------------
virtual function void build_phase(uvm_phase phase);
super.build_phase(phase);
uvm_config_db#(virtual axi_interface)::get(this,"","udif1",udif);
//if(uvm_config_db#(virtual axi_interface)::get(this,"","udif",udif))
//`uvm_fatal("NO_VIF",{"virtual interface must be set:",get_full_name(),".udif"})
endfunction
//-----------------RUN_PHASE------------------------------------------------------
virtual task run_phase(uvm_phase phase);
data_collect1=axi_tx::type_id::create("data_collect1",this);
forever begin
@(posedge udif.axis_clk)
if(udif.axis_srst == 1)begin
data_collect1.data_in_tdata = udif.data_in_tdata;
`uvm_info(get_full_name(),$sformatf("[MONITOR]  monitor data:data_in_tdata=%0d",udif.data_in_tdata),UVM_LOW)
axi_data_collect.write(data_collect1);
end
end
endtask
endclass
