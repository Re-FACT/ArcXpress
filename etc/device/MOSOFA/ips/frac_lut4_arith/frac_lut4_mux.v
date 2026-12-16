// Use the standard cell wrappers to be portable between PDKs
module frac_lut4_mux (
    input  wire [0:15] in,
    input  wire [0:3]  sram,
    input  wire [0:3]  sram_inv,
    output wire [0:1]  lut2_out,
    output wire [0:1]  lut3_out,
    output wire [0:0]  lut4_out
);

    // Level 1: 16-to-8
    wire [0:7] mux_l1;

    // Level 2: 8-to-4
    wire [0:3] mux_l2;

    // Level 3: 4-to-2
    wire [0:1] mux_l3;

    // Buffered intermediate signals
    wire [0:0] mux_l2_buf0;
    wire [0:0] mux_l2_buf1;

    // Level 1 multiplexers
    LUT_MUX2_WRAPPER mux_l1_in_0 (
        .in0_i(in[1]), .in1_i(in[0]),
        .sel_i(sram[0]), .out_o(mux_l1[0])
    );

    LUT_MUX2_WRAPPER mux_l1_in_1 (
        .in0_i(in[3]), .in1_i(in[2]),
        .sel_i(sram[0]), .out_o(mux_l1[1])
    );

    LUT_MUX2_WRAPPER mux_l1_in_2 (
        .in0_i(in[5]), .in1_i(in[4]),
        .sel_i(sram[0]), .out_o(mux_l1[2])
    );

    LUT_MUX2_WRAPPER mux_l1_in_3 (
        .in0_i(in[7]), .in1_i(in[6]),
        .sel_i(sram[0]), .out_o(mux_l1[3])
    );

    LUT_MUX2_WRAPPER mux_l1_in_4 (
        .in0_i(in[9]), .in1_i(in[8]),
        .sel_i(sram[0]), .out_o(mux_l1[4])
    );

    LUT_MUX2_WRAPPER mux_l1_in_5 (
        .in0_i(in[11]), .in1_i(in[10]),
        .sel_i(sram[0]), .out_o(mux_l1[5])
    );

    LUT_MUX2_WRAPPER mux_l1_in_6 (
        .in0_i(in[13]), .in1_i(in[12]),
        .sel_i(sram[0]), .out_o(mux_l1[6])
    );

    LUT_MUX2_WRAPPER mux_l1_in_7 (
        .in0_i(in[15]), .in1_i(in[14]),
        .sel_i(sram[0]), .out_o(mux_l1[7])
    );

    // Level 2 multiplexers
    LUT_MUX2_WRAPPER mux_l2_in_0 (
        .in0_i(mux_l1[1]), .in1_i(mux_l1[0]),
        .sel_i(sram[1]), .out_o(mux_l2[0])
    );

    LUT_MUX2_WRAPPER mux_l2_in_1 (
        .in0_i(mux_l1[3]), .in1_i(mux_l1[2]),
        .sel_i(sram[1]), .out_o(mux_l2[1])
    );

    LUT_MUX2_WRAPPER mux_l2_in_2 (
        .in0_i(mux_l1[5]), .in1_i(mux_l1[4]),
        .sel_i(sram[1]), .out_o(mux_l2[2])
    );

    LUT_MUX2_WRAPPER mux_l2_in_3 (
        .in0_i(mux_l1[7]), .in1_i(mux_l1[6]),
        .sel_i(sram[1]), .out_o(mux_l2[3])
    );

    // Intermediate buffers
    BUFD2_HVT_WRAPPER buf_0 (
        .in_i(mux_l2[0]),
        .out_o(mux_l2_buf0)
    );

    BUFD2_HVT_WRAPPER buf_1 (
        .in_i(mux_l2[1]),
        .out_o(mux_l2_buf1)
    );

    // LUT2 outputs
    BUFD2_HVT_WRAPPER buf_2 (
        .in_i(mux_l2[2]),
        .out_o(lut2_out[0])
    );

    BUFD2_HVT_WRAPPER buf_3 (
        .in_i(mux_l2[3]),
        .out_o(lut2_out[1])
    );

    // Level 3 multiplexers
    LUT_MUX2_WRAPPER mux_l3_in_0 (
        .in0_i(mux_l2_buf1), .in1_i(mux_l2_buf0),
        .sel_i(sram[2]), .out_o(mux_l3[0])
    );

    LUT_MUX2_WRAPPER mux_l3_in_1 (
        .in0_i(mux_l2[3]), .in1_i(mux_l2[2]),
        .sel_i(sram[2]), .out_o(mux_l3[1])
    );

    // LUT3 outputs
    BUFD2_HVT_WRAPPER buf_4 (
        .in_i(mux_l3[0]),
        .out_o(lut3_out[0])
    );

    BUFD2_HVT_WRAPPER buf_5 (
        .in_i(mux_l3[1]),
        .out_o(lut3_out[1])
    );

    // Level 4 multiplexer
    wire lut4_internal;

    LUT_MUX2_WRAPPER mux_l4_in_0 (
        .in0_i(mux_l3[1]), .in1_i(mux_l3[0]),
        .sel_i(sram[3]), .out_o(lut4_internal)
    );

    // LUT4 output
    BUFD2_HVT_WRAPPER buf_6 (
        .in_i(lut4_internal),
        .out_o(lut4_out[0])
    );

endmodule
