
`timescale 1ns/1ps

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

    // FSM state definitions
    localparam IDLE  = 2'b00;
    localparam START = 2'b01;
    localparam DATA  = 2'b10;
    localparam STOP  = 2'b11;

    // Internal registers
    reg [1:0] state;
    reg [12:0] clk_count;
    reg [2:0] bit_index;
    reg [7:0] data_reg;

    // Synchronizer registers
    reg rx_meta;
    reg rx_sync;

    // Two-flip-flop synchronizer
    always @(posedge clk) begin
        if (rst) begin
            rx_meta <= 1'b1;
            rx_sync <= 1'b1;
        end
        else begin
            rx_meta <= rx;
            rx_sync <= rx_meta;
        end
    end

    // UART receiver FSM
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
