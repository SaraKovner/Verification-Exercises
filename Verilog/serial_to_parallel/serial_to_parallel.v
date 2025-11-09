module serial_to_parallel 
#(
	parameter WIDTH = 8, 
	parameter MSB_FIRST = 0
) (
	input clk,
    	input rst,
    	input load,
    	input serial_in,
    	output reg [WIDTH-1:0] parallel_out,
    	output reg data_valid
);
	
	reg [WIDTH-1:0] shift_reg;
	integer count;	
	
	always @(posedge clk or posedge rst)
	begin
		if(rst)
		begin
			shift_reg = 0;
			count = 0;
        		parallel_out= 0;
			data_valid = 0;			
		end
		else 
		begin	
			if(load)
			begin
				if(MSB_FIRST)
					shift_reg = {shift_reg[WIDTH-2:0], serial_in};						
				else
					shift_reg = {serial_in, shift_reg[WIDTH-1:1]};					     
						
				if(count == WIDTH)
				begin
    					parallel_out = shift_reg;	
					data_valid = 1;		
    					count = 0;			
				end
				else
				begin
					count = count + 1;
					data_valid = 0;	
				end
			end
			else
				count = 0;
		end
	end
endmodule
