`timescale 1ns/1ps

module tb_uart_sv;

    // Configuration
    localparam CLKS_PER_BIT = 16;
    localparam NUM_RANDOM = 100;
    localparam TOTAL_BYTES = 256 + NUM_RANDOM;

    // Clock and reset
    logic PCLK = 0;
    logic PRESETn;

    // APB signals
    logic PSEL;
    logic PENABLE;
    logic PWRITE;

    logic [7:0] PADDR;
    logic [31:0] PWDATA;

    wire [31:0] PRDATA;
    wire PREADY;
    wire PSLVERR;

    // UART signals
    wire uart_txd;
    wire uart_rxd;

    wire framing_error;
    wire rx_overflow;

    // APB transaction results
    logic [31:0] read_value;
    logic error_value;

    // Scoreboard
    logic [7:0] expected_data [0:TOTAL_BYTES-1];

    integer write_index = 0;
    integer read_index = 0;

    // Verification counters
    integer pass_count = 0;
    integer fail_count = 0;

    integer assertion_errors = 0;
    integer frame_errors = 0;
    integer overflow_errors = 0;

    // Coverage tracking
    bit [255:0] data_coverage = '0;

    integer unique_values = 0;

    integer i;
    integer j;

    integer seed = 12345;
    integer random_init;

    logic [7:0] random_data;

    // External UART loopback
    assign uart_rxd = uart_txd;

    // Device Under Test
    uart_ip_core #(
        .CLKS_PER_BIT(CLKS_PER_BIT)
    ) dut (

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


    // ========================================
    // APB DRIVER: WRITE TRANSACTION
    // ========================================

    task automatic apb_write(
        input logic [7:0] addr,
        input logic [31:0] value
    );

        begin

            @(negedge PCLK);

            PSEL = 1;
            PENABLE = 0;
            PWRITE = 1;

            PADDR = addr;
            PWDATA = value;

            @(negedge PCLK);

            PENABLE = 1;

            @(posedge PCLK);

            while (!PREADY)
                @(posedge PCLK);

            error_value = PSLVERR;

            @(negedge PCLK);

            PSEL = 0;
            PENABLE = 0;
            PWRITE = 0;

        end

    endtask


    // ========================================
    // APB DRIVER: READ TRANSACTION
    // ========================================

    task automatic apb_read(
        input logic [7:0] addr
    );

        begin

            @(negedge PCLK);

            PSEL = 1;
            PENABLE = 0;
            PWRITE = 0;

            PADDR = addr;

            @(negedge PCLK);

            PENABLE = 1;

            @(posedge PCLK);

            while (!PREADY)
                @(posedge PCLK);

            read_value = PRDATA;
            error_value = PSLVERR;

            @(negedge PCLK);

            PSEL = 0;
            PENABLE = 0;

        end

    endtask


    // ========================================
    // GENERATOR AND SCOREBOARD INPUT
    // ========================================

    task automatic send_byte(
        input logic [7:0] value
    );

        begin

            // Wait until TX FIFO has space
            apb_read(8'h08);

            while (read_value[0]) begin

                repeat (100) @(negedge PCLK);
                apb_read(8'h08);

            end

            // Send data to DUT
            apb_write(8'h00, {24'b0, value});

            if (error_value !== 1'b0)
                $fatal(1, "Unexpected APB write error");

            // Store expected data
            expected_data[write_index] = value;

            write_index = write_index + 1;

        end

    endtask


    // ========================================
    // MONITOR AND SCOREBOARD COMPARISON
    // ========================================

    task automatic receive_and_check;

        logic [7:0] actual_data;
        logic [7:0] expected_byte;

        begin

            // Wait until RX FIFO contains data
            apb_read(8'h08);

            while (read_value[3]) begin

                repeat (100) @(negedge PCLK);
                apb_read(8'h08);

            end

            // Read received data
            apb_read(8'h04);

            actual_data = read_value[7:0];

            if (read_index >= write_index)
                $fatal(1, "Unexpected received byte");

            expected_byte = expected_data[read_index];

            // Compare expected and actual data
            if ((actual_data === expected_byte) &&
                (error_value === 1'b0)) begin

                pass_count = pass_count + 1;

                data_coverage[actual_data] = 1'b1;

                $display(
                    "PASS: Test %0d Expected=%h Actual=%h",
                    read_index + 1,
                    expected_byte,
                    actual_data
                );

            end

            else begin

                fail_count = fail_count + 1;

                $display(
                    "FAIL: Test %0d Expected=%h Actual=%h",
                    read_index + 1,
                    expected_byte,
                    actual_data
                );

            end

            read_index = read_index + 1;

        end

    endtask


    // ========================================
    // ASSERTIONS AND ERROR MONITOR
    // ========================================

    always @(posedge PCLK) begin

        if (PRESETn) begin

            // Assertion 1:
            // PENABLE requires PSEL
            assert (!(PENABLE && !PSEL))

            else begin

                assertion_errors = assertion_errors + 1;

                $error("APB protocol assertion failed");

            end

            // Assertion 2:
            // TX FIFO count must not exceed depth
            assert (dut.tx_count <= 16)

            else begin

                assertion_errors = assertion_errors + 1;

                $error("TX FIFO count exceeded depth");

            end

            // Assertion 3:
            // RX FIFO count must not exceed depth
            assert (dut.rx_count <= 16)

            else begin

                assertion_errors = assertion_errors + 1;

                $error("RX FIFO count exceeded depth");

            end

            // Monitor UART framing errors
            if (framing_error)
                frame_errors = frame_errors + 1;

            // Monitor RX FIFO overflow
            if (rx_overflow)
                overflow_errors = overflow_errors + 1;

        end

    end


    // ========================================
    // MAIN VERIFICATION SEQUENCE
    // ========================================

    initial begin

        // Initialize random seed
        random_init = $urandom(seed);

        // Initialize signals
        PRESETn = 0;

        PSEL = 0;
        PENABLE = 0;
        PWRITE = 0;

        PADDR = 0;
        PWDATA = 0;

        repeat (5) @(negedge PCLK);

        PRESETn = 1;

        $display("================================");
        $display("SYSTEMVERILOG VERIFICATION");
        $display("================================");

        // Enable UART TX and RX
        apb_write(8'h0C, 32'h00000003);

        if (error_value !== 1'b0)
            $fatal(1, "UART enable failed");


        // ====================================
        // PHASE 1: ALL POSSIBLE BYTE VALUES
        // ====================================

        $display("");
        $display("PHASE 1: ALL 256 BYTE VALUES");

        for (i = 0; i < 256; i = i + 1) begin

            send_byte(i[7:0]);

            receive_and_check();

        end


        // ====================================
        // PHASE 2: RANDOMIZED BURST TESTING
        // ====================================

        $display("");
        $display("PHASE 2: RANDOMIZED BURST TESTING");

        // 25 bursts, 4 random bytes per burst
        for (i = 0; i < NUM_RANDOM; i = i + 4) begin

            // Generate and transmit random data
            for (j = 0; j < 4; j = j + 1) begin

                random_data = $urandom_range(255, 0);

                send_byte(random_data);

            end

            // Receive and verify burst
            for (j = 0; j < 4; j = j + 1) begin

                receive_and_check();

            end

        end


        // Wait for final transmission to finish
        apb_read(8'h08);

        while (read_value[4]) begin

            repeat (100) @(negedge PCLK);

            apb_read(8'h08);

        end

        // Check final FIFO status
        apb_read(8'h08);

        if ((read_value !== 32'h0000000A) ||
            (error_value !== 1'b0))
            $fatal(1, "Final UART status incorrect");


        // ====================================
        // FUNCTIONAL COVERAGE CALCULATION
        // ====================================

        unique_values = 0;

        for (i = 0; i < 256; i = i + 1) begin

            if (data_coverage[i])
                unique_values = unique_values + 1;

        end


        // ====================================
        // FINAL VERIFICATION REPORT
        // ====================================

        $display("");
        $display("================================");
        $display("FINAL VERIFICATION REPORT");
        $display("================================");

        $display("Directed Bytes    : 256");
        $display("Random Bytes      : %0d", NUM_RANDOM);

        $display("Total Transmitted : %0d", write_index);
        $display("Total Received    : %0d", read_index);

        $display("Passed            : %0d", pass_count);
        $display("Failed            : %0d", fail_count);

        $display("Assertion Errors  : %0d", assertion_errors);
        $display("Framing Errors    : %0d", frame_errors);
        $display("Overflow Errors   : %0d", overflow_errors);

        $display("Unique Byte Values: %0d / 256",
                 unique_values);

        $display("Data Coverage     : %0.2f%%",
                 (unique_values * 100.0) / 256.0);

        $display("================================");

        if ((fail_count == 0) &&
            (assertion_errors == 0) &&
            (frame_errors == 0) &&
            (overflow_errors == 0) &&
            (write_index == TOTAL_BYTES) &&
            (read_index == TOTAL_BYTES) &&
            (pass_count == TOTAL_BYTES) &&
            (unique_values == 256)) begin

            $display("ALL SYSTEMVERILOG TESTS PASSED");

        end

        else begin

            $fatal(1, "SYSTEMVERILOG VERIFICATION FAILED");

        end

        $finish;

    end


    // Simulation watchdog: 1 second
    initial begin

        #1000000000;

        $fatal(1, "SIMULATION TIMEOUT");

    end

endmodule
