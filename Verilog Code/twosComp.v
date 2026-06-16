module twosComp(
    input  [9:0] X,
    output [9:0] Y
);
    wire [10:0] d;

    assign d[0] = 1'b0;

    oneBitComp OB0(X[0], d[0], Y[0], d[1]);
    oneBitComp OB1(X[1], d[1], Y[1], d[2]);
    oneBitComp OB2(X[2], d[2], Y[2], d[3]);
    oneBitComp OB3(X[3], d[3], Y[3], d[4]);
    oneBitComp OB4(X[4], d[4], Y[4], d[5]);
    oneBitComp OB5(X[5], d[5], Y[5], d[6]);
    oneBitComp OB6(X[6], d[6], Y[6], d[7]);
    oneBitComp OB7(X[7], d[7], Y[7], d[8]);
    oneBitComp OB8(X[8], d[8], Y[8], d[9]);
    oneBitComp OB9(X[9], d[9], Y[9], d[10]);

endmodule