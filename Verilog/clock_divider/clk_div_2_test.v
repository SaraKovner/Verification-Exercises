`timescale 1ns/1ps

module clk_div_2_test;
	reg clk;
	reg rst;

	wire clk_out;

	clk_div_2 cd2(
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

		#100;
		rst = 1;
		#10
		rst = 0;
		
		#90
		$finish;
	end
	
endmodule
