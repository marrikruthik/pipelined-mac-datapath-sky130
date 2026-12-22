module mac_top (
    input  wire        clk,
    input  wire        rst_n,
    input  wire        en,
    input  wire        clr_acc,
    input  wire [15:0] a,
    input  wire [15:0] b,
    output wire [39:0] mac_out,
    output reg         valid_out
);
    reg [15:0] a_reg, b_reg;
    reg        valid_s1, valid_s2, valid_s3;
    wire [31:0] prod_pipe;

    always @(posedge clk) begin
        if (!rst_n) begin
            a_reg <= 16'd0; b_reg <= 16'd0; valid_s1 <= 1'b0;
        end else begin
            valid_s1 <= en;
            if (en) begin a_reg <= a; b_reg <= b; end
        end
    end

    mult_16x16 u_multiplier (
        .clk(clk), .rst_n(rst_n), .en(valid_s1 | valid_s2),
        .a_in(a_reg), .b_in(b_reg), .prod_out(prod_pipe)
    );

    always @(posedge clk) begin
        if (!rst_n) begin
            valid_s2 <= 1'b0; valid_s3 <= 1'b0; valid_out <= 1'b0;
        end else begin
            valid_s2 <= valid_s1;
            valid_s3 <= valid_s2;
            valid_out <= valid_s3;
        end
    end

    acc_40bit u_accumulator (
        .clk(clk), .rst_n(rst_n), .en(valid_s3),
        .clr_acc(clr_acc), .prod_in(prod_pipe), .acc_out(mac_out)
    );
endmodule
