module hw_top;
    // Clock and reset signals
    logic [31:0]  clock_period;
    logic         run_clock;
    logic         clock;
    logic         reset;

    clock_and_reset_if  cr_if(
        .clock(clock), 
        .reset(reset),
        .run_clock(run_clock), 
        .clock_period(clock_period)
    );

    // CLKGEN module generates clock
    clkgen clkgen (
      .clock(clock),
      .run_clock(run_clock),
      .clock_period(clock_period)
    );

	apb_if inf(.pclk(clock), .rst_n(~reset));

	apb_slave dut(
		.pclk(clock) , 
		.rst_n(~reset),
		.paddr(inf.paddr),
		.psel(inf.psel), 
		.penable(inf.penable), 
		.pwrite(inf.pwrite), 
		.pwdata(inf.pwdata),
		.pready(inf.pready), 
		.prdata(inf.prdata)
	);

endmodule : hw_top