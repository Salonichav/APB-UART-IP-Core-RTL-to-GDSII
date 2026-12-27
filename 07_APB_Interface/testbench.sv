
`timescale 1ns/1ps

module tb_apb_uart;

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

    wire tx_wr_en;
    wire [7:0] tx_data;

    reg tx_full;
    reg tx_empty;

    wire rx_rd_en;
    reg [7:0] rx_data;
    reg rx_full;
    reg rx_empty;

    reg tx_busy;
    reg rx_busy;

    wire tx_enable;
    wire rx_enable;

    reg [7:0] captured_tx;
    reg [31:0] read_value;
    reg error_value;

    integer tx_write_count = 0;
    integer rx_read_count = 0;
    integer pass_count = 0;
    integer fail_count = 0;
    integer wait_count;

    // Device Under Test
    apb_uart dut (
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
        .tx_wr_en(tx_wr_en),
        .tx_data(tx_data),
        .tx_full(tx_full),
        .tx_empty(tx_empty),
        .rx_rd_en(rx_rd_en),
        .rx_data(rx_data),
        .rx_full(rx_full),
        .rx_empty(rx_empty),
        .tx_busy(tx_busy),
        .rx_busy(rx_busy),
        .tx_enable(tx_enable),
        .rx_enable(rx_enable)
    );

    // 50 MHz clock
    always #10 PCLK = ~PCLK;

    // Mock FIFO behavior
    always @(posedge PCLK) begin

        if (PRESETn) begin

            if (tx_wr_en) begin
                captured_tx <= tx_data;
                tx_write_count <= tx_write_count + 1;
            end

            if (rx_rd_en) begin
                rx_data <= 8'hA5;
                rx_empty <= 1;
                rx_read_count <= rx_read_count + 1;
            end

        end

    end

    // APB write transaction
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

    // APB read transaction
    task apb_read;
        input [7:0] addr;

        begin

            wait_count = 0;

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

            while (!PREADY) begin
                wait_count = wait_count + 1;
                @(posedge PCLK);
            end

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

    initial begin

        $dumpfile("dump.vcd");
        $dumpvars(0, tb_apb_uart);

        PRESETn = 0;
        PSEL = 0;
        PENABLE = 0;
        PWRITE = 0;
        PADDR = 0;
        PWDATA = 0;

        tx_full = 0;
        tx_empty = 1;
        rx_full = 0;
        rx_empty = 1;

        rx_data = 0;
        tx_busy = 0;
        rx_busy = 0;

        repeat (3) @(negedge PCLK);
        PRESETn = 1;

        $display("========================");
        $display("APB VERIFICATION STARTED");
        $display("========================");

        // TC01: Reset control register
        apb_read(8'h0C);

        check_result(
            read_value == 0 &&
            !tx_enable &&
            !rx_enable &&
            !error_value,
            "TC01 - Reset operation"
        );

        // TC02: Enable transmitter and receiver
        apb_write(8'h0C, 32'h00000003);

        check_result(
            tx_enable &&
            rx_enable &&
            !error_value,
            "TC02 - Control register write"
        );

        // TC03: Read control register
        apb_read(8'h0C);

        check_result(
            read_value == 32'h00000003 &&
            !error_value,
            "TC03 - Control register read"
        );

        // TC04: Write TX data
        apb_write(8'h00, 32'h00000041);

        check_result(
            captured_tx == 8'h41 &&
            tx_write_count == 1 &&
            !error_value,
            "TC04 - TX data write"
        );

        // TC05: Write when TX FIFO is full
        tx_full = 1;
        tx_empty = 0;

        apb_write(8'h00, 32'h00000055);

        check_result(
            error_value &&
            tx_write_count == 1,
            "TC05 - TX FIFO full protection"
        );

        tx_full = 0;

        // TC06: Read RX data
        rx_empty = 0;

        apb_read(8'h04);

        check_result(
            read_value == 32'h000000A5 &&
            rx_read_count == 1 &&
            wait_count == 1 &&
            !error_value,
            "TC06 - RX data read with wait state"
        );

        // TC07: Read empty RX FIFO
        apb_read(8'h04);

        check_result(
            error_value &&
            rx_read_count == 1,
            "TC07 - RX FIFO empty protection"
        );

        // TC08: Status register
        tx_full = 1;
        tx_empty = 0;
        rx_full = 0;
        rx_empty = 1;
        tx_busy = 1;
        rx_busy = 0;

        apb_read(8'h08);

        check_result(
            read_value == 32'h00000019 &&
            !error_value,
            "TC08 - Status register read"
        );

        // TC09: Invalid address
        apb_read(8'h20);

        check_result(
            error_value,
            "TC09 - Invalid address detection"
        );

        // TC10: Write to read-only register
        apb_write(8'h08, 32'hFFFFFFFF);

        check_result(
            error_value,
            "TC10 - Read-only register protection"
        );

        // TC11: Read from write-only register
        apb_read(8'h00);

        check_result(
            error_value,
            "TC11 - Write-only register protection"
        );

        // TC12: Disable UART
        apb_write(8'h0C, 32'h00000000);

        check_result(
            !tx_enable &&
            !rx_enable &&
            !error_value,
            "TC12 - UART disable operation"
        );

        // Verification summary
        $display("------------------------");

        $display("Total Tests: %0d",
                 pass_count + fail_count);

        $display("Passed: %0d", pass_count);
        $display("Failed: %0d", fail_count);

        $display("------------------------");

        if (fail_count == 0)
            $display("ALL APB TESTS PASSED");

        else
            $fatal(1, "APB VERIFICATION FAILED");

        $finish;

    end

    // Simulation watchdog
    initial begin
        #1000000;
        $fatal(1, "SIMULATION TIMEOUT");
    end

endmodule
