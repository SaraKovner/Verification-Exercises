module parallel_to_serial (
	intf_PTS bus
);
	reg [7:0] shift_register;

	always_ff @ (posedge bus.clk) 
	begin	
		for (int i = 0; i < 7; i++)
     			shift_register [i] <= bus.load ? bus.parallel_in [i] : shift_register [i+1];
  			shift_register [7] <= bus.parallel_in [7];
 			// A more “standard” approach would be (Why didn’t I do that?) :
 			// shift_register [7:0] <= load ? parallel_in : {1’b0,shift_register [7:1]};
	end
	
	assign bus.serial_out = (!rstn) ? '0 : shift_register [0];
endmodule

