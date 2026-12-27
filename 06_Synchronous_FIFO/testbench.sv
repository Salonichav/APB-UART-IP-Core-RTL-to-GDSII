
`timescale 1ns/1ps

module tb_sync_fifo;

    reg clk = 0;
    reg rst;
    reg wr_en;
    reg rd_en;

    reg [7:0] data_in;
    wire [7:0] data_out;

    wire full;
    wire empty;
    wire overflow;
    wire underflow;
    wire [4:0] count;

    integer pass_count = 0;
    integer fail_count = 0;
    integer i;

    // Device Under Test
    sync_fifo dut (
        .clk(clk),
        .rst(rst),
        .wr_en(wr_en),
        .rd_en(rd_en),
        .data_in(data_in),
        .data_out(data_out),
        .full(full),
        .empty(empty),
        .overflow(overflow),
        .underflow(underflow),
        .count(count)
    );

    // 50 MHz clock
    always #10 clk = ~clk;

    // Reset FIFO
    task reset_fifo;
        begin
            @(negedge clk);
            rst = 1;
            wr_en = 0;
            rd_en = 0;
            data_in = 0;

            repeat (2) @(negedge clk);
            rst = 0;
        end
    endtask

    // Write one byte
    task write_fifo;
        input [7:0] value;
        begin
            @(negedge clk);
            wr_en = 1;
            rd_en = 0;
            data_in = value;

            @(negedge clk);
            wr_en = 0;
        end
    endtask

    // Read one byte
    task read_fifo;
        begin
            @(negedge clk);
            rd_en = 1;
            wr_en = 0;

            @(negedge clk);
            rd_en = 0;
        end
    endtask

    // Simultaneous read and write
    task read_write_fifo;
        input [7:0] value;
        begin
            @(negedge clk);
            wr_en = 1;
            rd_en = 1;
            data_in = value;

            @(negedge clk);
            wr_en = 0;
            rd_en = 0;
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
        $dumpvars(0, tb_sync_fifo);

        rst = 1;
        wr_en = 0;
        rd_en = 0;
        data_in = 0;

        $display("==========================");
        $display("FIFO VERIFICATION STARTED");
        $display("==========================");

        // TEST 1: Reset
        reset_fifo;

        check_result(
            empty && !full && count == 0,
            "TC01 - Reset operation"
        );

        // TEST 2: Single write
        write_fifo(8'h41);

        check_result(
            count == 1 && !empty && !full,
            "TC02 - Single write"
        );

        // TEST 3: Single read
        read_fifo;

        check_result(
            data_out == 8'h41 &&
            empty && count == 0,
            "TC03 - Single read"
        );

        // TEST 4: FIFO ordering
        write_fifo(8'h11);
        write_fifo(8'h22);
        write_fifo(8'h33);

        read_fifo;

        if (data_out !== 8'h11)
            $fatal(1, "FIFO order error");

        read_fifo;

        if (data_out !== 8'h22)
            $fatal(1, "FIFO order error");

        read_fifo;

        check_result(
            data_out == 8'h33 && empty,
            "TC04 - FIFO data ordering"
        );

        // TEST 5: Fill FIFO completely
        reset_fifo;

        for (i = 0; i < 16; i = i+1)
            write_fifo(i);

        check_result(
            full && count == 16,
            "TC05 - FIFO full condition"
        );

        // TEST 6: Overflow
        write_fifo(8'hFF);

        check_result(
            overflow && full && count == 16,
            "TC06 - Overflow detection"
        );

        // TEST 7: Drain FIFO
        for (i = 0; i < 16; i = i+1) begin

            read_fifo;

            if (data_out !== i[7:0])
                $fatal(1, "Drain data mismatch");

        end

        check_result(
            empty && count == 0,
            "TC07 - FIFO empty condition"
        );

        // TEST 8: Underflow
        read_fifo;

        check_result(
            underflow && empty && count == 0,
            "TC08 - Underflow detection"
        );

        // TEST 9: Simultaneous read/write
        reset_fifo;

        write_fifo(8'hA5);
        read_write_fifo(8'h5A);

        check_result(
            data_out == 8'hA5 &&
            count == 1 &&
            !overflow && !underflow,
            "TC09 - Simultaneous read/write"
        );

        read_fifo;

        if (data_out !== 8'h5A)
            $fatal(1, "Simultaneous write lost");

        // TEST 10: Pointer wraparound
        reset_fifo;

        for (i = 0; i < 24; i = i+1) begin

            write_fifo(i);
            read_fifo;

            if (data_out !== i[7:0])
                $fatal(1, "Wraparound mismatch");

        end

        check_result(
            empty && count == 0,
            "TC10 - Pointer wraparound"
        );

        // TEST 11: Reset partially filled FIFO
        write_fifo(8'hAB);
        write_fifo(8'hCD);

        reset_fifo;

        check_result(
            empty && count == 0 &&
            !full && !overflow && !underflow,
            "TC11 - Reset during occupancy"
        );

        // TEST 12: Read/write while full
        for (i = 0; i < 16; i = i+1)
            write_fifo(i);

        read_write_fifo(8'hEE);

        check_result(
            data_out == 8'h00 &&
            full && count == 16 &&
            !overflow && !underflow,
            "TC12 - Simultaneous operation when full"
        );

        // Check remaining FIFO contents
        for (i = 1; i < 16; i = i+1) begin

            read_fifo;

            if (data_out !== i[7:0])
                $fatal(1, "Full FIFO ordering error");

        end

        read_fifo;

        if (data_out !== 8'hEE || !empty)
            $fatal(1, "Final FIFO data mismatch");

        // Verification summary
        $display("--------------------------");
        $display("Total Tests: %0d",
                 pass_count + fail_count);
        $display("Passed: %0d", pass_count);
        $display("Failed: %0d", fail_count);
        $display("--------------------------");

        if (fail_count == 0)
            $display("ALL FIFO TESTS PASSED");
        else
            $fatal(1, "FIFO VERIFICATION FAILED");

        $finish;

    end

    // Simulation watchdog
    initial begin
        #1000000;
        $fatal(1, "SIMULATION TIMEOUT");
    end

endmodule
