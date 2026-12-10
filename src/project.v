
`default_nettype none

module tt_um_eman_azab_adder_4b (
    input  wire [7:0] ui_in,    // Dedicated inputs
    output wire [7:0] uo_out,   // Dedicated outputs
    input  wire [7:0] uio_in,   // IOs: Input path
    output wire [7:0] uio_out,  // IOs: Output path
    output wire [7:0] uio_oe,   // IOs: Enable path (active high: 0=input, 1=output)
    input  wire       ena,      // always 1 when the design is powered, so you can ignore it
    input  wire       clk,      // clock
    input  wire       rst_n     // reset_n - low to reset
);

  adder_4b u_adder (
      .clk      (clk),
      .rst      (~rst_n),
      .a_in     (ui_in[3:0]),
      .b_in     (ui_in[7:4]),
      .cin_in   (uio_in[0]),
      .sum_out  (uo_out[3:0]),
      .cout_out (uo_out[4])
  );

  assign uo_out[7:5] = 3'b000;
  assign uio_oe      = 8'b00000000;
  assign uio_out     = 8'b00000000;

  wire _unused = &{ena, uio_in[7:1], 1'b0};

endmodule
