module div_by_3_50_test;
	reg clk;
	reg rst;

	wire clk_out;

	div_by_3_50 cd3(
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


		#400
		$finish;
	end
	
endmodule
