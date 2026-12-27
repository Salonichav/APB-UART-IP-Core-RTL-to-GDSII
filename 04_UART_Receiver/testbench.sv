
`timescale 1ns/1ps

module tb_uart_rx;

    reg clk = 0;
    reg rst;
    reg rx;

    wire [7:0] rx_data;
    wire rx_valid;
    wire rx_busy;
    wire framing_error;

    localparam BIT_TIME = 104160;

    integer pass_count = 0;
    integer fail_count = 0;

    integer valid_count = 0;
    integer error_count = 0;

    reg [7:0] last_data;

    // Device Under Test
    uart_rx dut (
        .clk(clk),
        .rst(rst),
        .rx(rx),
        .rx_data(rx_data),
        .rx_valid(rx_valid),
        .rx_busy(rx_busy),
        .framing_error(framing_error)
    );

    // 50 MHz clock generation
    always #10 clk = ~clk;

    // Monitor receiver outputs
    always @(negedge clk) begin
        if (!rst) begin

            if (rx_valid) begin
                valid_count = valid_count + 1;
                last_data = rx_data;
            end

            if (framing_error)
                error_count = error_count + 1;

        end
    end

    // Generate a serial UART frame
    task automatic send_frame(
        input [7:0] data,
        input stop_bit
    );

        integer i;

        begin
            // Start bit
            @(negedge clk);
            #3;
            rx = 0;
            #BIT_TIME;

            // Send eight data bits
            for (i = 0; i < 8; i = i+1) begin
                rx = data[i];
                #BIT_TIME;
            end

            // Stop bit
            rx = stop_bit;
            #BIT_TIME;

            // Return to idle
            rx = 1;
            #(BIT_TIME*2);
        end

    endtask

    // Test valid UART frames
    task automatic test_valid(
        input [7:0] data
    );

        integer old_valid;
        integer old_error;

        begin
            old_valid = valid_count;
            old_error = error_count;

            send_frame(data, 1'b1);

            if ((valid_count == old_valid+1) &&
                (error_count == old_error) &&
                (last_data === data) &&
                (rx_busy === 0)) begin

                pass_count = pass_count + 1;

                $display("PASS: Sent=%h Received=%h",
                         data, last_data);
            end
            else begin
                fail_count = fail_count + 1;

                $display("FAIL: Sent=%h Received=%h",
                         data, last_data);
            end
        end

    endtask

    // Test invalid stop bit
    task automatic test_framing_error;

        integer old_valid;
        integer old_error;

        begin
            old_valid = valid_count;
            old_error = error_count;

            send_frame(8'h41, 1'b0);

            if ((error_count == old_error+1) &&
                (valid_count == old_valid) &&
                (rx_busy === 0)) begin

                pass_count = pass_count + 1;
                $display("PASS: Framing error detected");
            end
            else begin
                fail_count = fail_count + 1;
                $display("FAIL: Framing error test");
            end
        end

    endtask

    // Test false start detection
    task automatic test_false_start;

        integer old_valid;
        integer old_error;

        begin
            old_valid = valid_count;
            old_error = error_count;

            @(negedge clk);
            #3;
            rx = 0;

            #(BIT_TIME/4);
            rx = 1;

            #(BIT_TIME*2);

            if ((valid_count == old_valid) &&
                (error_count == old_error) &&
                (rx_busy === 0)) begin

                pass_count = pass_count + 1;
                $display("PASS: False start rejected");
            end
            else begin
                fail_count = fail_count + 1;
                $display("FAIL: False start test");
            end
        end

    endtask

    // Main verification sequence
    initial begin

        $dumpfile("dump.vcd");
        $dumpvars(0, tb_uart_rx);

        rst = 1;
        rx = 1;

        #100;
        rst = 0;

        $display("UART RX VERIFICATION STARTED");

        // Seven valid data tests
        test_valid(8'h41);
        test_valid(8'h00);
        test_valid(8'hFF);
        test_valid(8'h55);
        test_valid(8'hAA);
        test_valid(8'h80);
        test_valid(8'h01);

        // Negative test cases
        test_framing_error;
        test_false_start;

        // Verification summary
        $display("------------------------");
        $display("Total Tests: %0d",
                 pass_count + fail_count);
        $display("Passed: %0d", pass_count);
        $display("Failed: %0d", fail_count);
        $display("------------------------");

        if (fail_count == 0)
            $display("ALL RX TESTS PASSED");
        else
            $fatal(1, "RX VERIFICATION FAILED");

        $finish;

    end

    // Simulation watchdog
    initial begin
        #20000000;
        $fatal(1, "Simulation timeout");
    end

endmodule
