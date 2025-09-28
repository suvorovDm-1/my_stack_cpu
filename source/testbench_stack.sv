`timescale 1ns / 1ps

module testbench_stack;

    // Параметры стека
    localparam STACK_DEPTH = 256;
    localparam DATA_WIDTH = 16;
    localparam STACK_PTR_WIDTH = 8;

    // Сигналы
    reg clk;
    reg rst;
    reg push;
    reg pop;
    reg [DATA_WIDTH-1:0] data_in;
    wire [DATA_WIDTH-1:0] top;
    wire [DATA_WIDTH-1:0] second;
    wire empty;
    wire full;

    // Тестируемый модуль
    stack #(
        .STACK_DEPTH(STACK_DEPTH),
        .DATA_WIDTH(DATA_WIDTH),
        .STACK_PTR_WIDTH(STACK_PTR_WIDTH)
    ) uut (
        .clk(clk),
        .rst(rst),
        .push(push),
        .pop(pop),
        .data_in(data_in),
        .top(top),
        .second(second),
        .empty(empty),
        .full(full)
    );

    // Генерация тактового сигнала
    initial clk = 0;
    always #5 clk = ~clk;  // 10 нс период

    // Основной тест
    initial begin
        $display("Start stack test");
        // Начальные значения
        rst = 1;
        push = 0;
        pop = 0;
        data_in = 0;

        // Сброс
        #10;
        rst = 0;

        // Подаём значение 16'hABCD
        #10;
        data_in = 16'hABCD;
        push = 1;

        #10; // <- здесь push произойдёт (posedge clk)
        push = 0;

        // Проверка на следующем такте (через 10 нс)
        #10;
        $display("TOP after push: %h (expected: ABCD)", top);

        // Конец теста
        #10;
        $stop;
    end

endmodule