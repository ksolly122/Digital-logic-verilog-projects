// CPEN 230L lab 7 part 3, mux3w_5to1 and oct7seg complete circuit
// Kolby Solomon, 10/20/2022

module mux_disp_top (
  input  [17:0] SW,      // 18 switches
  output [6:0] HEX0);    // 7-seg display

  wire [2:0] dispDrv;

  mux3w_5to1 mux ([2:0] dispDrv, [17:0] SW);

  oct7seg char0 ([6:0] HEXO, [2:0] dispDrv);

endmodule
