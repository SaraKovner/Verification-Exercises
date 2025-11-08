class apb_tb extends uvm_env;
	`uvm_component_utils(apb_tb)

	apb_env apb;
	clock_and_reset_env clk_rst;

	function new(string name,uvm_component parent);
		super.new(name,parent);
	endfunction : new

	virtual function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		apb=apb_env::type_id::create("apb", this);
		clk_rst=clock_and_reset_env::type_id::create("clk_rst", this);
		`uvm_info (get_type_name(),"build phase of the testbench is being executed", UVM_HIGH)
	endfunction : build_phase
endclass


