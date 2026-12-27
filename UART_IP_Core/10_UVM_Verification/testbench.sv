`timescale 1ns/1ps

`include "uvm_macros.svh"

import uvm_pkg::*;


// ============================================
// 1. APB INTERFACE
// ============================================

interface apb_if(input logic PCLK);

    logic PRESETn;
    logic PSEL;
    logic PENABLE;
    logic PWRITE;

    logic [7:0] PADDR;
    logic [31:0] PWDATA;
    logic [31:0] PRDATA;

    logic PREADY;
    logic PSLVERR;

endinterface


// ============================================
// 2. UVM TRANSACTION
// ============================================

class apb_transaction extends uvm_sequence_item;

    rand bit write;
    rand bit [7:0] addr;
    rand bit [31:0] data;

    logic [31:0] read_data;
    logic error;

    `uvm_object_utils(apb_transaction)

    function new(string name = "apb_transaction");
        super.new(name);
    endfunction

endclass


// ============================================
// 3. UVM SEQUENCE
// ============================================

class uart_sequence extends uvm_sequence #(apb_transaction);

    `uvm_object_utils(uart_sequence)

    function new(string name = "uart_sequence");
        super.new(name);
    endfunction

    task apb_access(
        input bit wr,
        input bit [7:0] address,
        input bit [31:0] value,
        output logic [31:0] result
    );

        apb_transaction tr;

        tr = apb_transaction::type_id::create("tr");

        start_item(tr);

        tr.write = wr;
        tr.addr = address;
        tr.data = value;

        finish_item(tr);

        result = tr.read_data;

        if (tr.error !== 1'b0)
            `uvm_fatal("SEQUENCE", "Unexpected APB error")

    endtask


    task receive_byte();

        logic [31:0] status;
        logic [31:0] result;

        int polls;

        polls = 0;

        do begin

            apb_access(0, 8'h08, 0, status);

            polls++;

            if (polls > 1000)
                `uvm_fatal("SEQUENCE", "RX polling timeout")

        end while (status[3] !== 1'b0);

        apb_access(0, 8'h04, 0, result);

    endtask


    task body();

        logic [31:0] result;
        apb_transaction tr;

        `uvm_info("SEQUENCE",
                  "Starting UART UVM verification",
                  UVM_LOW)

        // Enable UART TX and RX
        apb_access(1, 8'h0C, 32'h03, result);

        // Verify all 256 byte values
        for (int i = 0; i < 256; i++) begin

            apb_access(1, 8'h00, i, result);

            receive_byte();

        end

        // 25 randomized bursts of 4 bytes
        for (int i = 0; i < 25; i++) begin

            for (int j = 0; j < 4; j++) begin

                tr = apb_transaction::type_id::create("random_tr");

                start_item(tr);

                if (!tr.randomize() with {
                    write == 1;
                    addr == 8'h00;
                    data inside {[0:255]};
                })
                    `uvm_fatal("RANDOM", "Randomization failed")

                finish_item(tr);

                if (tr.error !== 1'b0)
                    `uvm_fatal("SEQUENCE", "TX write failed")

            end

            for (int j = 0; j < 4; j++)
                receive_byte();

        end

        // Wait for TX to finish
        do begin
            apb_access(0, 8'h08, 0, result);
        end while (result[4] !== 1'b0);

        if (result !== 32'h0000000A)
            `uvm_error("SEQUENCE", "Final UART status incorrect")

        `uvm_info("SEQUENCE",
                  "All stimulus completed",
                  UVM_LOW)

    endtask

endclass


// ============================================
// 4. UVM DRIVER
// ============================================

class apb_driver extends uvm_driver #(apb_transaction);

    `uvm_component_utils(apb_driver)

    virtual apb_if vif;

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);

        super.build_phase(phase);

        if (!uvm_config_db #(virtual apb_if)::get(
            this, "", "vif", vif))
            `uvm_fatal("DRIVER", "Virtual interface not found")

    endfunction

    task run_phase(uvm_phase phase);

        apb_transaction tr;

        vif.PSEL = 0;
        vif.PENABLE = 0;
        vif.PWRITE = 0;
        vif.PADDR = 0;
        vif.PWDATA = 0;

        wait (vif.PRESETn === 1'b1);

        forever begin

            seq_item_port.get_next_item(tr);

            // APB setup phase
            @(negedge vif.PCLK);

            vif.PSEL = 1;
            vif.PENABLE = 0;
            vif.PWRITE = tr.write;
            vif.PADDR = tr.addr;
            vif.PWDATA = tr.data;

            // APB access phase
            @(negedge vif.PCLK);

            vif.PENABLE = 1;

            @(posedge vif.PCLK);

            while (vif.PREADY !== 1'b1)
                @(posedge vif.PCLK);

            tr.read_data = vif.PRDATA;
            tr.error = vif.PSLVERR;

            // End APB transaction
            @(negedge vif.PCLK);

            vif.PSEL = 0;
            vif.PENABLE = 0;
            vif.PWRITE = 0;

            seq_item_port.item_done();

        end

    endtask

endclass


// ============================================
// 5. UVM MONITOR
// ============================================

class apb_monitor extends uvm_monitor;

    `uvm_component_utils(apb_monitor)

    virtual apb_if vif;

    uvm_analysis_port #(apb_transaction) analysis_port;

    function new(string name, uvm_component parent);

        super.new(name, parent);

        analysis_port = new("analysis_port", this);

    endfunction

    function void build_phase(uvm_phase phase);

        super.build_phase(phase);

        if (!uvm_config_db #(virtual apb_if)::get(
            this, "", "vif", vif))
            `uvm_fatal("MONITOR", "Virtual interface not found")

    endfunction

    task run_phase(uvm_phase phase);

        apb_transaction tr;

        forever begin

            @(posedge vif.PCLK);

            if (vif.PRESETn &&
                vif.PSEL &&
                vif.PENABLE &&
                vif.PREADY) begin

                tr = apb_transaction::type_id::create("tr");

                tr.write = vif.PWRITE;
                tr.addr = vif.PADDR;
                tr.data = vif.PWDATA;
                tr.read_data = vif.PRDATA;
                tr.error = vif.PSLVERR;

                analysis_port.write(tr);

            end

        end

    endtask

endclass


// ============================================
// 6. UVM SCOREBOARD
// ============================================

class uart_scoreboard extends uvm_scoreboard;

    `uvm_component_utils(uart_scoreboard)

    uvm_analysis_imp #(apb_transaction,
                       uart_scoreboard) analysis_export;

    bit [7:0] expected_queue[$];

    bit [255:0] coverage_map = '0;

    int pass_count = 0;
    int fail_count = 0;
    int tx_count = 0;
    int rx_count = 0;

    function new(string name, uvm_component parent);

        super.new(name, parent);

        analysis_export = new("analysis_export", this);

    endfunction

    function void write(apb_transaction tr);

        bit [7:0] expected;
        logic [7:0] actual;

        if (tr.error !== 1'b0) begin

            `uvm_error("SCOREBOARD", "Unexpected APB error")

            return;

        end

        // Store successfully transmitted data
        if (tr.write && tr.addr == 8'h00) begin

            expected_queue.push_back(tr.data[7:0]);

            tx_count++;

        end

        // Compare received data
        if (!tr.write && tr.addr == 8'h04) begin

            rx_count++;

            if (expected_queue.size() == 0) begin

                fail_count++;

                `uvm_error("SCOREBOARD",
                           "Unexpected received data")

                return;

            end

            expected = expected_queue.pop_front();

            actual = tr.read_data[7:0];

            if (actual === expected) begin

                pass_count++;

                coverage_map[actual] = 1;

                `uvm_info("SCOREBOARD",
                    $sformatf(
                        "PASS: Test %0d Expected=%h Actual=%h",
                        pass_count, expected, actual),
                    UVM_LOW)

            end
            else begin

                fail_count++;

                `uvm_error("SCOREBOARD",
                    $sformatf(
                        "FAIL: Expected=%h Actual=%h",
                        expected, actual))

            end

        end

    endfunction


    function void check_phase(uvm_phase phase);

        super.check_phase(phase);

        if (expected_queue.size() != 0)
            `uvm_error("SCOREBOARD", "Unreceived data remains")

        if (tx_count != 356 ||
            rx_count != 356 ||
            pass_count != 356 ||
            fail_count != 0)
            `uvm_error("SCOREBOARD", "Byte count check failed")

        if ($countones(coverage_map) != 256)
            `uvm_error("COVERAGE", "Byte coverage incomplete")

    endfunction


    function void report_phase(uvm_phase phase);

        int unique_values;

        super.report_phase(phase);

        unique_values = $countones(coverage_map);

        $display("");
        $display("================================");
        $display("UVM VERIFICATION REPORT");
        $display("================================");

        $display("Transmitted : %0d", tx_count);
        $display("Received    : %0d", rx_count);
        $display("Passed      : %0d", pass_count);
        $display("Failed      : %0d", fail_count);

        $display("Unique Bytes: %0d / 256",
                 unique_values);

        $display("Data Coverage: %0.2f%%",
                 unique_values * 100.0 / 256.0);

        $display("Pending Bytes: %0d",
                 expected_queue.size());

        $display("================================");

    endfunction

endclass


// ============================================
// 7. UVM AGENT
// ============================================

class apb_agent extends uvm_agent;

    `uvm_component_utils(apb_agent)

    apb_driver driver;
    apb_monitor monitor;

    uvm_sequencer #(apb_transaction) sequencer;

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);

        super.build_phase(phase);

        driver = apb_driver::type_id::create(
            "driver", this);

        monitor = apb_monitor::type_id::create(
            "monitor", this);

        sequencer =
            uvm_sequencer #(apb_transaction)::type_id::create(
                "sequencer", this);

    endfunction

    function void connect_phase(uvm_phase phase);

        super.connect_phase(phase);

        driver.seq_item_port.connect(
            sequencer.seq_item_export);

    endfunction

