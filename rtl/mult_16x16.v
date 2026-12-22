module mult_16x16 (
    input  wire        clk,
    input  wire        rst_n,
    input  wire        en,
    input  wire [15:0] a_in,
    input  wire [15:0] b_in,
    output reg  [31:0] prod_out
);
    reg signed [24:0] lo_reg;
    reg signed [23:0] hi_reg;

    wire signed [24:0] lo_comb = $signed(a_in) * $signed({1'b0, b_in[7:0]});
    wire signed [23:0] hi_comb = $signed(a_in) * $signed(b_in[15:8]);

    always @(posedge clk) begin
        if (!rst_n) begin
            lo_reg   <= 25'sd0;
            hi_reg   <= 24'sd0;
            prod_out <= 32'd0;
        end else if (en) begin
            lo_reg   <= lo_comb;
            hi_reg   <= hi_comb;
            prod_out <= lo_reg + (hi_reg <<< 8);
        end
    end
endmodule
