`timescale 1ns/1ps

module tb_uart_ip_core;

    reg PCLK = 0;
    reg PRESETn;

    reg PSEL;
    reg PENABLE;
    reg PWRITE;

    reg [7:0] PADDR;
    reg [31:0] PWDATA;

    wire [31:0] PRDATA;
    wire PREADY;
    wire PSLVERR;

    wire uart_txd;
    wire uart_rxd;

    wire framing_error;
    wire rx_overflow;

    reg [31:0] read_value;
    reg error_value;

    integer pass_count = 0;
    integer fail_count = 0;
    integer frame_errors = 0;
    integer overflow_errors = 0;
    integer i;

    // External serial loopback
    assign uart_rxd = uart_txd;

    // Device Under Test
    uart_ip_core dut (
        .PCLK(PCLK),
        .PRESETn(PRESETn),
        .PSEL(PSEL),
        .PENABLE(PENABLE),
        .PWRITE(PWRITE),
        .PADDR(PADDR),
        .PWDATA(PWDATA),
        .PRDATA(PRDATA),
        .PREADY(PREADY),
        .PSLVERR(PSLVERR),
        .uart_rxd(uart_rxd),
        .uart_txd(uart_txd),
        .framing_error(framing_error),
        .rx_overflow(rx_overflow)
    );

    // 50 MHz clock
    always #10 PCLK = ~PCLK;

    // Error monitor
    always @(posedge PCLK) begin
        if (PRESETn) begin
            if (framing_error)
                frame_errors = frame_errors + 1;

            if (rx_overflow)
                overflow_errors = overflow_errors + 1;
        end
    end

    // APB write task
    task apb_write;
        input [7:0] addr;
        input [31:0] value;

        begin

            // Setup phase
            @(negedge PCLK);

            PSEL = 1;
            PENABLE = 0;
            PWRITE = 1;
            PADDR = addr;
            PWDATA = value;

            // Access phase
            @(negedge PCLK);
            PENABLE = 1;

            @(posedge PCLK);

            while (!PREADY)
                @(posedge PCLK);

            error_value = PSLVERR;

            // End transaction
            @(negedge PCLK);

            PSEL = 0;
            PENABLE = 0;
            PWRITE = 0;

        end

    endtask

    // APB read task
    task apb_read;
        input [7:0] addr;

        begin

            // Setup phase
            @(negedge PCLK);

            PSEL = 1;
            PENABLE = 0;
            PWRITE = 0;
            PADDR = addr;

            // Access phase
            @(negedge PCLK);
            PENABLE = 1;

            @(posedge PCLK);

            while (!PREADY)
                @(posedge PCLK);

            read_value = PRDATA;
            error_value = PSLVERR;

            // End transaction
            @(negedge PCLK);

            PSEL = 0;
            PENABLE = 0;

        end

    endtask

    // Automatic result checker
    task check_result;
        input condition;
        input [8*80-1:0] test_name;

        begin

            if (condition === 1'b1) begin

                pass_count = pass_count + 1;
                $display("PASS: %0s", test_name);

            end

            else begin

                fail_count = fail_count + 1;
                $display("FAIL: %0s", test_name);

            end

        end

    endtask

    // Write byte through APB
    task send_byte;
        input [7:0] value;

        begin

            apb_write(8'h00, {24'b0, value});

            if (error_value !== 1'b0)
                $fatal(1, "Unexpected TX write error");

        end

    endtask

    // Wait for RX FIFO and read byte
    task receive_byte;
        input [7:0] expected;

        begin

            apb_read(8'h08);

            // STATUS bit 3 = RX FIFO empty
            while (read_value[3] == 1'b1) begin

                repeat (100) @(negedge PCLK);
                apb_read(8'h08);

            end

            apb_read(8'h04);

            if (read_value !== {24'b0, expected}
                || error_value !== 1'b0)

                $fatal(1,
                    "Data mismatch: expected=%h received=%h",
                    expected, read_value[7:0]);

            $display("  Sent=%h Received=%h",
                     expected, read_value[7:0]);

        end

    endtask

    // Single-byte loopback test
    task test_byte;
        input [7:0] value;
        input [8*80-1:0] test_name;

        begin

            send_byte(value);
            receive_byte(value);

            check_result(1'b1, test_name);

        end

    endtask

    initial begin

        $dumpfile("dump.vcd");
        $dumpvars(0, tb_uart_ip_core);

        // Initialize signals
        PRESETn = 0;
        PSEL = 0;
        PENABLE = 0;
        PWRITE = 0;
        PADDR = 0;
        PWDATA = 0;

        repeat (5) @(negedge PCLK);
        PRESETn = 1;

        $display("==============================");
        $display("UART IP VERIFICATION STARTED");
        $display("==============================");

        // TC01: Reset status
        apb_read(8'h08);

        check_result(
            read_value == 32'h0000000A &&
            !error_value,
            "TC01 - Reset status"
        );

        // TC02: Enable UART
        apb_write(8'h0C, 32'h00000003);
        apb_read(8'h0C);

        check_result(
            read_value == 32'h00000003 &&
            !error_value,
            "TC02 - UART enable"
        );

        // TC03-TC09: Individual bytes
        test_byte(8'h41, "TC03 - ASCII A");
        test_byte(8'h00, "TC04 - All zeros");
        test_byte(8'hFF, "TC05 - All ones");
        test_byte(8'h55, "TC06 - Pattern 55");
        test_byte(8'hAA, "TC07 - Pattern AA");
        test_byte(8'h80, "TC08 - MSB set");
        test_byte(8'h01, "TC09 - LSB set");

        // TC10: Burst transmission
        send_byte(8'h11);
        send_byte(8'h22);
        send_byte(8'h33);
        send_byte(8'h44);

        receive_byte(8'h11);
        receive_byte(8'h22);
        receive_byte(8'h33);
        receive_byte(8'h44);

        check_result(
            1'b1,
            "TC10 - Burst transmission and ordering"
        );

        // Wait for transmitter to finish
        apb_read(8'h08);

        while (read_value[4]) begin
            repeat (100) @(negedge PCLK);
            apb_read(8'h08);
        end

        // Disable TX but keep RX enabled
        apb_write(8'h0C, 32'h00000002);

        // TC11: Fill TX FIFO
        for (i = 0; i < 16; i = i+1)
            send_byte(i[7:0]);

        apb_read(8'h08);

        check_result(
            read_value[0] &&
            !read_value[1] &&
            !error_value,
            "TC11 - TX FIFO full"
        );

        // TC12: Reject extra TX byte
        apb_write(8'h00, 32'h000000FF);

        check_result(
            error_value,
            "TC12 - TX FIFO full protection"
        );

        // Enable transmitter again
        apb_write(8'h0C, 32'h00000003);

        // TC13: Drain and verify all 16 bytes
        for (i = 0; i < 16; i = i+1)
            receive_byte(i[7:0]);

        check_result(
            1'b1,
            "TC13 - Full FIFO data integrity"
        );

        // TC14: Read empty RX FIFO
        apb_read(8'h04);

        check_result(
            error_value,
            "TC14 - RX FIFO empty protection"
        );

        // TC15: Invalid address
        apb_read(8'h20);

        check_result(
            error_value,
            "TC15 - Invalid APB address"
        );

        // Wait until TX is idle
        apb_read(8'h08);

        while (read_value[4]) begin
            repeat (100) @(negedge PCLK);
            apb_read(8'h08);
        end

        // TC16: Final FIFO status
        apb_read(8'h08);

        check_result(
            read_value == 32'h0000000A &&
            !error_value,
            "TC16 - Final idle status"
        );

        // TC17: Error-free communication
        check_result(
            frame_errors == 0 &&
            overflow_errors == 0,
            "TC17 - No UART communication errors"
        );

        // Verification summary
        $display("------------------------------");

        $display("Total Tests: %0d",
                 pass_count + fail_count);

        $display("Passed: %0d", pass_count);
        $display("Failed: %0d", fail_count);

        $display("------------------------------");

        if (fail_count == 0)
            $display("ALL UART IP TESTS PASSED");

        else
            $fatal(1, "UART IP VERIFICATION FAILED");

        $finish;

    end

    // Simulation watchdog: 100 ms
    initial begin
        #100000000;
        $fatal(1, "SIMULATION TIMEOUT");
    end

endmodule