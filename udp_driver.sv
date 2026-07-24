		
class udp_driver extends uvm_driver #(udp_tx);
virtual udp_interface vif;
udp_tx   req;
`uvm_component_utils(udp_driver)
//-------------------FUNCTION CONSTRUCT--------------
function new(string name = "udp_driver",uvm_component parent);
super.new(name,parent);
endfunction
//-------------------------BUILD PHASE------------------
virtual function void build_phase(uvm_phase phase);
super.build_phase(phase);
//-----------CONFIG DB GET METHOD-----------------
if(!uvm_config_db#(virtual udp_interface)::get(this,"","vif1",vif))
`uvm_fatal("NO_VIF",{"virtual interface must be set:",get_full_name(),".vif"})
endfunction
//------------------RUN PHASE------------------
virtual task run_phase(uvm_phase phase);
req=udp_tx::type_id::create("req",this);
forever begin
seq_item_port.get_next_item(req);
reset();
drive();
seq_item_port.item_done();
end	

endtask

virtual task reset();
if(vif.eth_srst==0)begin
vif.hdr_src_ip<='h0;
vif.hdr_dst_ip<='h0;
`uvm_info(get_full_name(),$sformatf("[DRIVER] driver_data:vif.hdr_src_ip=%0d,vif.hdr_dst_ip",vif.hdr_src_ip,vif.hdr_dst_ip),UVM_LOW)
end

endtask
virtual task drive();
@(posedge vif.eth_clk)
if(vif.eth_srst==1)
begin
vif.hdr_src_ip=req.hdr_src_ip;
vif.hdr_dst_ip=req.hdr_dst_ip;
`uvm_info(get_full_name(),$sformatf("[DRIVER]  driver data:vif.hdr_src_ip=%0d,vif.hdr_dst_ip",vif.hdr_src_ip,vif.hdr_dst_ip),UVM_LOW)
end
endtask
endclass
