module fracff_wrapper (
    input  wire       clk_i,
    input  wire       d_i,
    input  wire       clr_i,     // Reset / Set control signal
    input  wire       en_i,      // Clock enable
    input  wire [0:4] mode_i,    // 5-bit configuration mode input
    output wire       q_o
);

    // Instance of the configurable flip-flop
    pff u_pff (
        .clk_i  (clk_i),
        .d_i    (d_i),
        .clr_i  (clr_i),
        .en_i   (en_i),
        .mode_i (mode_i[0:4]),
        .q_o    (q_o)
    );

endmodule