endclass


// ============================================
// 8. UVM ENVIRONMENT
// ============================================

class uart_env extends uvm_env;

    `uvm_component_utils(uart_env)

    apb_agent agent;
    uart_scoreboard scoreboard;

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);

        super.build_phase(phase);

        agent = apb_agent::type_id::create(
            "agent", this);

        scoreboard = uart_scoreboard::type_id::create(
            "scoreboard", this);

    endfunction

    function void connect_phase(uvm_phase phase);

        super.connect_phase(phase);

        agent.monitor.analysis_port.connect(
            scoreboard.analysis_export);

    endfunction

endclass


// ============================================
// 9. UVM TEST
// ============================================

class uart_test extends uvm_test;

    `uvm_component_utils(uart_test)

    uart_env env;

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);

        super.build_phase(phase);

        env = uart_env::type_id::create("env", this);

    endfunction

    task run_phase(uvm_phase phase);

        uart_sequence seq;

        phase.raise_objection(this);

        seq = uart_sequence::type_id::create("seq");

        seq.start(env.agent.sequencer);

        phase.drop_objection(this);

    endtask

endclass


// ============================================
// 10. TOP-LEVEL TESTBENCH
// ============================================

module tb_uvm;

    logic PCLK = 0;

    always #10 PCLK = ~PCLK;

    apb_if bus(PCLK);

    wire uart_txd;
    wire uart_rxd;

    wire framing_error;
    wire rx_overflow;

    assign uart_rxd = uart_txd;

    // Accelerated UART simulation
    uart_ip_core #(
        .CLKS_PER_BIT(16)
    ) dut (

        .PCLK(PCLK),
        .PRESETn(bus.PRESETn),

        .PSEL(bus.PSEL),
        .PENABLE(bus.PENABLE),
        .PWRITE(bus.PWRITE),

        .PADDR(bus.PADDR),
        .PWDATA(bus.PWDATA),

        .PRDATA(bus.PRDATA),
        .PREADY(bus.PREADY),
        .PSLVERR(bus.PSLVERR),

        .uart_rxd(uart_rxd),
        .uart_txd(uart_txd),

        .framing_error(framing_error),
        .rx_overflow(rx_overflow)

    );

    // Reset generation
    initial begin

        bus.PRESETn = 0;

        repeat (5) @(negedge PCLK);

        bus.PRESETn = 1;

    end

    // Protocol and UART error monitoring
    always @(posedge PCLK) begin

        if (bus.PRESETn) begin

            assert (!(bus.PENABLE && !bus.PSEL))
                else
                    `uvm_error("ASSERT", "APB protocol error")

            assert (dut.tx_count <= 16)
                else
                    `uvm_error("ASSERT", "TX FIFO count error")

            assert (dut.rx_count <= 16)
                else
                    `uvm_error("ASSERT", "RX FIFO count error")

            if (framing_error)
                `uvm_error("UART", "Framing error detected")

            if (rx_overflow)
                `uvm_error("UART", "RX overflow detected")

        end

    end

    // Start UVM test
    initial begin

        uvm_config_db #(virtual apb_if)::set(
            null, "*", "vif", bus);

        run_test("uart_test");

    end

    // Simulation watchdog
    initial begin

        #10000000;

        $fatal(1, "UVM SIMULATION TIMEOUT");

    end

endmodule