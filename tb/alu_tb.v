`timescale 1ns/1ps

module alu_tb;
    localparam WIDTH = 8;
    reg  [WIDTH-1:0] a, b;
    reg  [2:0]       op;
    wire [WIDTH-1:0] result;
    wire             zero;

    alu #(.WIDTH(WIDTH)) dut (
        .a(a), .b(b), .op(op), .result(result), .zero(zero)
    );

    initial begin
        a = 8'd15; b = 8'd10; op = 3'b000; #10;
        if (result !== 8'd25) $fatal(1, "ADD failed");

        op = 3'b001; #10;
        if (result !== 8'd5) $fatal(1, "SUB failed");

        a = 8'd10; b = 8'd10; op = 3'b001; #10;
        if (zero !== 1'b1) $fatal(1, "ZERO flag failed");

        $display("ALL ALU TESTS PASSED");
        $finish;
    end
endmodule
