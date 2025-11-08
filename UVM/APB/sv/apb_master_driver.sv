class apb_master_driver extends uvm_driver #(apb_packet);
	virtual interface apb_if.master_drv vif; 
	
	// Declare this property to count packets sent
  	int num_sent;
	apb_packet req;

	`uvm_component_utils_begin(apb_master_driver)
		`uvm_field_int(num_sent, UVM_ALL_ON)
	`uvm_component_utils_end

	function new(string name = "apb_master_driver", uvm_component parent);
		super.new(name, parent);
	endfunction : new

	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
	endfunction

	function void connect_phase(uvm_phase phase);
		if(!uvm_config_db#(virtual apb_if.master_drv)::get(this, "", "vif", vif))
			`uvm_error("NOVIF", "No virtual interface provided to master driver");
	endfunction : connect_phase

	task run_phase(uvm_phase phase);
		`uvm_info(get_type_name(), "run_phase", UVM_LOW)
		fork
			get_and_drive();
			reset_signals();
		join
	endtask : run_phase

	// Gets packets from the sequencer and passes them to the driver. 
  	task get_and_drive();
		@(negedge vif.rst_n);
		@(posedge vif.rst_n);

		forever begin
			// Get new item from the sequencer
			seq_item_port.get_next_item(req);

			`uvm_info(get_type_name(), $sformatf("Sending Packet :\n%s", req.sprint()), UVM_LOW)
			fork 
				vif.master_send_to_dut(req.paddr, req.pwrite, req.pwdata);
				
				wait(vif.drvstart) void'(begin_tr(req, "Driver_APB_Packet"));
			join 
				end_tr(req);
				num_sent++;
				// Communicate item done to the sequencer
				seq_item_port.item_done();
				`uvm_info(get_type_name(), $sformatf("%0d seq done", num_sent), UVM_LOW)
		end
	endtask : get_and_drive

	// Reset all TX signals
  	task reset_signals();
		forever vif.apb_reset();
  	endtask : reset_signals

	function void report_phase(uvm_phase phase);
		`uvm_info(get_type_name(), "Reset dropped", UVM_LOW)
 	endfunction : report_phase


endclass : apb_master_driver