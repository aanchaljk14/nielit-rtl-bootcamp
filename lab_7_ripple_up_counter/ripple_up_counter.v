module tff(
	input clk,reset,
	output reg q);
always@(posedge clk or posedge reset)begin
	if(reset)
		q<=1'b0;
	else
		q<=~q;
end
endmodule

module ripple_up_counter(
	input clk , reset,
	output reg [3:0] q);
wire q_out0,q_out1,q_out2,q_out3;
assign q= { q_out3,q_out2,q_out1,q_out0};
tff t0 (.clk(clk) , .reset(reset) , .q(q_out0));
tff t1 (.clk(~q_out0) , .reset(reset) , .q(q_out1));
tff t2 (.clk(~q_out1) , .reset(reset) , .q(q_out2));
tff t3 (.clk(~q_out2) , .reset(reset) , .q(q_out3));
endmodule




