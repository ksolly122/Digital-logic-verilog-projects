module counter
	#(parameter c_bits = (4),	//number of bits in the counter
	  parameter c_tc = (16))	(	//counter terminal count
	input clk,
	input en,
	input upDown,
	input pause,
	input loadCount,
	input [3:0] loadvalue,
	output [3:0] count,
	output tc_count
	);
	
	reg[3:0] count_r = 0;
	
	always @(posedge clk) begin
		
			if(~loadCount)  //loads the value
				
				if(loadvalue > c_tc)  //checks if load value > tc
					count_r <= c_tc;
				else
					count_r = loadvalue;
					
			else if(~pause)
				count_r <= count_r;
				
			else if(en)
			
				if(~upDown) //up or down counter
				
					if(count_r == c_tc)  //up counter part 
						count_r = 0;
					else
						count_r = count_r + 1;
					
				else
				
					if(count_r == 0)  //down counter part
						count_r <= c_tc;
					else
						count_r = count_r - 1;
					
				
			
		end
		
		
assign count = count_r;
assign tc_count = (upDown) ? (count_r == c_tc): (count == 0);

endmodule
