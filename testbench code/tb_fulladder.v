module tb_fulladder;
    reg x, y, z;
    wire s, c;

    fulladder uut(x, y, z, s, c);

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_fulladder);

        x=0; y=0; z=0; #10;
        x=0; y=0; z=1; #10;
        x=0; y=1; z=0; #10;
        x=0; y=1; z=1; #10;
        x=1; y=0; z=0; #10;
        x=1; y=0; z=1; #10;
        x=1; y=1; z=0; #10;
        x=1; y=1; z=1; #10;

        $finish;
    end
endmodule