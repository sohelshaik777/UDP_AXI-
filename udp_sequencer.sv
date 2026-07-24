

class udp_sequencer extends uvm_sequencer #(udp_tx);
//--------------FACTORY REGISTER------------------------
`uvm_component_utils(udp_sequencer)
//-------------------FUNCTION CONSTRUCT-----------------------
function new(string name ="udp_sequencer",uvm_component parent);
super.new(name,parent);
endfunction
endclass