module adder_10bit(
    input  [9:0] A,
    input  [9:0] B,
    output [9:0] Sum,
    output Cout
);
    wire [9:0] Carry;

    fulladder FA0(A[0], B[0], 1'b0,    Sum[0], Carry[0]);
    fulladder FA1(A[1], B[1], Carry[0], Sum[1], Carry[1]);
    fulladder FA2(A[2], B[2], Carry[1], Sum[2], Carry[2]);
    fulladder FA3(A[3], B[3], Carry[2], Sum[3], Carry[3]);
    fulladder FA4(A[4], B[4], Carry[3], Sum[4], Carry[4]);
    fulladder FA5(A[5], B[5], Carry[4], Sum[5], Carry[5]);
    fulladder FA6(A[6], B[6], Carry[5], Sum[6], Carry[6]);
    fulladder FA7(A[7], B[7], Carry[6], Sum[7], Carry[7]);
    fulladder FA8(A[8], B[8], Carry[7], Sum[8], Carry[8]);
    fulladder FA9(A[9], B[9], Carry[8], Sum[9], Cout);

endmodule