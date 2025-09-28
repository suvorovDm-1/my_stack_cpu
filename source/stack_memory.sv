module stack_mem #(
    parameter STACK_DEPTH = 256,
    parameter DATA_WIDTH = 16,
    parameter ADDR_WIDTH = $clog2(STACK_DEPTH)
)(
    input  logic                      clk,
    input  logic                      write_en,
    input  logic [ADDR_WIDTH-1:0]     write_addr,
    input  logic [DATA_WIDTH-1:0]     write_data,

    input  logic [ADDR_WIDTH-1:0]     read_addr1,
    output logic [DATA_WIDTH-1:0]     read_data1,

    input  logic [ADDR_WIDTH-1:0]     read_addr2,
    output logic [DATA_WIDTH-1:0]     read_data2
);
    logic [DATA_WIDTH-1:0] mem [0:STACK_DEPTH-1];

    always_ff @(posedge clk) begin
        if (write_en)
            mem[write_addr] <= write_data;
    end

    assign read_data1 = mem[read_addr1];
    assign read_data2 = mem[read_addr2];

endmodule
