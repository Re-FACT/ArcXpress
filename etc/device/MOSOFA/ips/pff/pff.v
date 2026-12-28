module pff (
    input  wire       clk_i,
    input  wire       d_i,
    input  wire       clr_i,
    input  wire       en_i,
    input  wire [0:4] mode_i,
    output reg        q_o
);
    wire clk_edge  = mode_i[4];
    wire sync_mode = mode_i[3];
    wire polarity  = mode_i[2];
    wire func_type = mode_i[1];
    wire en_pol    = mode_i[0];

    wire active_ctrl = ~(clr_i ^ polarity);
    wire active_en   = ~(en_i ^ en_pol);
    wire eff_clock   = clk_i ^ clk_edge;

    // Split the async control into separate set and reset (constant values)
    wire async_ctrl = active_ctrl & ~sync_mode;
    wire async_set  = async_ctrl &  func_type;
    wire async_rst  = async_ctrl & ~func_type;

    // Synchronous set/reset and clock enable live in the D path
    wire d_next = active_ctrl ? func_type : (active_en ? d_i : q_o);

    always @(posedge eff_clock or posedge async_set or posedge async_rst) begin
        if (async_rst)      q_o <= 1'b0;
        else if (async_set) q_o <= 1'b1;
        else                q_o <= d_next;
    end
endmodule