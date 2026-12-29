module up_counter_4bit_tb;
reg clk,rst;
wire [3:0]count;

up_counter_4bit uut (.clk(clk), .rst(rst) , .count(count));
always #5 clk=~clk;
initial begin
	$monitor("Time=%t | rst=%b | clk=%b",$time , rst , count);
	rst=1;  #10;
	rst=0;  #200;
	$finish;
end
initial begin 
	$dumpfile("up_counter_4bit.vcd");
	$dumpvars(0,up_counter_4bit_tb);
end
endmodule

