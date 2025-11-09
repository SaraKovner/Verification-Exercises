
module edge_detector #(parameter EDGE_TYPE = 1) (
	input clk, rst, signal,
	output reg pulse
);
	reg prev_signal;
				
	always @(posedge clk or posedge rst)
	begin
		if(rst)
		begin
			prev_signal = 0;
			pulse = 0;
		end
		else 
		begin
			if(EDGE_TYPE)
				pulse = (signal & ~prev_signal); //0->1
			else
				pulse = (~signal & prev_signal); //1->0
			prev_signal = signal;		
		end
	end
endmodule
