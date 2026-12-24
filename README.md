# VLSI Task 02: Write Verilog

A small synthesizable logic module for a simulated digital controller (Swynex VLSI Design Internship). All data is synthetic practice data.

## Module
`controller.v` implements `out = NOT reset AND enable AND input_a AND input_b`.

![Circuit diagram](circuit-diagram.png)

## Assumptions
These are my design assumptions; the task files do not define them.
- Combinational logic: no clock, no stored state.
- `reset` is active-high and forces `out = 0`.
- Inputs are single bits and must be 0 or 1.

## Changes from Task 01
- Baseline: the Task 01 module `controller.v`, with the same logic.
- Testbench now checks itself for a missing (undriven) input.
- Added synthesis with Yosys and a simulation of the synthesized netlist.

## Files
| File | Purpose |
|---|---|
| practice-data.csv | Original input (unchanged) |
| data-dictionary.csv | Field descriptions (unchanged) |
| controller.v | **Verilog source (main deliverable)** |
| controller_tb.v | Self-checking testbench |
| controller_synth.v | Synthesized netlist (output) |
| synthesis-log.txt | Yosys synthesis report |
| check_inputs.py | CSV input validator |
| synthetic-invalid-value.csv | Synthetic input for T03 |
| validation-results.csv | Expected vs observed results |
| test-log.txt | Test evidence |
| waveform.png | Simulation waveform |
| circuit-diagram.png | Logic diagram |

## Tools
Icarus Verilog 12.0, Yosys 0.33, Python 3.

## How to run
```
python3 check_inputs.py practice-data.csv
iverilog -Wall -o sim controller.v controller_tb.v
vvp sim
python3 check_inputs.py synthetic-invalid-value.csv
yosys -p "read_verilog controller.v; synth -top controller; check -assert; stat; write_verilog -noattr controller_synth.v"
```
The invalid-value check is expected to fail with exit code 1.

## Waveform (16 practice cases)
![Waveform](waveform.png)

## Limitations
- No timing analysis or hardware test; synthesis uses generic gates, not a specific FPGA or library.
- The logic was derived from the practice data.
- `x` for a missing input is simulation behaviour; real hardware always reads 0 or 1.
- With `reset = 1` or another input at 0, a missing input can be masked and `out` is 0.
