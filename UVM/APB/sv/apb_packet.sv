import uvm_pkg::*;
`include "uvm_macros.svh"
class apb_packet extends uvm_sequence_item;
	rand logic [31:0] paddr;
	rand logic [31:0] pwdata;
	rand logic pwrite;
	rand int data_width_sel;
	logic [31:0] prdata;

	constraint addr_size_c { 
		paddr inside {[0:255]}; 
	}

	constraint data_width_sel_c {
		data_width_sel inside {8, 16, 32};
	}

	localparam int MAX_8  = (1 << 8)  - 1;
	localparam int MAX_16 = (1 << 16) - 1;
	localparam int MAX_32 = (1 << 32) - 1;

	constraint pwdata_range_c {
		if (data_width_sel == 8) {
			pwdata inside {[0 : MAX_8]};
		}
		else if (data_width_sel == 16) {
			pwdata inside {[0 : MAX_16]};
		}
		else {
			pwdata inside {[0 : MAX_32]};
		}
	}

	`uvm_object_utils_begin(apb_packet)
		`uvm_field_int(paddr, UVM_ALL_ON)
		`uvm_field_int(pwdata, UVM_ALL_ON)
		`uvm_field_int(pwrite, UVM_ALL_ON)
		`uvm_field_int(prdata, UVM_ALL_ON)
	`uvm_object_utils_end


	function new(string name = "apb_packet");
		super.new(name);
	endfunction : new
endclass : apb_packet
