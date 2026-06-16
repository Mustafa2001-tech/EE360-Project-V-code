module BCD2Binary(
    input  wire [11:0] bcd_in,
    input  wire        sign,
    output wire [10:0] binary_out
);
    // Internal wires
    wire [3:0]  hundreds, tens, ones;
    wire [9:0]  hundreds_x100;
    wire [7:0]  tens_x10;
    wire [9:0]  sum1, sum2;
    wire [10:0] final_result;
    wire        c1, c2, c3;

    // Step 1: Split BCD input into three 4-bit digits
    assign hundreds = bcd_in[11:8];
    assign tens     = bcd_in[7:4];
    assign ones     = bcd_in[3:0];

    // Step 2: Multiply hundreds by 100
    HundredMultiplier Hundred(
        .A(hundreds),
        .S(hundreds_x100),
        .c(c1)
    );

    // Step 3: Multiply tens by 10
    tensmultiplier Tens(
        .A(tens),
        .S(tens_x10),
        .c(c2)
    );

    // Step 4: Add tens_x10 result with ones using 7-bit adder
    adder_7bit a1(
        .A(tens_x10[6:0]),
        .B({3'b000, ones}),
        .Sum(sum1[6:0]),
        .Cout(sum1[7])
    );

    // Step 5: Add hundreds_x100 with sum1 using 10-bit adder
    adder_10bit a2(
        .A(hundreds_x100),
        .B({3'b000, sum1[6:0]}),
        .Sum(sum2),
        .Cout(c3)
    );

    // Step 6: Pass result and sign bit into MUX
    MUX multiplexer(
        .binary(sum2),
        .S(sign),
        .finalresult(binary_out)
    );

endmodule