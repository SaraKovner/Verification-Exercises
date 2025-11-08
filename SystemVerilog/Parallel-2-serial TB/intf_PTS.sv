interface intf_PTS(input logic clk, input logic rstn);
	logic load;
	logic [7:0] parallel_in;
	logic serial_out;
	
	clocking drv_cb @(posedge clk);
		default input #1step output #1;
		output load, parallel_in;
		input serial_out;
	endclocking : drv_cb

	clocking mon_cb @(posedge clk);
		default input #1 output #0;
		input load, parallel_in, serial_out;
	endclocking : mon_cb


endinterface : intf_PTS
