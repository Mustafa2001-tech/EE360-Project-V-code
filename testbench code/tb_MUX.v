module tb_MUX;
    reg [9:0] binary;
    reg S;
    wire [10:0] finalresult;

    MUX uut(binary, S, finalresult);

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_MUX);

        // Test 1: S=0 (Positive), Binary = 226
        binary = 10'd226; S = 0; #10;

        // Test 2: S=1 (Negative), Binary = 226
        // Expected result: Sign bit (1) + 2's Complement of 226
        binary = 10'd226; S = 1; #10;

        $display("Multiplexer Simulation complete");
        $finish;
    end
endmodule