module tb_HundredMultiplier;
    reg [3:0] A;
    wire [9:0] S;
    wire c;

    HundredMultiplier uut(A, S, c);

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_HundredMultiplier);

        // Test 0: 0 x 100 = 0
        A = 4'd0; #10;
        
        // Test 1: 1 x 100 = 100
        A = 4'd1; #10;
        
        // Test 2: 5 x 100 = 500
        A = 4'd5; #10;
        
        // Test 3: 9 x 100 = 900
        A = 4'd9; #10;

        $display("100x Multiplier Simulation complete");
        $finish;
    end
endmodule