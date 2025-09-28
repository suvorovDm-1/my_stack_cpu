module indicator_panel (
	 input wire [15:0] value,
    output wire [6:0] seg0,
    output wire [6:0] seg1,
    output wire [6:0] seg2,
    output wire [6:0] seg3
);

    reg [3:0] thousands, hundreds, tens, units;
    reg [15:0] temp;

    always @(*) begin
        temp = value;

        thousands = temp / 1000;
        temp = temp % 1000;

        hundreds = temp / 100;
        temp = temp % 100;

        tens = temp / 10;
        units = temp % 10;
    end

    seven_segment_decoder ssd0 (
        .digit(thousands),
        .seg(seg0)
    );

    seven_segment_decoder ssd1 (
        .digit(hundreds),
        .seg(seg1)
    );

    seven_segment_decoder ssd2 (
        .digit(tens),
        .seg(seg2)
    );

    seven_segment_decoder ssd3 (
        .digit(units),
        .seg(seg3)
    );

endmodule