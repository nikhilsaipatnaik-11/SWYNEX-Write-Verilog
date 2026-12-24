`timescale 1ns/1ns
// Combinational controller logic (no clock). reset is active-high and overrides all inputs.
module controller (
    input  wire reset,
    input  wire enable,
    input  wire input_a,
    input  wire input_b,
    output wire out
);
    assign out = ~reset & enable & input_a & input_b;
endmodule
