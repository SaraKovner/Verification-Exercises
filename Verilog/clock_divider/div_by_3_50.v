module div_by_3_50 (input clk, rst, output clk_out);
    	reg [1:0] cnt;
    	reg neg_shift;
    	wire clk_33;

    	always @ (posedge clk or posedge rst)
	begin
		if(rst)
			cnt <= 0;
		else
       			cnt <= cnt [1] ? 1'b0 : (cnt + 1'b1);
	end
    
	assign clk_33 = cnt [1]; 
      
    	always @ (negedge clk or posedge rst)
	begin
		if(rst)
			neg_shift <= 0;
		else
           		neg_shift <= clk_33;
	end	

    	assign clk_out = clk_33 | neg_shift;
endmodule


