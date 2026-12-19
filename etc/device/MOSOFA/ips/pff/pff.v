module pff (
    input  wire       clk_i,
    input  wire       d_i,
    input  wire       clr_i,     // Reset / Set control signal
    input  wire       en_i,      // Clock enable
    input  wire [0:4] mode_i,    // 5-bit configuration mode input
    output reg        q_o
);

    // Unpack mode bits for readability
    wire clk_edge  = mode_i[4]; // 0: Rising edge, 1: Falling edge
    wire sync_mode = mode_i[3]; // 0: Asynchronous, 1: Synchronous
    wire polarity  = mode_i[2]; // 0: Active-Low (clr_i), 1: Active-High (clr_i)
    wire func_type = mode_i[1]; // 0: Reset (0),   1: Set (1)
    wire en_pol    = mode_i[0]; // 0: Active-Low (en_i), 1: Active-High (en_i)

    // Evaluate active states of control and enable signals
    wire active_ctrl = polarity ? clr_i : ~clr_i;
    wire active_en   = en_pol ? en_i   : ~en_i;
    wire target_val  = func_type; // 0 for reset, 1 for set

    // Effective clock selection (inverts clock for falling-edge modes)
    wire eff_clock = clk_edge ? ~clk_i : clk_i;

    // Control only acts asynchronously when sync_mode is 0
    wire async_ctrl = active_ctrl & ~sync_mode;

    // Single always block drives q_o (async or sync reset/set, selected by sync_mode)
    always @(posedge eff_clock or posedge async_ctrl) begin
        if (async_ctrl) begin
            // Asynchronous reset/set
            q_o <= target_val;
        end else if (active_ctrl) begin
            // Synchronous reset/set (only reachable when sync_mode == 1)
            q_o <= target_val;
        end else if (active_en) begin
            q_o <= d_i;
        end
    end

endmodule