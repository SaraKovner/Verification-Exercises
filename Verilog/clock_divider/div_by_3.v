module div_by_3 (input clk, rst, output clk_out);
    	reg [1:0] cnt;
    
    	always @ (posedge clk or posedge rst)
	begin
		if(rst)	
			cnt <= 2'b00;
		else
       			cnt <= cnt [1] ? 1'b0 : (cnt + 1'b1);
	end
    
    	assign clk_out = ~cnt [1];
endmodule

