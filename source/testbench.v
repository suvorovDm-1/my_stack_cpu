`timescale 1ns / 1ps

module testbench;

    reg clk = 0;
    reg rst = 1;

    wire [6:0] seg0, seg1, seg2, seg3;

    vm_core_with_display dut (
        .clk(clk),
        .rst(rst),
        .seg0(seg0),
        .seg1(seg1),
        .seg2(seg2),
        .seg3(seg3)
    );

    always #3 clk = ~clk;

    initial begin
		  $monitor("Time: %t | PC: %d | Instr: %h | TOP: %h | SEG0: %b", 
              $time, 
              dut.program_counter, 
              dut.instruction, 
              dut.top_of_stack, 
              seg0);
	 
        rst = 1;
        #10;
        rst = 0;

        #150;

        $finish;
    end

endmodule