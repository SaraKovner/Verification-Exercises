package my_classes;
	class generator #(parameter NUM_ITEMS = 10);
   		rand logic [NUM_ITEMS-1:0] [7:0] parallel_in_gen;
		constraint c_parallel_gen {
			foreach (parallel_in_gen[i]) parallel_in_gen[i] inside {[0:2**8]}; 
      	}	
	endclass : generator

	class driver #(parameter NUM_ITEMS = 10);
		virtual interface intf_PTS vif;
		generator #(NUM_ITEMS) gen;

		function new(virtual interface intf_PTS aif);
			this.vif =  aif;
			gen = new();
			void'(gen.randomize());
		endfunction 

		task automatic start();
   			int item_cntr = 0;
			
      			// Give legal initial state to all inputs at time = 0
      			vif.drv_cb.load <= '0;
      			vif.drv_cb.parallel_in <= '0; // not strictly required. But cleaner
      			@(posedge vif.rstn); // wait for reset to be raised
      			repeat (5) @ (posedge vif.clk); 

      			repeat(NUM_ITEMS) 
			begin
	 			@ (posedge vif.clk); // Good to ensure that drive at a clock edge. 
	 			//#1; // We won't discuss this here, but is required 
	 			vif.drv_cb.load <= '1;
	 			vif.drv_cb.parallel_in <= gen.parallel_in_gen[item_cntr++];
	 			@ (posedge vif.clk);
	 			//#1 
				vif.drv_cb.load <= '0;	 
	 
	 			// Design assumption is that no new parallel data while is being serialized
	 			repeat (8) @(posedge vif.clk);
	 
      			end // repeat (NUM_ITEMS)
			
      			repeat (10) @(posedge vif.clk);  // flush time for design
		endtask : start
	endclass : driver

	class monitor #(parameter NUM_ITEMS = 10);
		reg [NUM_ITEMS-1:0] [7:0] parallel_in_mon;
   		int mon_item_cnt;
   
   		reg [NUM_ITEMS-1:0] [7:0] serial_in_mon;
   		int mon_cycle_cnt; 

		virtual interface intf_PTS vif;
			
		function new(virtual interface intf_PTS aif);
			this.vif = aif;
			mon_item_cnt = 0;
			mon_cycle_cnt = 0; 
		endfunction 	

		task automatic start();
			forever begin // monitor is always on. Never controls simulation execution
	 			@ (posedge vif.clk);
	 			if (vif.load == 1'b1) begin
	    				parallel_in_mon [mon_item_cnt] <= vif.parallel_in;
	 
					`ifdef MONITOR_LOG_ON
	 				$display ("TIME [%0t] : ITEM %0d : Received parallel in: %h", $time (), mon_item_cnt, vif.parallel_in);	 
					`endif
	 
	    				@(posedge vif.clk); // According to design spec, serial output starts on next cycle
		    			mon_cycle_cnt = 0;	 
		    			repeat (8) begin
		       				serial_in_mon [mon_item_cnt] [mon_cycle_cnt++] <= vif.serial_out;
						`ifdef MONITOR_LOG_ON	        
	 	      				$display ("TIME [%0t] : Received serial out [%0d] = %b", $time (), (mon_cycle_cnt - 1), vif.serial_out );	    
						`endif	    
	 		      
						@ (posedge vif.clk); // move to next serial output	    
	   	 			end
	    	
					++mon_item_cnt;
	 			end // if (load == 1'b1)	 	 
      			end // forever begin    
		endtask : start
	endclass : monitor

	/*class out_monitor;
		
	endclass : out_monitor*/

	class ref_model;
		
	endclass : ref_model
	
	class scoreboard #(parameter NUM_ITEMS = 10);
		int error_cnt;
		monitor mon;
		function new(monitor m);
			error_cnt = 0;
			this.mon = m;
		endfunction 

		task automatic start();
			for (int i = 0; i < NUM_ITEMS; i++) 
			begin
				for (int j =0; j < 8; j++) // order of output starts from LSB
				begin	
					if (mon.serial_in_mon [i] [j] !== mon.parallel_in_mon [i] [j]) 
					begin  // use !== to capture 'x'
	      					$error ("Error in item %0d, bit %0d : EXPECTED : %b, ACTUAL : %b", i, j, mon.parallel_in_mon [i] [j], mon.serial_in_mon [i] [j]);
	      					error_cnt++;
	   				end
      				end
			end
	
     	 		if (error_cnt != 0) $display ("TEST FAIL. %d errors", error_cnt);
    	  		else $display ("\n\nTEST PASS\n\n");
		endtask : start
	endclass : scoreboard
endpackage

