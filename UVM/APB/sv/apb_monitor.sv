class apb_monitor extends uvm_monitor;
	virtual interface apb_if.monitor vif;
	
  	apb_packet pkt;
	int num_pkt_col;

	`uvm_component_utils_begin(apb_monitor)
		`uvm_field_int(num_pkt_col, UVM_ALL_ON)
	`uvm_component_utils_end

	function new(string name = "apb_monitor", uvm_component parent);
		super.new(name, parent);
	endfunction : new

	virtual function void build_phase(uvm_phase phase);
		super.build_phase(phase);
	endfunction

	function void connect_phase(uvm_phase phase);
		if(!uvm_config_db#(virtual apb_if.monitor)::get(this, "", "vif", vif))
			`uvm_fatal("NOVIF","Monitor: No vif")
	endfunction : connect_phase

	task run_phase(uvm_phase phase);
		@(negedge vif.rst_n)
		@(posedge vif.rst_n)
		forever begin
			pkt = apb_packet::type_id::create("pkt", this);
			fork
				vif.collect_packet(pkt.paddr, pkt.pwrite, pkt.pwdata, pkt.prdata);
				wait(vif.monstart) void'(begin_tr(pkt, "MONITOR_APB_Packet"));
			join
				end_tr(pkt);
      			`uvm_info(get_type_name(), $sformatf("Packet Collected :\n%s", pkt.sprint()), UVM_LOW)
         		num_pkt_col++;
		end
	endtask

	function void report_phase(uvm_phase phase);
    	`uvm_info(get_type_name(), $sformatf("Report: APB Monitor Collected %0d Packets", num_pkt_col), UVM_LOW)
 	endfunction : report_phase

endclass : apb_monitor
