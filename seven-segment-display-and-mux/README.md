# Seven-Segment Display and Multiplexer Design

## Overview
This Verilog project combines a 5-to-1 multiplexer with seven-segment display decoding logic. It includes a top-level design and testbench for simulating how multiple inputs can be selected and displayed.

## What It Does
- Implements a 5-to-1 multiplexer in Verilog
- Decodes values for seven-segment display output
- Connects the mux and decoder in a top-level design
- Includes a testbench for simulation

## Files
- `display_decoder.v` - display decoding logic
- `mux3w_5to1.v` - multiplexer implementation
- `mux_disp_top.v` - top-level integrated design
- `mux_disp_top_tb.v` - simulation testbench
- `oct7seg.v` - segment mapping support module
- `docs/` - supporting diagrams/screenshots kept for reference

## Skills Demonstrated
- Verilog
- Combinational logic
- Module integration
- Seven-segment display control
- Testbench-based verification
