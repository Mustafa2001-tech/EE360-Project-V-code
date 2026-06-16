// Building Blocks
module halfadder(input x, y, output s, c);
    xor G1(s, x, y); and G2(c, x, y);
endmodule

module fulladder(input x, y, z, output s, c);
    wire s1, c1, c2;
    halfadder HA1(x, y, s1, c1);
    halfadder HA2(s1, z, s, c2);
    or G1(c, c1, c2);
endmodule

module tensmultiplier(input [3:0] A, output [9:0] S, output c);
    wire c1, c2, c3;
    halfadder HA1(A[0], A[2], S[3], c1);
    fulladder FA1(A[1], A[3], c1, S[4], c2);
    halfadder HA2(A[2], c2, S[5], c3);
    halfadder HA3(A[3], c3, S[6], c);
    assign S[0]=0; assign S[1]=A[0]; assign S[2]=A[1];
    assign S[7]=0; assign S[8]=0; assign S[9]=0;
endmodule

module HundredMultiplier(input [3:0] A, output [9:0] S, output c);
    wire c1, c2, c3, c4;
    halfadder HA1(A[0], A[3], S[5], c1);
    fulladder FA1(A[0], A[1], c1, S[6], c2);
    fulladder FA2(A[1], A[2], c2, S[7], c3);
    fulladder FA3(A[2], A[3], c3, S[8], c4);
    halfadder HA2(A[3], c4, S[9], c);
    assign S[0]=0; assign S[1]=0; assign S[2]=A[0]; assign S[3]=A[1]; assign S[4]=A[2];
endmodule

module adder_7bit(input [6:0] A, B, output [6:0] Sum, output Cout);
    wire [6:0] Carry;
    fulladder FA0(A[0], B[0], 1'b0, Sum[0], Carry[0]);
    fulladder FA1(A[1], B[1], Carry[0], Sum[1], Carry[1]);
    fulladder FA2(A[2], B[2], Carry[1], Sum[2], Carry[2]);
    fulladder FA3(A[3], B[3], Carry[2], Sum[3], Carry[3]);
    fulladder FA4(A[4], B[4], Carry[3], Sum[4], Carry[4]);
    fulladder FA5(A[5], B[5], Carry[4], Sum[5], Carry[5]);
    fulladder FA6(A[6], B[6], Carry[5], Sum[6], Cout);
endmodule

module adder_10bit(input [9:0] A, B, output [9:0] Sum, output Cout);
    wire [9:0] Carry;
    fulladder FA0(A[0], B[0], 1'b0, Sum[0], Carry[0]);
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

module oneBitComp(input xi, di, output yi, d_out);
    xor G1(yi, xi, di); or G2(d_out, xi, di);
endmodule

module twosComp(input [9:0] X, output [9:0] Y);
    wire [10:0] d; assign d[0] = 1'b0;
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

module MUX(input [9:0] binary, input S, output [10:0] finalresult);
    wire [9:0] twoscomp_result, notS_bus, S_bus, selected;
    twosComp twos_inst(binary, twoscomp_result);
    
    // Explicit gates instead of loops for better tool compatibility
    and (notS_bus[0], ~S, binary[0]); and (notS_bus[1], ~S, binary[1]);
    and (notS_bus[2], ~S, binary[2]); and (notS_bus[3], ~S, binary[3]);
    and (notS_bus[4], ~S, binary[4]); and (notS_bus[5], ~S, binary[5]);
    and (notS_bus[6], ~S, binary[6]); and (notS_bus[7], ~S, binary[7]);
    and (notS_bus[8], ~S, binary[8]); and (notS_bus[9], ~S, binary[9]);

    and (S_bus[0], S, twoscomp_result[0]); and (S_bus[1], S, twoscomp_result[1]);
    and (S_bus[2], S, twoscomp_result[2]); and (S_bus[3], S, twoscomp_result[3]);
    and (S_bus[4], S, twoscomp_result[4]); and (S_bus[5], S, twoscomp_result[5]);
    and (S_bus[6], S, twoscomp_result[6]); and (S_bus[7], S, twoscomp_result[7]);
    and (S_bus[8], S, twoscomp_result[8]); and (S_bus[9], S, twoscomp_result[9]);

    or (selected[0], notS_bus[0], S_bus[0]); or (selected[1], notS_bus[1], S_bus[1]);
    or (selected[2], notS_bus[2], S_bus[2]); or (selected[3], notS_bus[3], S_bus[3]);
    or (selected[4], notS_bus[4], S_bus[4]); or (selected[5], notS_bus[5], S_bus[5]);
    or (selected[6], notS_bus[6], S_bus[6]); or (selected[7], notS_bus[7], S_bus[7]);
    or (selected[8], notS_bus[8], S_bus[8]); or (selected[9], notS_bus[9], S_bus[9]);

    assign finalresult = {S, selected};
endmodule

module BCD2Binary(
    input [11:0] bcd_in,
    input sign,
    output [10:0] binary_out
);
    wire [3:0] hundreds, tens, ones;
    assign hundreds = bcd_in[11:8];
    assign tens     = bcd_in[7:4];
    assign ones     = bcd_in[3:0];

    wire [9:0] h_x100, t_x10;
    wire [9:0] sum1, sum2;
    wire c1, c2, c3;

    HundredMultiplier HM(hundreds, h_x100, c1);
    tensmultiplier TM(tens, t_x10, c2);

    adder_7bit A1(t_x10[6:0], {3'b000, ones}, sum1[6:0], sum1[7]);
    adder_10bit A2(h_x100, {3'b000, sum1[6:0]}, sum2, c3);

    MUX final_mux(sum2, sign, binary_out);
endmodule