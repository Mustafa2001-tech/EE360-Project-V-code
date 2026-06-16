module oneBitComp(
    input  xi,
    input  di,
    output yi,
    output do
);
    xor G1(yi, xi, di);
    or  G2(do, xi, di);

endmodule