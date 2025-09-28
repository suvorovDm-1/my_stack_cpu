module stack #(
    parameter STACK_DEPTH = 256,
    parameter DATA_WIDTH = 16,
    parameter ADDR_WIDTH = $clog2(STACK_DEPTH)
)(
    input wire clk,
    input wire rst,

    input wire push,
    input wire pop2,
	 input wire write_2_top_en,
	 
    input wire [DATA_WIDTH-1:0] data_in,
    output reg [DATA_WIDTH-1:0] top,
    output reg [DATA_WIDTH-1:0] next
);
    logic [ADDR_WIDTH-1:0] sp, sp_d1;
	 logic write_en;

    logic [ADDR_WIDTH-1:0] write_addr;
    logic [DATA_WIDTH-1:0] write_data;

    logic [ADDR_WIDTH-1:0] read_addr1, read_addr2;
    logic [DATA_WIDTH-1:0] read_data1, read_data2;

	 always_ff @(posedge clk) begin
		 if (!rst) begin
			  $display("\n\nSTACK ::: Time: %0t | sp: %h", $time, sp);
			  $display("push: %b | pop2: %b | data_in: %h", push, pop2, data_in);
			  $display("write_2_top_en: %b | top: %h | next: %h", write_2_top_en, top, next);
		 end
	 end
	 
    always_ff @(posedge clk or posedge rst) begin
        if (rst)
            sp <= 2;
        else begin
            if (push)
                sp <= sp + 1;
            if (pop2)
                sp <= sp - 2;
        end
    end
	 
	 always_ff @(posedge clk)
        sp_d1 <= sp;
	 
	 assign write_en    = push;
    assign write_addr  = sp;
    assign write_data  = data_in;

    assign read_addr1  = sp_d1 - 1;
    assign read_addr2  = sp_d1 - 2;

    always_ff @(posedge clk) begin
        if (write_2_top_en) begin
            top  <= read_data1;
            next <= read_data2;
        end
    end

    stack_mem #(
        .STACK_DEPTH(STACK_DEPTH),
        .DATA_WIDTH(DATA_WIDTH),
        .ADDR_WIDTH(ADDR_WIDTH)
    ) mem_inst (
        .clk(clk),
        .write_en(write_en),
        .write_addr(write_addr),
        .write_data(write_data),
        .read_addr1(read_addr1),
        .read_data1(read_data1),
        .read_addr2(read_addr2),
        .read_data2(read_data2)
    );
endmodule

