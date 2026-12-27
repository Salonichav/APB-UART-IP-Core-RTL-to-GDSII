
`timescale 1ns/1ps

module tb_uart_top;

    reg clk = 0;
    reg rst;
    reg tx_start;
    reg [7:0] tx_data;

    wire [7:0] rx_data;
    wire tx_busy;
    wire tx_done;
    wire rx_busy;
    wire rx_valid;
    wire framing_error;
    wire serial_line;

    integer pass_count = 0;
    integer fail_count = 0;

    // Instantiate UART top module
    uart_top dut (
        .clk(clk),
        .rst(rst),
        .tx_start(tx_start),
        .tx_data(tx_data),
        .rx_data(rx_data),
        .tx_busy(tx_busy),
        .tx_done(tx_done),
        .rx_busy(rx_busy),
        .rx_valid(rx_valid),
        .framing_error(framing_error),
        .serial_line(serial_line)
    );

    // Generate 50 MHz clock
    always #10 clk = ~clk;

    // Self-checking test task
    task test_loopback;
        input [7:0] data;

        begin

            // Wait until transmitter is ready
            wait (tx_busy == 0);

            // Start transmission
            @(negedge clk);
            tx_data = data;
            tx_start = 1;

            @(negedge clk);
            tx_start = 0;

            // Wait for receiver response
            wait (rx_valid || framing_error);

            @(negedge clk);

            // Compare transmitted and received data
            if ((rx_data === data) &&
                (rx_valid === 1'b1) &&
                (framing_error === 1'b0)) begin

                pass_count = pass_count + 1;

                $display("PASS: Sent=%h Received=%h",
                         data, rx_data);

            end
            else begin

                fail_count = fail_count + 1;

                $display("FAIL: Sent=%h Received=%h",
                         data, rx_data);

            end

            // Wait for transmission to finish
            wait (tx_busy == 0);

            repeat (5) @(negedge clk);

        end
    endtask

    // Main test sequence
    initial begin

        $dumpfile("dump.vcd");
        $dumpvars(0, tb_uart_top);

        rst = 1;
        tx_start = 0;
        tx_data = 0;

        #100;
        @(negedge clk);
        rst = 0;

        $display("----------------------------");
        $display("UART LOOPBACK TEST STARTED");
        $display("----------------------------");

        test_loopback(8'h41);
        test_loopback(8'h00);
        test_loopback(8'hFF);
        test_loopback(8'h55);
        test_loopback(8'hAA);
        test_loopback(8'h80);
        test_loopback(8'h01);
        test_loopback(8'hA5);
        test_loopback(8'h5A);
        test_loopback(8'h7E);

        $display("----------------------------");
        $display("Total Tests: %0d",
                 pass_count + fail_count);
        $display("Passed: %0d", pass_count);
        $display("Failed: %0d", fail_count);
        $display("----------------------------");

        if (fail_count == 0)
            $display("ALL LOOPBACK TESTS PASSED");
        else
            $fatal(1, "LOOPBACK VERIFICATION FAILED");

        $finish;

    end

    // Simulation watchdog
    initial begin
        #20000000;
        $fatal(1, "SIMULATION TIMEOUT");
    end

endmodule
