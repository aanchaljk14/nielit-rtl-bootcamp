module down_counter_4bit_tb;
    reg clk;
    reg rst;
    wire [3:0] count;

    down_counter_4bit uut (
        .clk(clk),
        .rst(rst),
        .count(count)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 0;
        $monitor("Time=%t|Rst=%b|count=%b",$time,rst,count);
        rst = 1; #10;
        rst = 0; #205;
        $finish;
    end

    initial begin
        $dumpfile("down_counter_4bit.vcd");
        $dumpvars();
    end
endmodule
