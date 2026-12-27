
`timescale 1ns/1ps

// ====================================
// MODULE 1: UART TRANSMITTER
// ====================================

module uart_tx #(
    parameter CLKS_PER_BIT = 5208
)(
    input wire clk,
    input wire rst,
    input wire tx_start,
    input wire [7:0] tx_data,

    output reg tx,
    output reg tx_busy,
    output reg tx_done
);

    localparam IDLE  = 2'b00;
    localparam START = 2'b01;
    localparam DATA  = 2'b10;
    localparam STOP  = 2'b11;

    reg [1:0] state;
    reg [12:0] clk_count;
    reg [2:0] bit_index;
    reg [7:0] shift_reg;

    always @(posedge clk) begin

        if (rst) begin
            state     <= IDLE;
            clk_count <= 0;
            bit_index <= 0;
            shift_reg <= 0;
            tx        <= 1;
            tx_busy   <= 0;
            tx_done   <= 0;
        end

        else begin

            tx_done <= 0;

            case (state)

                IDLE: begin
                    tx        <= 1;
                    tx_busy   <= 0;
                    clk_count <= 0;
                    bit_index <= 0;

                    if (tx_start) begin
                        shift_reg <= tx_data;
                        tx_busy   <= 1;
                        tx        <= 0;
                        state     <= START;
                    end
                end

                START: begin
                    if (clk_count ==
                        CLKS_PER_BIT-1) begin

                        clk_count <= 0;
                        tx        <= shift_reg[0];
                        state     <= DATA;
                    end
                    else
                        clk_count <= clk_count + 1;
                end

                DATA: begin
                    if (clk_count ==
                        CLKS_PER_BIT-1) begin

                        clk_count <= 0;

                        if (bit_index == 7) begin
                            tx    <= 1;
                            state <= STOP;
                        end
                        else begin
                            shift_reg <= shift_reg >> 1;
                            tx        <= shift_reg[1];
                            bit_index <= bit_index + 1;
                        end
                    end
                    else
                        clk_count <= clk_count + 1;
                end

                STOP: begin
                    if (clk_count ==
                        CLKS_PER_BIT-1) begin

                        clk_count <= 0;
                        tx_busy   <= 0;
                        tx_done   <= 1;
                        state     <= IDLE;
                    end
                    else
                        clk_count <= clk_count + 1;
                end

                default: begin
                    state   <= IDLE;
                    tx      <= 1;
                    tx_busy <= 0;
                end

            endcase
        end
    end

endmodule


// ====================================
// MODULE 2: UART RECEIVER
// ====================================

module uart_rx #(
    parameter CLKS_PER_BIT = 5208
)(
    input wire clk,
    input wire rst,
    input wire rx,

    output reg [7:0] rx_data,
    output reg rx_valid,
    output reg rx_busy,
    output reg framing_error
);

    localparam IDLE  = 2'b00;
    localparam START = 2'b01;
    localparam DATA  = 2'b10;
    localparam STOP  = 2'b11;

    reg [1:0] state;
    reg [12:0] clk_count;
    reg [2:0] bit_index;
    reg [7:0] data_reg;

    reg rx_meta;
    reg rx_sync;

    // Two-flip-flop synchronizer
    always @(posedge clk) begin
        if (rst) begin
            rx_meta <= 1;
            rx_sync <= 1;
        end
        else begin
            rx_meta <= rx;
            rx_sync <= rx_meta;
        end
    end

    // Receiver FSM
    always @(posedge clk) begin

        if (rst) begin
            state         <= IDLE;
            clk_count     <= 0;
            bit_index     <= 0;
            data_reg      <= 0;
            rx_data       <= 0;
            rx_valid      <= 0;
            rx_busy       <= 0;
            framing_error <= 0;
        end

        else begin

            rx_valid      <= 0;
            framing_error <= 0;

            case (state)

                IDLE: begin
                    clk_count <= 0;
                    bit_index <= 0;
                    rx_busy   <= 0;

                    if (rx_sync == 0) begin
                        rx_busy <= 1;
                        state   <= START;
                    end
                end

                START: begin
                    if (clk_count ==
                        (CLKS_PER_BIT/2)-1) begin

                        clk_count <= 0;

                        if (rx_sync == 0)
                            state <= DATA;
                        else begin
                            state   <= IDLE;
                            rx_busy <= 0;
                        end
                    end
                    else
                        clk_count <= clk_count + 1;
                end

                DATA: begin
                    if (clk_count ==
                        CLKS_PER_BIT-1) begin

                        clk_count <= 0;

                        data_reg[bit_index] <= rx_sync;

                        if (bit_index == 7) begin
                            bit_index <= 0;
                            state     <= STOP;
                        end
                        else
                            bit_index <= bit_index + 1;
                    end
                    else
                        clk_count <= clk_count + 1;
                end

                STOP: begin
                    if (clk_count ==
                        CLKS_PER_BIT-1) begin

                        clk_count <= 0;
                        rx_busy   <= 0;

                        if (rx_sync == 1) begin
                            rx_data  <= data_reg;
                            rx_valid <= 1;
                        end
                        else
                            framing_error <= 1;

                        state <= IDLE;
                    end
                    else
                        clk_count <= clk_count + 1;
                end

                default: begin
                    state   <= IDLE;
                    rx_busy <= 0;
                end

            endcase
        end
    end

endmodule


// ====================================
// MODULE 3: UART TOP-LEVEL LOOPBACK
// ====================================

module uart_top #(
    parameter CLKS_PER_BIT = 5208
)(
    input wire clk,
    input wire rst,
    input wire tx_start,
    input wire [7:0] tx_data,

    output wire [7:0] rx_data,
    output wire tx_busy,
    output wire tx_done,
    output wire rx_busy,
    output wire rx_valid,
    output wire framing_error,
    output wire serial_line
);

    // Transmitter instance
    uart_tx #(
        .CLKS_PER_BIT(CLKS_PER_BIT)
    ) transmitter (
        .clk(clk),
        .rst(rst),
        .tx_start(tx_start),
        .tx_data(tx_data),
        .tx(serial_line),
        .tx_busy(tx_busy),
        .tx_done(tx_done)
    );

    // Receiver instance
    uart_rx #(
        .CLKS_PER_BIT(CLKS_PER_BIT)
    ) receiver (
        .clk(clk),
        .rst(rst),
        .rx(serial_line),
        .rx_data(rx_data),
        .rx_valid(rx_valid),
        .rx_busy(rx_busy),
        .framing_error(framing_error)
    );

endmodule

