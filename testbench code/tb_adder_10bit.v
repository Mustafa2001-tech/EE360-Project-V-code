module tb_adder_10bit;
    reg [9:0] A, B;
    wire [9:0] Sum;
    wire Cout;

    adder_10bit uut(A, B, Sum, Cout);

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_adder_10bit);

        // Test 1: 0 + 0 = 0
        A = 10'd0; B = 10'd0; #10;
        
        // Test 2: 100 + 15 = 115
        A = 10'd100; B = 10'd15; #10;
        
        // Test 3: 500 + 59 = 559
        A = 10'd500; B = 10'd59; #10;
        
        // Test 4: 900 + 99 = 999 (Max Case)
        A = 10'd900; B = 10'd99; #10;

        $display("10-Bit Adder Simulation complete");
        $finish;
    end
endmodule