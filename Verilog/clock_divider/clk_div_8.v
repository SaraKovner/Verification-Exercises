`timescale 1ns/1ps

module clk_div_8 
(
	input clk, rst,
	output clk_out
);
	
	wire clk_out1;
	wire clk_out2;

		
	clk_div_2 c1(
		.clk(clk),
		.rst(rst),
		.clk_out(clk_out1)
	);

	clk_div_2 c2(
		.clk(clk_out1),
		.rst(rst),
		.clk_out(clk_out2)
	);

	clk_div_2 c3(
		.clk(clk_out2),
		.rst(rst),
		.clk_out(clk_out)
	);

endmodule
