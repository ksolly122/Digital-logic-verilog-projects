module connect #(parameter stage0 = 16,
					parameter stage0_tc = 49999,
					parameter stage1 = 4,
					parameter stage1_tc = 16) (
	input clk,
	input enable,
	input upDown,
	input pause,
	input loadCount,
	input [3:0] loadVal1,
	input [3:0] loadVal2,
	output [3:0] count_1,
	output [3:0] count_2,
	output [3:0] count_3,
	output [3:0] count_4,
	output [3:0] count_5
	);
	
	wire [4:0] tc;
	
	cntrStage #(
		.cntr_bits_p(stage0),
		.cntr_tc_p(stage0_tc)) updateCounter(
		
		.clk_i		(clk),
		.enable_i	(1),
		.term_cnt_o	(tc[0]),
		.count_o		());
		
	counter#(
		.c_bits(stage1),
		.c_tc(stage1_tc))		

		digitCount0 (
		
		.clk			(clk),
		.en			(tc[0]),
		.upDown		(upDown),
		.pause		(pause),
		.loadCount	(loadCount),
		.loadvalue	(0),
		.count		(count_1),
		.tc_count	(tc[1]));
		
	counter#(
		.c_bits(stage1),
		.c_tc(stage1_tc))		digitCount1 (
		
		.clk			(clk),
		.en			(tc[0] & tc[1]),
		.upDown		(upDown),
		.pause		(pause),
		.loadCount	(loadCount),
		.loadvalue	(0),
		.count		(count_2),
		.tc_count	(tc[2]));
		
	counter#(
		.c_bits(stage1),
		.c_tc(stage1_tc))		digitCount2 (
		
		.clk			(clk),
		.en			(tc[0] & tc[1] & tc[2]),
		.upDown		(upDown),
		.pause		(pause),
		.loadCount	(loadCount),
		.loadvalue	(0),
		.count		(count_3),
		.tc_count	(tc[3]));
		
	counter#(
		.c_bits(stage1),
		.c_tc(stage1_tc))		digitCount3 (
		
		.clk			(clk),
		.en			(tc[0] & tc[1] & tc[2] & tc[3]),
		.upDown		(upDown),
		.pause		(pause),
		.loadCount	(loadCount),
		.loadvalue	(loadVal1),
		.count		(count_4),
		.tc_count	(tc[4]));
		
		
	counter#(
		.c_bits(stage1),
		.c_tc(stage1_tc))		digitCount4 (
		
		.clk			(clk),
		.en			(tc[0] & tc[1] & tc[2] & tc[3] & tc[4]),
		.upDown		(upDown),
		.pause		(pause),
		.loadCount	(loadCount),
		.loadvalue	(loadVal2),
		.count		(count_5),
		.tc_count	());
		
	endmodule
