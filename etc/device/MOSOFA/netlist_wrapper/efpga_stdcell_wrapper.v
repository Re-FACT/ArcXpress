`timescale 1ns/1ps

//-----------------------------------------------------
// This file contains a number of wrapper modules which are 
// designed to make higher level HDL netlists portable between
// PDKs, even across standard cell libraries in the same PDK
// Therefore, the following rules should be respected
// - Module name should be general-purpose, avoid any collision to standard cells
//   e.g. NAND2_WRAPPER
// - Pin name should follow naming convention in this project 
//-----------------------------------------------------

//-----------------------------------------------------
// A wrapper for Inverter
//-----------------------------------------------------
`default_nettype wire
module INV_HVT_WRAPPER (in_i, out_no);
input in_i;
output out_no;

`ifdef SKY130
  sky130_fd_sc_hd__inv_1 INV_STDCELL (
    .A(in_i),
    .Y(out_no)
    );
  // Add more if-else when more pdk should be supported
  // If the cell size has to be fixed during synthesis, add instance here
  // Otherwise, use the behavior model is sufficient
`else
  // Behavior model. Synthesis tool will handle tech map
  assign out_no = ~in_i;
`endif

endmodule
`default_nettype none

//-----------------------------------------------------
// A wrapper for Clock Buffer with drive strength of 2
// For T22, CKBUF is suggested for CLK path.
//-----------------------------------------------------
`default_nettype wire
module CKBUF_WRAPPER (in_i, out_o);
input in_i;
output out_o;

`ifdef SKY130
  sky130_fd_sc_hd__clkbuf_1 BUF_STDCELL (
    .A(in_i),
    .X(out_o)
    );
  // Add more if-else when more pdk should be supported
  // If the cell size has to be fixed during synthesis, add instance here
  // Otherwise, use the behavior model is sufficient
`else
  // Behavioral model. Synthesis tool will handle tech map
  assign out_o = in_i;
`endif

endmodule
`default_nettype none

//-----------------------------------------------------
// A wrapper for Buffer with drive strength of 2
//-----------------------------------------------------
`default_nettype wire
module BUFD2_HVT_WRAPPER (in_i, out_o);
input in_i;
output out_o;

`ifdef SKY130
  sky130_fd_sc_hd__buf_2 BUF_STDCELL (
    .A(in_i),
    .X(out_o)
    );
  // Add more if-else when more pdk should be supported
  // If the cell size has to be fixed during synthesis, add instance here
  // Otherwise, use the behavior model is sufficient
`else
  // Behavioral model. Synthesis tool will handle tech map
  assign out_o = in_i;
`endif

endmodule
`default_nettype none

//-----------------------------------------------------
// A wrapper for Buffer with drive strength of 4
//-----------------------------------------------------
`default_nettype wire
module BUFD4_WRAPPER (in_i, out_o);
input in_i;
output out_o;

`ifdef SKY130
  sky130_fd_sc_hd__buf_4 BUF_STDCELL (
    .A(in_i),
    .X(out_o)
    );
  // Add more if-else when more pdk should be supported
  // If the cell size has to be fixed during synthesis, add instance here
  // Otherwise, use the behavior model is sufficient
`else
  // Behavioral model. Synthesis tool will handle tech map
  assign out_o = in_i;
`endif

endmodule
`default_nettype none

//-----------------------------------------------------
// A wrapper for 2-input OR
//-----------------------------------------------------
`default_nettype wire
module OR2_HVT_WRAPPER (in0_i, in1_i, out_o);
input in0_i;
input in1_i;
output out_o;

`ifdef SKY130
  sky130_fd_sc_hd__or2_1 OR2_STD_CELL (
    .A(in0_i),
    .B(in1_i),
    .X(out_o)
    );
  // Add more if-else when more pdk should be supported
  // If the cell size has to be fixed during synthesis, add instance here
  // Otherwise, use the behavior model is sufficient
`else
  // Behavioral model. Synthesis tool will handle tech map
  assign out_o = in0_i | in0_i;
`endif

endmodule
`default_nettype none

