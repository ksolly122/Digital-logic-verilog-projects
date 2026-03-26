module upDownCounter_top(

	input KEY0,
	input KEY3,
	input CLOCK_50,
	input [17:9] SW,
	output [6:0] HEX1,
	output [6:0] HEX2,
	output [6:0] HEX3,
	output [6:0] HEX4,
	output [6:0] HEX5);
	
	wire clean_stop;
	wire clean_load;
	wire [3:0] cnt1;
	wire [3:0] cnt2;
	wire [3:0] cnt3;
	wire [3:0] cnt4; 
	wire [3:0] cnt5;	
	
	
	debouncer db1(
		.clk_i 	(CLOCK_50),
		.noisy_i	(KEY0),
		.clean_o	(clean_load)
		);
		
	debouncer db2(
		.clk_i	(CLOCK_50),
		.noisy_i	(KEY3),
		.clean_o	(clean_stop)
		);
		
	connect #(
		.stage0(16),			//hex is 14, dec is 16
		.stage0_tc(49999),		//hex is 12207, dec is 49999
		.stage1(4),			//hex is 16, dec is 9
		.stage1_tc(9)			
		) count(
		
		.clk				(CLOCK_50),
		.pause			(clean_stop),
		.upDown			(SW[9]),
		.loadCount			(clean_load),
		.loadVal1			(SW[13:10]),
		.loadVal2			(SW[17:14]),
		.count_1			(cnt1),
		.count_2			(cnt2),
		.count_3			(cnt3),
		.count_4			(cnt4),
		.count_5			(cnt5)
		);
		
	hex7seg2 disp5(
		.c_i 		(cnt5),
		.disp_o	(HEX5)
		);
		
	hex7seg disp4(
		.c_i 		(cnt4),
		.disp_o	(HEX4)
		);
	
	hex7seg disp3(
		.c_i 		(cnt3),
		.disp_o	(HEX3)
		);
	
	hex7seg disp2(
		.c_i 		(cnt2),
		.disp_o	(HEX2)
		);
	
	hex7seg disp1(
		.c_i 		(cnt1),
		.disp_o	(HEX1)
		);	
	
		
endmodule
