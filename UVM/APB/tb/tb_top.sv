module tb_top;
	// import the UVM library
	// include the UVM macros
	import uvm_pkg::*;
	`include "uvm_macros.svh" 
	// import the APB package
	import apb_pkg::*;
	//import clock_and_reset packege
	import clock_and_reset_pkg::*;
	`include "apb_tb.sv"
	`include "apb_test_lib.sv"


	initial begin
		uvm_config_db#(virtual apb_if.monitor)::set(null, "uvm_test_top.tb.apb.agent.monitor", "vif", hw_top.inf.monitor); 
		uvm_config_db#(virtual apb_if.master_drv)::set(null, "uvm_test_top.tb.apb.agent.m_drv", "vif", hw_top.inf.master_drv); 
		uvm_config_db#(virtual apb_if.slave_drv)::set(null, "uvm_test_top.tb.apb.agent.s_drv", "vif", hw_top.inf.slave_drv);
		clock_and_reset_vif_config::set(null,"uvm_test_top.tb.clk_rst.agent.*","vif",hw_top.cr_if);

		run_test();
	end
endmodule : tb_top
