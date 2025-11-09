`timescale 1ns/1ps

module clk_div_8_test;
	reg clk;
	reg rst;

	wire clk_out;

	clk_div_8 cd8(
		.clk(clk),
		.rst(rst),
		.clk_out(clk_out)
	);
	
	always #5 clk = ~clk;

	initial 
	begin
		clk = 0;
		
		rst = 1;
		#10;
		rst = 0;

		
		#300
		$finish;
	end
	
endmodule
