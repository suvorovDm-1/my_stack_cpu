module alu (
	input wire clk,
	input wire [3:0] opcode,

	input wire [15:0] stack_top,
	input wire [15:0] stack_next,
	input wire alu_en,

	output reg [15:0] result
);

	logic [15:0] res_add, res_sub, res_mul, alu_out;
	
	always_ff @(posedge clk) begin
		  $display("\n\nALU ::: Time: %0t | alu_en: %b", $time, alu_en);
		  $display("opcode: %h | stack_top: %h | stack_next: %h", opcode, stack_top, stack_next);
		  $display("result: %h", result);
	 end
	 
	 assign res_add = stack_top + stack_next;
	 assign res_sub = stack_next - stack_top;
	 assign res_mul = stack_top * stack_next;
	 
	 always_comb begin
		case (opcode)
			4'b0010: alu_out = res_add;
			4'b0011: alu_out = res_sub;
			4'b0100: alu_out = res_mul;
		default: alu_out = 16'd0;
		endcase
	end
	
	always_ff @(posedge clk) begin
		if (alu_en)
			result <= alu_out;
		else
			result <= 16'd0;
	end

endmodule