module instr_memory (
	 input wire clk,
    input wire [15:0] pc,
	 input wire intsr_reg_write_en,
	 output reg [15:0] instruction
);


	reg [15:0] instruction_memory [0:255];
	
	initial begin
        $readmemh("C:\\dsuvorov\\FPGA\\my_stack_cpu\\source\\program.txt", instruction_memory);
   end
	 
	always_ff @(posedge clk) begin
		if (intsr_reg_write_en) begin
			instruction <= instruction_memory[pc];
		end
	end


endmodule