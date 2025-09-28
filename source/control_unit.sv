module control_unit (
    input wire clk,
    input wire rst,
    input wire [3:0] opcode_in,
	 input wire [11:0] imm,
	 
	 input wire [15:0] alu_result,

    output reg write_2_top_en,
    output reg alu_execute,
	 output reg IRWrite,
	 
    output reg stack_pop2,
    output reg stack_push,
	 
    output reg [3:0] alu_opcode,
	 output reg [15:0] data_to_stack,
	 
	 output reg [15:0] pc
);

    typedef enum logic [2:0] {
        IDLE,
        FETCH,
        DECODE,
        EXECUTE,
        WRITE_BACK
    } state_t;

    state_t state, next_state;
	 reg halted;

	always_ff @(posedge clk) begin
		 if (!rst) begin
				$display("\n\nTime: %0t", $time); 
		 
			  case (state)
			      0: $display("State: IDLE");
					1: $display("State: FETCH");
					2: $display("State: DECODE");
					3: $display("State: EXECUTE");
					4: $display("State: WRITE_BACK");
					default: $display("State: UNKNOWN");
			  endcase
			  
			  
			  $display("PC: %h | IRWrite: %b", pc, IRWrite);
			  $display("opcode_in: %b | imm: %h", opcode_in, imm); 
			  $display("stack_push: %b | stack_pop2: %b | data_to_stack: %b", stack_push, stack_pop2, data_to_stack); 
			  $display("write_2_top_en: %b | alu_opcode: %b", write_2_top_en, alu_opcode);
			  $display("alu_execute: %b | alu_result: %b", alu_execute, alu_result); 
			  
		 end
	end

    always_ff @(posedge clk or posedge rst) begin
        if (rst) begin
            state <= IDLE;
				pc <= 0;
				halted <= 0;
        end else begin
				if (!halted) begin
					state <= next_state;
					if (state == FETCH) begin
						pc <= pc + 1;
					end
				end
				
				if (state == DECODE && opcode_in == 4'b1111) begin
					halted <= 1;
				end
		  end
    end

	 
    always_comb begin
        write_2_top_en  = 0;
        alu_execute     = 0;
		  IRWrite         = 0;
        stack_pop2      = 0;
        stack_push      = 0;
		  data_to_stack   = 0;
        alu_opcode      = 4'b0000;

        case (state)
				IDLE: begin
					next_state = FETCH;
				end
			
            FETCH: begin
					 next_state = DECODE;
					 IRWrite = 1;
            end

            DECODE: begin
                write_2_top_en = 1;
					 if (opcode_in == 4'b0001) begin // PUSH
						next_state = WRITE_BACK;
					 end else if (opcode_in == 4'b1111) begin
					   next_state = DECODE;
					 end else begin
						next_state = EXECUTE;
					 end
            end

            EXECUTE: begin
					 alu_opcode      = opcode_in;
                alu_execute = 1;
                stack_pop2  = 1;
					 next_state = WRITE_BACK;
            end

            WRITE_BACK: begin
					 if (opcode_in == 4'b0001) begin // PUSH
						data_to_stack = {4'b0000, imm};
					 end else begin
						data_to_stack = alu_result;
					 end
					 stack_push = 1;
					 
					 next_state = FETCH;
            end
				
				default: next_state = IDLE;
        endcase
    end

endmodule
