interface apb_if(input logic pclk, input logic rst_n);
	timeunit 1ns;
	timeprecision 100ps;

	import uvm_pkg::*;
	`include "uvm_macros.svh"

	import apb_pkg::*;

	logic [31:0] paddr;
	logic psel;
	logic penable;
	logic pwrite;
	logic [31:0] pwdata;
	logic pready;
	logic [31:0] prdata;

	// signal for transaction recording
	bit monstart, drvstart;
	
	modport master_drv (input  pclk, rst_n, pready, prdata,
  			    output drvstart, paddr, psel, penable, pwrite, pwdata,
			    import master_send_to_dut, apb_reset);

	modport slave_drv (input pclk, rst_n, paddr, psel, penable, pwrite, pwdata,
		           output pready ,prdata);
	
	modport monitor (input pclk, rst_n, paddr, psel, penable, pwrite, pwdata, pready, prdata, monstart,
			 import collect_packet);


	task master_send_to_dut(input logic [31:0] paddr_in,
							logic pwrite_in, 
							logic [31:0] pwdata_in);

		@(posedge pclk);
		drvstart = 1'b1;

		paddr <= paddr_in;
		psel <= 1;
		penable <= 0;
		pwrite <= pwrite_in;
		pwdata <= pwdata_in;

		@(posedge pclk);

		penable <= 1;
		wait(pready);
		@(posedge pclk);

		psel <= 0;
		penable <= 0;

    	drvstart = 1'b0;
	endtask : master_send_to_dut

	task apb_reset();
	    @(posedge rst_n);
	    psel <=  1'b0;
	    penable <= 1'b0;
	    pwrite <= 1'b0;
	    disable master_send_to_dut;
	endtask : apb_reset

	// Collect Packets
	task collect_packet(output logic [31:0] paddr_out,
						logic        pwrite_out,
						logic [31:0] pwdata_out,
						logic [31:0] prdata_out);
						
		@(posedge pclk iff pready) begin
			monstart = 1'b1;
		end

		`uvm_info("APB_IF", "collect packets", UVM_HIGH)
		paddr_out<=paddr;
		pwrite_out<=pwrite;
		pwdata_out<=pwdata;
		prdata_out<=prdata;

		@(posedge pclk);
		monstart = 1'b0;

	endtask : collect_packet

	property PSEL_PENAMBLE_PREADY;
	      	@(posedge pclk)
		 ##[0:$] psel ##1(psel && penable) ##[0:$] (psel && penable && pready) ##1 (!psel && !penable);
	endproperty

	A: assert property(PSEL_PENAMBLE_PREADY);

endinterface : apb_if
