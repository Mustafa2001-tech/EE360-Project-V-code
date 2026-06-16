module tb_BCD2Binary;
    reg [11:0] bcd_in;
    reg sign;
    wire [10:0] binary_out;

    BCD2Binary uut(
        .bcd_in(bcd_in), 
        .sign(sign), 
        .binary_out(binary_out)
    );

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_BCD2Binary);

        // Test 1: +226
        bcd_in = 12'h226; sign = 0; #10;

        // Test 2: -226
        bcd_in = 12'h226; sign = 1; #10;

        // Test 3: +999
        bcd_in = 12'h999; sign = 0; #10;

        // Test 4: -999
        bcd_in = 12'h999; sign = 1; #10;

        $display("Full Simulation Complete");
        $finish;
    end
endmodule