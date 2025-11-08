class apb_base_seq extends uvm_sequence #(apb_packet);
	`uvm_object_utils(apb_base_seq)
	
	rand int unsigned num_of_transactions;
	constraint num_c { num_of_transactions inside {[5:15]}; }

	function new(string name="apb_base_seq");
    		super.new(name);
  	endfunction : new
	
	virtual task body();
    		`uvm_info(get_type_name(),
			  $sformatf("Starting APB sequence with %0d transactions",num_of_transactions),
              		  UVM_LOW)

		repeat(num_of_transactions) begin
			`uvm_do(req)
		end
		
		`uvm_info(get_type_name(), "APB sequence finished", UVM_LOW)
	endtask : body

	task pre_body();
		uvm_phase phase;
		`ifdef UVM_VERSION_1_2
			// in UVM1.2, get starting phase from method
			phase = get_starting_phase();
		`else
			phase = starting_phase;
		`endif
		if (phase != null) begin
			phase.raise_objection(this, get_type_name());
			`uvm_info(get_type_name(), "raise objection", UVM_MEDIUM)
		end
	endtask : pre_body

	task post_body();
		uvm_phase phase;
		`ifdef UVM_VERSION_1_2
			// in UVM1.2, get starting phase from method
			phase = get_starting_phase();
		`else
			phase = starting_phase;
		`endif
		if (phase != null) begin
			phase.drop_objection(this, get_type_name());
			`uvm_info(get_type_name(), "drop objection", UVM_MEDIUM)
		end
  	endtask : post_body
endclass : apb_base_seq

