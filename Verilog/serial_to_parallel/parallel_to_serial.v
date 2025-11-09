module parallel_to_serial
(
	input clk,
       	input rst,	
	input load,
	input [7:0] parallel_in,
	output serial_out
);
	integer i;
	reg [7:0] shift_register;
	always @ (posedge clk or posedge rst) 
	begin
		if(rst)
			shift_register <= 0;
		else
		begin
   			for (i = 0; i < 7; i= i+1)
      				shift_register [i] <= load ? parallel_in [i] : shift_register [i+1];
   			shift_register [7] <= parallel_in [7];
  		// A more “standard” approach would be (Why didn’t I do that?) : 
  		// shift_register [7:0] <= load ? parallel_in : {1’b0,shift_register [7:1]};
		end
	end
	assign serial_out = shift_register [0];
endmodule

