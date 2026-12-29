`timescale 1ns/1ps

module halfadder_gatelevel_tb;
reg a, b;
wire sum, carry;

halfadder_gatelevel uut (
  .a(a),
  .b(b),
  .sum(sum),
  .carry(carry)
);

initial begin

$display("Gate Level Half Adder Test");
$display("a b | sum carry");
$monitor("%b %b |  %b    %b", a, b, sum, carry);

$display("----------------");

a = 0; b = 0; #10 ;
a = 0; b = 1; #10 ;
a = 1; b = 0; #10 ;
a = 1; b = 1; #10 ;

$finish;

end

initial begin
  $dumpfile("halfadder_gatelevel.vcd");
  $dumpvars(0, halfadder_gatelevel_tb);
end

endmodule
