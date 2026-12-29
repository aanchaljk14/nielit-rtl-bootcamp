module jk_ff (
	input j,k,clk,preset,
       output reg q,
       output qn);
assign qn=~q;
always@(posedge clk or posedge preset)begin
	if(preset)
		q<=1;
	else begin
		case({j,k})
			2'b00:q<=q;
			2'b01:q<=0;
			2'b10:q<=1;
			2'b11:q<=~q;
			default:q<=1'bx;
		endcase
	end
end
endmodule

