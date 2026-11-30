`timescale 1ns/1ps
module tb_one_switch;
	reg SW;
	wire LED;

	one_switch uut (
	.SW(SW),
	.LED(LED)
	);

	initial begin
	$dumpfile("ondas.vcd");
	$dumpvars(0, tb_one_switch);

	SW = 0; #10;
	SW = 1; #10;
	SW = 0; #10;
	SW = 1; #10;
	SW = 1; #10;

	$finish;
	end
endmodule
