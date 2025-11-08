class apb_slave_driver extends uvm_driver #(apb_packet);
	virtual interface apb_if.slave_drv vif;
	apb_packet req; 

	`uvm_component_utils(apb_slave_driver)

	function new(string name = "apb_slave_driver", uvm_component parent);
		super.new(name, parent);
	endfunction

	function void build_phase(uvm_phase phase);
		super.build_phase(phase);

	endfunction

	task run_phase(uvm_phase phase);
		super.run_phase(phase);
		@(negedge vif.rst_n);
    	@(posedge vif.rst_n);

		forever begin
			seq_item_port.get_next_item(req);

			drive_to_dut(req);

			seq_item_port.item_done();
		end
	endtask

	task drive_to_dut(apb_packet pkt);
		@(posedge vif.pclk);
		if(vif.psel && !vif.penable) begin
			vif.pready <= 1;
			@(posedge vif.pclk);
			vif.pready <= 0;
		end
	endtask

	function void connect_phase(uvm_phase phase);
		if(!uvm_config_db#(virtual apb_if.slave_drv)::get(this, "", "vif", vif))
			`uvm_error("NOVIF", "No virtual interface provided to slave driver");
	endfunction : connect_phase

endclass : apb_slave_driver
