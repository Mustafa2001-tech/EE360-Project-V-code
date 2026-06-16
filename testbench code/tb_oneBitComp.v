module tb_oneBitComp;
    reg xi, di;
    wire yi, d_out;

    oneBitComp uut(xi, di, yi, d_out);

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_oneBitComp);

        // Case 1: Pass through (xi=0, di=0)
        xi = 0; di = 0; #10;
        
        // Case 2: Pass through (xi=1, di=0)
        xi = 1; di = 0; #10;
        
        // Case 3: Start flipping (xi=0, di=1)
        xi = 0; di = 1; #10;
        
        // Case 4: Continue flipping (xi=1, di=1)
        xi = 1; di = 1; #10;

        $display("1-Bit Complement Simulation complete");
        $finish;
    end
endmodule