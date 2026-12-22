`timescale 1ns/1ps
module mac_tb;
    reg clk, rst_n, en, clr_acc;
    reg signed [15:0] a, b;
    wire signed [39:0] mac_out;
    wire valid_out;

    mac_top dut (.clk(clk), .rst_n(rst_n), .en(en), .clr_acc(clr_acc), .a(a), .b(b), .mac_out(mac_out), .valid_out(valid_out));

    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        $dumpfile("sim/mac_wave.vcd");
        $dumpvars(0, mac_tb);
        rst_n = 0; en = 0; clr_acc = 0; a = 0; b = 0;
        #20 @(negedge clk) rst_n = 1;

        @(negedge clk) begin en = 1; a = 16'sd10;  b = 16'sd20; end
        @(negedge clk) begin en = 1; a = -16'sd5;  b = 16'sd40; end
        @(negedge clk) begin en = 1; a = 16'sd100; b = 16'sd3;  end
        @(negedge clk) begin en = 0; a = 0; b = 0; end

        repeat (3) @(posedge clk);
        #1 $display("TEST1: mac_out=%0d valid=%b", mac_out, valid_out);

        @(negedge clk) clr_acc = 1;
        @(negedge clk) clr_acc = 0;
        @(negedge clk) begin en = 1; a = 16'sd30000; b = 16'sd30000; end
        @(negedge clk) begin en = 1; a = 16'sd30000; b = 16'sd30000; end
        @(negedge clk) en = 0;

        repeat (3) @(posedge clk);
        #1 $display("TEST2: mac_out=%0d valid=%b", mac_out, valid_out);
        #20 $finish;
    end
endmodule
