

class axi_sequencer extends uvm_sequencer #(axi_tx);
//---------------------FACTORY REGISTER------------------------------
`uvm_component_utils(axi_sequencer)
//---------------------FUNCTION CONSTRUCT--------------------------
function new(string name="axi_sequencer",uvm_component   parent);
super.new(name,parent);
endfunction
endclass