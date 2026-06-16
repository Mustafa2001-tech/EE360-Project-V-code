module tb_tensmultiplier;
    reg [3:0] A;
    wire [9:0] S;
    wire c;

    tensmultiplier uut(A, S, c);

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_tensmultiplier);

        // 0 x 10 = 0
        A = 4'd0; #10;
        // 1 x 10 = 10
        A = 4'd1; #10;
        // 3 x 10 = 30
        A = 4'd3; #10;
        // 5 x 10 = 50
        A = 4'd5; #10;
        // 9 x 10 = 90
        A = 4'd9; #10;

        $finish;
    end
endmodule