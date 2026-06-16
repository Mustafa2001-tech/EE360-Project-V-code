module MUX(
    input  [9:0] binary,
    input  S,
    output [10:0] finalresult
);
    wire [9:0] twoscomp_result;
    wire [9:0] selected;
    wire [9:0] notS_bus;
    wire [9:0] S_bus;

    twosComp twos_Complement_inst(
        .X(binary),
        .Y(twoscomp_result)
    );

    and G0(notS_bus[0], ~S, binary[0]);
    and G1(notS_bus[1], ~S, binary[1]);
    and G2(notS_bus[2], ~S, binary[2]);
    and G3(notS_bus[3], ~S, binary[3]);
    and G4(notS_bus[4], ~S, binary[4]);
    and G5(notS_bus[5], ~S, binary[5]);
    and G6(notS_bus[6], ~S, binary[6]);
    and G7(notS_bus[7], ~S, binary[7]);
    and G8(notS_bus[8], ~S, binary[8]);
    and G9(notS_bus[9], ~S, binary[9]);

    and G10(S_bus[0], S, twoscomp_result[0]);
    and G11(S_bus[1], S, twoscomp_result[1]);
    and G12(S_bus[2], S, twoscomp_result[2]);
    and G13(S_bus[3], S, twoscomp_result[3]);
    and G14(S_bus[4], S, twoscomp_result[4]);
    and G15(S_bus[5], S, twoscomp_result[5]);
    and G16(S_bus[6], S, twoscomp_result[6]);
    and G17(S_bus[7], S, twoscomp_result[7]);
    and G18(S_bus[8], S, twoscomp_result[8]);
    and G19(S_bus[9], S, twoscomp_result[9]);

    or OR0(selected[0], notS_bus[0], S_bus[0]);
    or OR1(selected[1], notS_bus[1], S_bus[1]);
    or OR2(selected[2], notS_bus[2], S_bus[2]);
    or OR3(selected[3], notS_bus[3], S_bus[3]);
    or OR4(selected[4], notS_bus[4], S_bus[4]);
    or OR5(selected[5], notS_bus[5], S_bus[5]);
    or OR6(selected[6], notS_bus[6], S_bus[6]);
    or OR7(selected[7], notS_bus[7], S_bus[7]);
    or OR8(selected[8], notS_bus[8], S_bus[8]);
    or OR9(selected[9], notS_bus[9], S_bus[9]);

    assign finalresult = {S, selected};

endmodule