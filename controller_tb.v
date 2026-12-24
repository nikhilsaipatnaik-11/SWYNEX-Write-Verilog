`timescale 1ns/1ns
// Self-checking testbench: all rows of practice-data.csv, then a missing-input case.
module controller_tb;
    reg reset, enable, input_a, input_b;
    wire out;
    integer fd, n, r, en, a, b, exp_v, pass, fail;
    reg [8*200:1] header;
    reg [8*8:1] id;

    controller dut (.reset(reset), .enable(enable), .input_a(input_a), .input_b(input_b), .out(out));

    initial begin
        $dumpfile("waveform.vcd");
        $dumpvars(0, controller_tb.reset, controller_tb.enable, controller_tb.input_a, controller_tb.input_b, controller_tb.out);
        pass = 0; fail = 0;
        fd = $fopen("practice-data.csv", "r");
        if (fd == 0) begin $display("ERROR: cannot open practice-data.csv"); $finish; end
        n = $fgets(header, fd);
        while (!$feof(fd)) begin
            n = $fscanf(fd, "%3s,%d,%d,%d,%d,%d\n", id, r, en, a, b, exp_v);
            if (n == 6) begin
                reset = r; enable = en; input_a = a; input_b = b;
                #10;
                if (out === exp_v[0]) pass = pass + 1; else fail = fail + 1;
                $display("%0s reset=%b enable=%b a=%b b=%b expected=%0d observed=%b %s",
                         id, reset, enable, input_a, input_b, exp_v, out,
                         (out === exp_v[0]) ? "PASS" : "FAIL");
            end
        end
        $fclose(fd);
        $display("T01 normal input: %0d passed, %0d failed", pass, fail);

        // Synthetic missing input: input_b left undriven (z). The output must be unknown (x).
        reset = 0; enable = 1; input_a = 1; input_b = 1'bz;
        #10;
        $display("T02 missing input: b=%b expected=x observed=%b %s",
                 input_b, out, (out === 1'bx) ? "PASS" : "FAIL");
        $finish;
    end
endmodule