//-----------------------------------------------------
// A wrapper for 2-input MUX
//-----------------------------------------------------
`default_nettype wire
module PB_MUX2_WRAPPER (in0_i, in1_i, sel_i, out_o);
input in0_i;
input in1_i;
input sel_i;
output out_o;

`ifdef SKY130
  sky130_fd_sc_hd__mux2_1 MUX2_STD_CELL (
    .A0(in0_i),
    .A1(in1_i),
    .S(sel_i),
    .X(out_o)
    );
  // Add more if-else when more pdk should be supported
  // If the cell size has to be fixed during synthesis, add instance here
  // Otherwise, use the behavior model is sufficient
`else
  // Behavioral model. Synthesis tool will handle tech map
  assign out_o = sel_i ? in1_i : in0_i;
`endif

endmodule
`default_nettype none

//-----------------------------------------------------
// A wrapper for 2-input MUX
//-----------------------------------------------------
`default_nettype wire
module PB_LS_MUX2_WRAPPER (in0_i, in1_i, sel_i, out_o);
input in0_i;
input in1_i;
input sel_i;
output out_o;

`ifdef SKY130
  sky130_fd_sc_hd__mux2_1 MUX2_STD_CELL (
    .A0(in0_i),
    .A1(in1_i),
    .S(sel_i),
    .X(out_o)
    );
  // Add more if-else when more pdk should be supported
  // If the cell size has to be fixed during synthesis, add instance here
  // Otherwise, use the behavior model is sufficient
`else
  // Behavioral model. Synthesis tool will handle tech map
  assign out_o = sel_i ? in1_i : in0_i;
`endif

endmodule
`default_nettype none

//-----------------------------------------------------
// A wrapper for 2-input MUX
//-----------------------------------------------------
`default_nettype wire
module CB_MUX2_WRAPPER (in0_i, in1_i, sel_i, out_o);
input in0_i;
input in1_i;
input sel_i;
output out_o;

`ifdef SKY130
  sky130_fd_sc_hd__mux2_1 MUX2_STD_CELL (
    .A0(in0_i),
    .A1(in1_i),
    .S(sel_i),
    .X(out_o)
    );
  // Add more if-else when more pdk should be supported
  // If the cell size has to be fixed during synthesis, add instance here
  // Otherwise, use the behavior model is sufficient
`else
  // Behavioral model. Synthesis tool will handle tech map
  assign out_o = sel_i ? in1_i : in0_i;
`endif

endmodule
`default_nettype none

//-----------------------------------------------------
// A wrapper for 2-input MUX
//-----------------------------------------------------
`default_nettype wire
module CB_LS_MUX2_WRAPPER (in0_i, in1_i, sel_i, out_o);
input in0_i;
input in1_i;
input sel_i;
output out_o;

`ifdef SKY130
  sky130_fd_sc_hd__mux2_1 MUX2_STD_CELL (
    .A0(in0_i),
    .A1(in1_i),
    .S(sel_i),
    .X(out_o)
    );
  // Add more if-else when more pdk should be supported
  // If the cell size has to be fixed during synthesis, add instance here
  // Otherwise, use the behavior model is sufficient
`else
  // Behavioral model. Synthesis tool will handle tech map
  assign out_o = sel_i ? in1_i : in0_i;
`endif

endmodule
`default_nettype none

//-----------------------------------------------------
// A wrapper for 2-input MUX built in HVT
//-----------------------------------------------------
`default_nettype wire
module SB_MUX2_WRAPPER (in0_i, in1_i, sel_i, out_o);
input in0_i;
input in1_i;
input sel_i;
output out_o;

`ifdef SKY130
  sky130_fd_sc_hd__mux2_1 MUX2_STD_CELL (
    .A0(in0_i),
    .A1(in1_i),
    .S(sel_i),
    .X(out_o)
    );
  // Add more if-else when more pdk should be supported
  // If the cell size has to be fixed during synthesis, add instance here
  // Otherwise, use the behavior model is sufficient
`else
  // Behavioral model. Synthesis tool will handle tech map
  assign out_o = sel_i ? in1_i : in0_i;
`endif

