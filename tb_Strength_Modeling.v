`timescale 1ns / 1ps

module tb_Strength_Modeling;

    reg a;
    reg b;
    wire c;

    Strength_Modeling uut (
        .a(a),
        .b(b),
        .c(c)
    );

    initial begin

        $monitor("a = %b, b = %b | c = %b %v", a, b, c, c);

        a = 1'b1; b = 1'b0;
        #10;

        a = 1'b0; b = 1'b1;
        #10;

        a = 1'b1; b = 1'b1;
        #10;

        a = 1'b0; b = 1'b0;
        #100;

        $finish;
    end

endmodule

