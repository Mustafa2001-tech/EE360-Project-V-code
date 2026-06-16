module HundredMultiplier(
    input  [3:0] A,
    output [9:0] S,
    output c
);
    wire c1, c2, c3, c4;

    halfadder HA1(A[0], A[3], S[5], c1);
    fulladder FA1(A[0], A[1], c1, S[6], c2);
    fulladder FA2(A[1], A[2], c2, S[7], c3);
    fulladder FA3(A[2], A[3], c3, S[8], c4);
    halfadder HA2(A[3], c4, S[9], c);

    assign S[0] = 0;
    assign S[1] = 0;
    assign S[2] = A[0];
    assign S[3] = A[1];
    assign S[4] = A[2];

endmodule