endmodule
`default_nettype none

//-----------------------------------------------------
// A wrapper for 2-input MUX built in HVT
//-----------------------------------------------------
`default_nettype wire
module SB_LS_MUX2_WRAPPER (in0_i, in1_i, sel_i, out_o);
input in0_i;
input in1_i;
input sel_i;
output out_o;

`ifdef SKY130
  sky130_fd_sc_hd__mux2_1 MUX2_STD_CELL (
    .A0(in0_i),
    .A1(in1_i),
    .S(sel_i),
    .X(out_o)
    );
  // Add more if-else when more pdk should be supported
  // If the cell size has to be fixed during synthesis, add instance here
  // Otherwise, use the behavior model is sufficient
`else
  // Behavioral model. Synthesis tool will handle tech map
  assign out_o = sel_i ? in1_i : in0_i;
`endif

endmodule
`default_nettype none

//-----------------------------------------------------
// A wrapper for 2-input MUX built in HVT
//-----------------------------------------------------
`default_nettype wire
module LUT_MUX2_WRAPPER (in0_i, in1_i, sel_i, out_o);
input in0_i;
input in1_i;
input sel_i;
output out_o;

`ifdef SKY130
  sky130_fd_sc_hd__mux2_1 MUX2_STD_CELL (
    .A0(in0_i),
    .A1(in1_i),
    .S(sel_i),
    .X(out_o)
    );
  // Add more if-else when more pdk should be supported
  // If the cell size has to be fixed during synthesis, add instance here
  // Otherwise, use the behavior model is sufficient
`else
  // Behavioral model. Synthesis tool will handle tech map
  assign out_o = sel_i ? in1_i : in0_i;
`endif

endmodule
`default_nettype none

//-----------------------------------------------------
// A wrapper for 2-input MUX for clock usage
//-----------------------------------------------------
`default_nettype wire
module CK_MUX2_WRAPPER (in0_i, in1_i, sel_i, out_o);
input in0_i;
input in1_i;
input sel_i;
output out_o;

`ifdef SKY130
  sky130_fd_sc_hd__mux2_1 MUX2_STD_CELL (
    .A0(in0_i),
    .A1(in1_i),
    .S(sel_i),
    .X(out_o)
    );
  // Add more if-else when more pdk should be supported
  // If the cell size has to be fixed during synthesis, add instance here
  // Otherwise, use the behavior model is sufficient
`else
  // Behavioral model. Synthesis tool will handle tech map
  assign out_o = sel_i ? in1_i : in0_i;
`endif

endmodule
`default_nettype none

//-----------------------------------------------------
// A wrapper for 2-input MUX for clock usage
//-----------------------------------------------------
`default_nettype wire
module CK_LS_MUX2_WRAPPER (in0_i, in1_i, sel_i, out_o);
input in0_i;
input in1_i;
input sel_i;
output out_o;

`ifdef SKY130
  sky130_fd_sc_hd__mux2_1 MUX2_STD_CELL (
    .A0(in0_i),
    .A1(in1_i),
    .S(sel_i),
    .X(out_o)
    );
  // Add more if-else when more pdk should be supported
  // If the cell size has to be fixed during synthesis, add instance here
  // Otherwise, use the behavior model is sufficient
`else
  // Behavioral model. Synthesis tool will handle tech map
  assign out_o = sel_i ? in1_i : in0_i;
`endif

endmodule
`default_nettype none

//-----------------------------------------------------
// A wrapper for 1-bit Full adder
//-----------------------------------------------------
`default_nettype wire
module ADDF (A, B, CI, SUM, CO);
input A;
input B;
input CI;
output SUM;
output CO;

`ifdef SKY130
  sky130_fd_sc_hd__fa_1 ADDF_STD_CELL (
    .A(A),
    .B(B),
    .CIN(CI),
    .SUM(SUM),
    .COUT(CO)
    );
  // Add more if-else when more pdk should be supported
  // If the cell size has to be fixed during synthesis, add instance here
  // Otherwise, use the behavior model is sufficient
`else
  // Behavioral model. Synthesis tool will handle tech map
  always @(*) begin
    SUM  = A ^ B ^ CI;
    CO = (A & B) | (A & CI) | (B & CI);
  end
`endif

endmodule
`default_nettype none

// Revert to default settings
`default_nettype wire

