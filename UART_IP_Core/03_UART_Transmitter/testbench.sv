
`timescale 1ns/1ps

module tb_uart_tx;

    reg clk;
    reg rst;
    reg tx_start;
    reg [7:0] tx_data;

    wire tx;
    wire tx_busy;
    wire tx_done;

    uart_tx #(
        .CLKS_PER_BIT(5208)
    ) dut (
        .clk(clk),
        .rst(rst),
        .tx_start(tx_start),
        .tx_data(tx_data),
        .tx(tx),
        .tx_busy(tx_busy),
        .tx_done(tx_done)
    );

    initial clk = 0;
    always #10 clk = ~clk;

    task send_byte(input [7:0] data);
        begin
            @(negedge clk);

            tx_data  = data;
            tx_start = 1;

            $display("Transmitting byte: 0x%02h", data);

            @(negedge clk);
            tx_start = 0;

            wait(tx_done == 1);

            $display("Transmission completed at %0t ns",
                     $time);

            repeat(10) @(negedge clk);
        end
    endtask

    initial begin

        $dumpfile("dump.vcd");
        $dumpvars(0, tb_uart_tx);

        $timeformat(-9, 0, "", 10);

        rst      = 1;
        tx_start = 0;
        tx_data  = 0;

        repeat(5) @(negedge clk);
        rst = 0;

        $display("=================================");
        $display("UART TRANSMITTER BASIC SIMULATION");
        $display("=================================");

        send_byte(8'h41);
        send_byte(8'h55);
        send_byte(8'hA5);

        $display("=================================");
        $display("UART TX SIMULATION COMPLETED");
        $display("=================================");

        $finish;
    end

    initial begin
        #10000000;
        $fatal(1, "Simulation timeout");
    end

endmodule
