
`default_nettype none

module adder_4b (
    input  wire       clk,
    input  wire       rst,
    input  wire [3:0] a_in,
    input  wire [3:0] b_in,
    input  wire       cin_in,
    output reg  [3:0] sum_out,
    output reg        cout_out
);

    reg [3:0] a_reg;
    reg [3:0] b_reg;
    reg       cin_reg;

    always @(posedge clk) begin
        if (rst) begin
            a_reg    <= 4'b0000;
            b_reg    <= 4'b0000;
            cin_reg  <= 1'b0;
            sum_out  <= 4'b0000;
            cout_out <= 1'b0;
        end else begin
            a_reg   <= a_in;
            b_reg   <= b_in;
            cin_reg <= cin_in;

            {cout_out, sum_out} <= a_reg + b_reg + cin_reg;
        end
    end

endmodule
