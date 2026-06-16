module tb_halfadder;
    reg x, y;
    wire s, c;

    halfadder uut(x, y, s, c);

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_halfadder);

        x = 0; y = 0; #10;
        x = 0; y = 1; #10;
        x = 1; y = 0; #10;
        x = 1; y = 1; #10;

        $finish;
    end
endmodule