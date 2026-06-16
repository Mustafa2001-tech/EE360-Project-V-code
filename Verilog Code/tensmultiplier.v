module tensmultiplier(
    input  [3:0] A,
    output [9:0] S,
    output c
);
    wire c1, c2, c3;

    halfadder HA1(A[0], A[2], S[3], c1);
    fulladder FA1(A[1], A[3], c1, S[4], c2);
    halfadder HA2(A[2], c2, S[5], c3);
    halfadder HA3(A[3], c3, S[6], c);

    assign S[0] = 0;
    assign S[1] = A[0];
    assign S[2] = A[1];
    assign S[7] = 0;
    assign S[8] = 0;
    assign S[9] = 0;

endmodule