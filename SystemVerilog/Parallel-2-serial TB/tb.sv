import my_classes::*;

module tb;
   	reg clk;
   	reg rstn = 0;

   	intf_PTS bus(.clk(clk), .rstn(rstn));

   	driver d = new(bus);
   	monitor m = new(bus);
   	scoreboard s = new(m);

   	parallel_to_serial dut (
      		.rstn(rstn),
      		.bus (bus)
   	);

   	initial begin
      		clk = 0;
      		forever #10ns clk = ~clk;
   	end

   	initial begin
      		#3ns rstn = 1;
   	end


	initial begin
		fork
				d.start();     // run the driver
				m.start();     // run the monitor (never ends by itself)
			join_any          // continue when the first process finishes (driver)
		disable fork;     // stop the remaining forked processes (optional, to kill monitor)
			s.start();        // now run the scoreboard after driver is done
	end

   	initial begin
      		#5000ns;
      		$display("Timeout – simulation finished");
      		$finish;
   	end

endmodule



