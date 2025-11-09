module tb_parallel_serial;
	parameter WIDTH = 8;
	
	reg clk;
	reg rst;


	reg load_parallel;
	reg [WIDTH-1:0] parallel_in;
	wire serial_out;
	
	reg load_serial;
	wire [WIDTH-1:0] parallel_out;
	wire data_valid;
	
	always #5 clk = ~clk; 


	parallel_to_serial pts (
    		.clk(clk),
    		.load(load_parallel),
    		.parallel_in(parallel_in),
    		.serial_out(serial_out)
	);

	serial_to_parallel #(
    		.WIDTH(WIDTH),
    		.MSB_FIRST(0) 
	) stp (
    		.clk(clk),
    		.rst(rst),
    		.load(load_serial),
    		.serial_in(serial_out),
    		.parallel_out(parallel_out),
    		.data_valid(data_valid)
	);

	task cheke;
	begin
   		if (parallel_out == parallel_in || ~data_valid)
      			$display("Test Passed: %b, %b", parallel_out, data_valid);
   		else
      			$display("Test Failed: expected %b, got %b", parallel_in, parallel_out);
	end
	endtask
	

	initial
	begin
		clk = 0;
		rst = 1;
		load_parallel = 0;
		load_serial = 0;
		parallel_in = 0;

		#10
		rst = 0;
        
		#20 
		
		$display("\n=== CASE 1: normal load ===");	
		parallel_in = 8'b10101010;
		@(posedge clk)
		load_parallel = 1;
		load_serial = 1;			
		@(posedge clk)
		load_parallel = 0;

		wait(data_valid);
		load_serial = 0;		
		cheke;

		#20
		cheke;

        	$display("\n=== CASE 2: load stays HIGH during shift ===");
		parallel_in = 8'b11001100;
    		@(posedge clk)
		load_parallel = 1;
		load_serial = 1;
    		@(posedge clk)		
		load_parallel = 0;
		
		wait(data_valid);
		load_serial = 0;	
		cheke;
		
		$display("\n=== CASE 3: another pattern ===");
		parallel_in = 8'b11110000;
        	@(posedge clk)
		load_parallel = 1;
		load_serial = 1;		
		@(posedge clk)
		load_parallel = 0;
		
		wait(data_valid);
		load_serial = 0;
        	cheke;

		#100
        	$display("\n=== TEST FINISHED ===");
		#30 $finish;
	end
endmodule
