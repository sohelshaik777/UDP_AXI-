

class axi_driver extends uvm_driver  #(axi_tx);
axi_tx req1;

  virtual axi_interface udif;

  `uvm_component_utils(axi_driver)


  bit [63:0] local_data;
  bit [7:0] local_data_queue[$]; 
  //==============================================================================
  //                       FUNCTION CONSTRUCT
  //===============================================================================
  function new(string name="axi_driver" ,uvm_component  parent);
    super.new(name,parent);
  endfunction


  //===============================================================================
  //                       BUILD PHASE
  //===============================================================================
 virtual  function void build_phase(uvm_phase  phase);
    super.build_phase(phase);
    uvm_config_db#(virtual axi_interface)::get(this,"","udif1",udif);
	 req1 = axi_tx::type_id::create("req1",this);
    //if(!uvm_config_db#(virtual axi_interface)::get(this,"","intff",udif))
    //`uvm_fatal("NO_VIF",{"virtual interface must be set:",get_full_name(),"udif"})
  endfunction

  //==============================================================================
  //                       RUN PHASE
  //==============================================================================
  virtual task run_phase(uvm_phase  phase); 

    forever
    begin
	`uvm_info(get_full_name(),$sformatf("[DRIVER] Entered into Driver"),UVM_LOW)
       seq_item_port.get_next_item(req1);
	 `uvm_info(get_full_name(),$sformatf("[DRIVER] Entered into driver 1"),UVM_LOW)
     /* if (udif.axis_srst==0)
	  begin
        udif.data_in_tdata<='h0;	
		`uvm_info(get_full_name(),$sformatf("[DRIVER]Reset Driver data=%d", udif.data_in_tdata),UVM_LOW)
		end
      else
      begin
	  `uvm_info(get_full_name(),$sformatf("[DRIVER] Main task Driver"),UVM_LOW)
        local_data=req.data_in_tdata;
	repeat(4)
        begin
	 local_data_queue.push_back(local_data[31:24]); 
	 local_data_queue.push_back(local_data[23:16]); 
	 local_data_queue.push_back(local_data[15:8]); 
	 local_data_queue.push_back(local_data[7:0]); 
	end
        `uvm_info(get_full_name(),$sformatf("[DRIVER_RESET] local_data_queue=%0p",local_data_queue),UVM_LOW)

        for (int i=0;local_data_queue.size!==0; i++)
	begin
	 @(posedge udif.axis_clk)
         udif.data_in_tdata1<=local_data_queue.pop_front();
         `uvm_info(get_full_name(),$sformatf("[DRIVER_RESET] data_in_tdata1=%0h",udif.data_in_tdata1),UVM_LOW)
        end
      end*/
      seq_item_port.item_done();
    end
  endtask

endclass
