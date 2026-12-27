
`timescale 1ns/1ps

module tb_baud_generator;

    reg clk;
    reg rst;
    wire baud_tick;

    baud_generator dut (
        .clk(clk),
        .rst(rst),
        .baud_tick(baud_tick)
    );

    initial clk = 0;
    always #10 clk = ~clk;

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_baud_generator);

        rst = 1;
        #100;
        rst = 0;

        #350000;

        $finish;
    end

    always @(posedge baud_tick) begin
        $display("Baud tick generated at %t", $time);
    end

endmodule
