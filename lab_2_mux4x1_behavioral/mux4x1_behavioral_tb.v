`timescale 1ns/1ps

module mux4x1_behavioral_tb;

    reg [3:0] in;
    reg [1:0] sel;
    wire out;

    mux4x1_behavioral uut (.in(in), .sel(sel), .out(out));

    initial begin
        $display("GATE LEVEL MUX4x1 TEST");
        $display(" in | sel | out ");
        $display("----------------");

        in=4'b1101;

        sel=2'b00 ; #10; $display("%b | %b | %b", in , sel , out);
        sel=2'b01 ; #10; $display("%b | %b | %b", in , sel , out);
        sel=2'b10 ; #10; $display("%b | %b | %b", in , sel , out);
        sel=2'b11 ; #10; $display("%b | %b | %b", in , sel , out);

        $finish;
    end

    initial begin
        $dumpfile("mux4x1_behavioral.vcd");
        $dumpvars(0, mux4x1_behavioral_tb);
    end

endmodule
