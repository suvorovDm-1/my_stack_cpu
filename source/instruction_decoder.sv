module instruction_decoder (
	input wire [15:0] instruction,
	output wire [3:0] opcode,
	output wire [11:0] imm
);

	assign opcode = instruction[15:12];
	assign imm    = instruction[11:0];

endmodule