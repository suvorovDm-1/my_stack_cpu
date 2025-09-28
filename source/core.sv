module vm_core_with_display (
    input wire clk,
    input wire rst,

    output wire [6:0] seg0,
    output wire [6:0] seg1,
    output wire [6:0] seg2,
    output wire [6:0] seg3
);

	wire [15:0] instruction;
	wire [3:0] opcode;
	wire [3:0] cu_to_alu_opcode;
	wire alu_ex_en;
	wire [15:0] alu_res;
	wire [11:0] imm;

	reg [15:0] program_counter;
	wire intsr_reg_write_en;

	wire [15:0] top_of_stack;
	wire [15:0] next_of_stack;
	wire write_2_top_en;
	wire [15:0] data_to_stack;
	wire push_en;
	wire pop2_en;
	
	instr_memory memory_of_instr(
		.clk(clk),
		.pc(program_counter),
		.intsr_reg_write_en(intsr_reg_write_en),
		.instruction(instruction)
	);

	instruction_decoder decoder (
		.instruction(instruction),
		.opcode(opcode),
		.imm(imm)
	);

	stack stack_inst (
		.clk(clk),
		.rst(rst),
		.push(push_en),
		.pop2(pop2_en),
		.data_in(data_to_stack),
		.write_2_top_en(write_2_top_en),
		.top(top_of_stack),
		.next(next_of_stack)
	);
	
	alu alu_unit (
		.clk(clk),
		.opcode(cu_to_alu_opcode),
		.stack_top(top_of_stack),
		.stack_next(next_of_stack),
		.alu_en(alu_ex_en),
		.result(alu_res)
	);
 
	control_unit cu (
		.clk(clk),
		.rst(rst),
		.opcode_in(opcode),
		.imm(imm),
		.alu_result(alu_res),
		.write_2_top_en(write_2_top_en),
		.alu_execute(alu_ex_en),
		.IRWrite(intsr_reg_write_en),
		.stack_pop2(pop2_en),
		.stack_push(push_en),
		.alu_opcode(cu_to_alu_opcode),
		.data_to_stack(data_to_stack),
		.pc(program_counter)
	);
	
	always_ff @(posedge clk) begin
		 if (!rst) begin
			  $display("\n-----------------------------------------------");
			  $display("-----------------------------------------------");
			  $display("-----------------------------------------------\n");
		 end
	end
	
	indicator_panel ind_panel (
    .value(top_of_stack),
    .seg0(seg0),
    .seg1(seg1),
    .seg2(seg2),
    .seg3(seg3)
	);

endmodule