`timescale 1ns/1ps
module halfadder_behavioral (input a,b,
	                     output reg sum,carry);
		     always@(a,b)begin
			     sum= a ^ b;
			     carry= a & b;
		     end
		     endmodule


