// CPEN 230L lab 8 part 2, JK flip flop test on DE2-115 board
// Kolby Solomon, 10/27/2022

module JK_FlipFlop_top (
  input  [1:0] SW,      // nPr, nClr
  input  [2:0] KEY,     // ~Clk, ~J, ~K
  output [1:0] LEDG );  // Q, Qn

  JK_FlipFlop JK1 (SW[0], SW[1], KEY[0], KEY[1], KEY[2], LEDG[0], LEDG[1]);

endmodule
