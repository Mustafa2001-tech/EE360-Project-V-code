module tb_adder_7bit;
    reg [6:0] A, B;
    wire [6:0] Sum;
    wire Cout;

    adder_7bit uut(A, B, Sum, Cout);

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_adder_7bit);

        // Test 1: 0 + 0 = 0
        A = 7'd0; B = 7'd0; #10;
        
        // Test 2: 10 + 5 = 15
        A = 7'd10; B = 7'd5; #10;
        
        // Test 3: 50 + 9 = 59
        A = 7'd50; B = 7'd9; #10;
        
        // Test 4: 90 + 9 = 99 (Max Case)
        A = 7'd90; B = 7'd9; #10;

        $display("7-Bit Adder Simulation complete");
        $finish;
    end
endmodule