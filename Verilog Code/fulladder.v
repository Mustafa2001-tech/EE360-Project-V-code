module fulladder(
    input x, y, z,
    output s, c
);
    wire s1, c1, c2;

    halfadder HA1(x, y, s1, c1);
    halfadder HA2(s1, z, s, c2);
    or G1(c, c1, c2);

endmodule