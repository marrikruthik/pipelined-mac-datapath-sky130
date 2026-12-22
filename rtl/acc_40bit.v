module acc_40bit (
    input  wire               clk,
    input  wire               rst_n,
    input  wire               en,
    input  wire               clr_acc,
    input  wire [31:0] prod_in,
    output reg [39:0] acc_out
);
    wire [39:0] prod_ext;
    wire [39:0] sum_wire;
    wire [39:0] next_acc;

    assign prod_ext = {{8{prod_in[31]}}, prod_in};
    assign sum_wire = $signed(acc_out) + $signed(prod_ext);
    assign next_acc = clr_acc ? 40'sd0 : sum_wire;

    always @(posedge clk) begin
        if (!rst_n)
            acc_out <= 40'sd0;
        else if (clr_acc || en)
            acc_out <= next_acc;
    end
endmodule
