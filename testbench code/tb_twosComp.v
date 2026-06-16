module tb_twosComp;
    reg [9:0] X;
    wire [9:0] Y;

    twosComp uut(X, Y);

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_twosComp);

        // Test 1: Binary 226 (0011100010)
        // Expected 2's Complement: 1100011110
        X = 10'd226; #10;

        // Test 2: Binary 1 (0000000001)
        // Expected 2's Complement: 1111111111
        X = 10'd1; #10;

        $display("2's Complement Simulation complete");
        $finish;
    end
endmodule