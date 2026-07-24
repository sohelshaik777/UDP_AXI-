

class axi_sequence extends uvm_sequence  #(axi_tx);
`uvm_object_utils(axi_sequence)
//axi_tx req;
function new(string name="axi_sequence");
super.new(name);
endfunction
virtual task body();
req=axi_tx::type_id::create("req");
`uvm_do_with(req,{req.data_in_tdata==64'h12131415_16171819_20212223_24252627;})
`uvm_do_with(req,{req.data_in_tdata==64'h11111111_22222222_33333333_44444444;})
//`uvm_do_with(req,{req.data_in_tdata==14;})
endtask
endclass
//,,,,,