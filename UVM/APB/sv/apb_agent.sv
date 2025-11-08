class apb_agent extends uvm_agent;
	apb_sequencer   sequencer;
	apb_monitor     monitor;

	apb_master_driver m_drv;
	apb_slave_driver  s_drv;

	bit is_master; 

	`uvm_component_utils_begin(apb_agent)
		`uvm_field_enum(uvm_active_passive_enum, is_active, UVM_ALL_ON)
		`uvm_field_int(is_master, UVM_ALL_ON)
	`uvm_component_utils_end

	function new(string name = "apb_agent", uvm_component parent);
		super.new(name, parent);
	endfunction

	virtual function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		monitor = apb_monitor::type_id::create("monitor", this);
		if (is_active == UVM_ACTIVE) 
		begin
			sequencer = apb_sequencer::type_id::create("sequencer", this);
			if(is_master)
				m_drv = apb_master_driver::type_id::create("m_drv", this);
			else
				s_drv = apb_slave_driver::type_id::create("s_drv", this);
		end
	endfunction : build_phase

	virtual function void connect_phase(uvm_phase phase);
		if (is_active == UVM_ACTIVE) begin
			if(is_master)
				m_drv.seq_item_port.connect(sequencer.seq_item_export);
			else
				s_drv.seq_item_port.connect(sequencer.seq_item_export);
		end	
	endfunction : connect_phase
	
	virtual function void start_of_simulation_phase(uvm_phase phase);
		`uvm_info(get_type_name(), {"start of simulation for ", get_full_name()}, UVM_HIGH)
	endfunction : start_of_simulation_phase
endclass : apb_agent
