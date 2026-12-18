// Use the standard cell wrappers to be portable between PDKs
module frac_lut4_arith (
    input  wire [0:3]  in,
    input  wire [0:0]  cin,
    output wire [0:1]  lut3_out,
    output wire [0:0]  lut4_out,
    output wire [0:0]  cout,
    input  wire [0:15] sram,
    input  wire [0:1]  mode_i
);

    wire [0:1] lut2_out;
    wire [0:0] arith_in2;

    wire [0:0] sel3;
    wire [0:0] sel3_inv;

    wire [0:0] in0_inv;
    wire [0:0] in1_inv;
    wire [0:0] arith_in2_inv;

    wire [0:0] in0_buf;
    wire [0:0] in1_buf;
    wire [0:0] arith_in2_buf;
    wire [0:0] sel3_buf;

    // Arithmetic input selection
    assign arith_in2 = mode_i[0] ? cin : in[2];

    // LUT mode selection
    OR2_HVT_WRAPPER or2_0 (
        .in0_i (mode_i[1]),
        .in1_i (in[3]),
        .out_o (sel3)
    );

    // Input inversions
    INV_HVT_WRAPPER inv_0 (
        .in_i  (in[0]),
        .out_no(in0_inv)
    );

    INV_HVT_WRAPPER inv_1 (
        .in_i  (in[1]),
        .out_no(in1_inv)
    );

    INV_HVT_WRAPPER inv_2 (
        .in_i  (arith_in2),
        .out_no(arith_in2_inv)
    );

    INV_HVT_WRAPPER inv_3 (
        .in_i  (sel3),
        .out_no(sel3_inv)
    );

    // Input buffers
    BUFD2_HVT_WRAPPER buf_0 (
        .in_i (in[0]),
        .out_o(in0_buf)
    );

    BUFD2_HVT_WRAPPER buf_1 (
        .in_i (in[1]),
        .out_o(in1_buf)
    );

    BUFD2_HVT_WRAPPER buf_2 (
        .in_i (arith_in2),
        .out_o(arith_in2_buf)
    );

    BUFD2_HVT_WRAPPER buf_3 (
        .in_i (sel3),
        .out_o(sel3_buf)
    );

    // LUT multiplexer hierarchy
    frac_lut4_mux frac_lut4_mux_0 (
        .in      (sram[0:15]),
        .sram    ({in0_buf, in1_buf, arith_in2_buf, sel3_buf}),
        .sram_inv({in0_inv, in1_inv, arith_in2_inv, sel3_inv}),
        .lut2_out(lut2_out),
        .lut3_out(lut3_out),
        .lut4_out(lut4_out)
    );

    // Carry output selection
    assign cout[0] = lut2_out[0] ? cin[0] : lut2_out[1];

endmodule

