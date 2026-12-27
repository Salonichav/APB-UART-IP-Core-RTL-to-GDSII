`timescale 1ns/1ps

// ============================================
// MODULE 1: UART TRANSMITTER
// ============================================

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

    localparam IDLE  = 2'd0;
    localparam START = 2'd1;
    localparam DATA  = 2'd2;
    localparam STOP  = 2'd3;

    reg [1:0] state;
    reg [12:0] clk_count;
    reg [2:0] bit_index;
    reg [7:0] shift_reg;

    always @(posedge clk) begin

        if (rst) begin

            state <= IDLE;
            tx <= 1;
            tx_busy <= 0;
            tx_done <= 0;
            clk_count <= 0;
            bit_index <= 0;
            shift_reg <= 0;

        end
        else begin

            tx_done <= 0;

            case (state)

                IDLE: begin

                    tx <= 1;
                    tx_busy <= 0;
                    clk_count <= 0;
                    bit_index <= 0;

                    if (tx_start) begin

                        shift_reg <= tx_data;
                        tx_busy <= 1;
                        tx <= 0;
                        state <= START;

                    end
                end

                START: begin

                    if (clk_count == CLKS_PER_BIT-1) begin

                        clk_count <= 0;
                        tx <= shift_reg[0];
                        state <= DATA;

                    end
                    else
                        clk_count <= clk_count + 1;

                end

                DATA: begin

                    if (clk_count == CLKS_PER_BIT-1) begin

                        clk_count <= 0;

                        if (bit_index == 7) begin

                            bit_index <= 0;
                            tx <= 1;
                            state <= STOP;

                        end
                        else begin

                            bit_index <= bit_index + 1;
                            shift_reg <= shift_reg >> 1;
                            tx <= shift_reg[1];

                        end

                    end
                    else
                        clk_count <= clk_count + 1;

                end

                STOP: begin

                    if (clk_count == CLKS_PER_BIT-1) begin

                        clk_count <= 0;
                        tx_done <= 1;
                        tx_busy <= 0;
                        state <= IDLE;

                    end
                    else
                        clk_count <= clk_count + 1;

                end

                default: state <= IDLE;

            endcase
        end
    end

endmodule


// ============================================
// MODULE 2: UART RECEIVER
// ============================================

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

    localparam IDLE  = 2'd0;
    localparam START = 2'd1;
    localparam DATA  = 2'd2;
    localparam STOP  = 2'd3;

    reg [1:0] state;
    reg [12:0] clk_count;
    reg [2:0] bit_index;
    reg [7:0] shift_reg;

    reg rx_sync1;
    reg rx_sync2;

    // Two-stage synchronizer
    always @(posedge clk) begin

        if (rst) begin

            rx_sync1 <= 1;
            rx_sync2 <= 1;

        end
        else begin

            rx_sync1 <= rx;
            rx_sync2 <= rx_sync1;

        end

    end

    // Receiver state machine
    always @(posedge clk) begin

        if (rst) begin

            state <= IDLE;
            clk_count <= 0;
            bit_index <= 0;
            shift_reg <= 0;
            rx_data <= 0;
            rx_valid <= 0;
            rx_busy <= 0;
            framing_error <= 0;

        end
        else begin

            rx_valid <= 0;
            framing_error <= 0;

            case (state)

                IDLE: begin

                    clk_count <= 0;
                    bit_index <= 0;
                    rx_busy <= 0;

                    if (!rx_sync2) begin

                        rx_busy <= 1;
                        state <= START;

                    end

                end

                START: begin

                    if (clk_count == (CLKS_PER_BIT/2)-1) begin

                        clk_count <= 0;

                        if (!rx_sync2)
                            state <= DATA;

                        else begin

                            state <= IDLE;
                            rx_busy <= 0;

                        end

                    end
                    else
                        clk_count <= clk_count + 1;

                end

                DATA: begin

                    if (clk_count == CLKS_PER_BIT-1) begin

                        clk_count <= 0;
                        shift_reg[bit_index] <= rx_sync2;

                        if (bit_index == 7) begin

                            bit_index <= 0;
                            state <= STOP;

                        end
                        else
                            bit_index <= bit_index + 1;

                    end
                    else
                        clk_count <= clk_count + 1;

                end

                STOP: begin

                    if (clk_count == CLKS_PER_BIT-1) begin

                        clk_count <= 0;
                        rx_busy <= 0;

                        if (rx_sync2) begin

                            rx_data <= shift_reg;
                            rx_valid <= 1;

                        end
                        else
                            framing_error <= 1;

                        state <= IDLE;

                    end
                    else
                        clk_count <= clk_count + 1;

                end

                default: state <= IDLE;

            endcase
        end
    end

endmodule


// ============================================
// MODULE 3: SYNCHRONOUS FIFO
// ============================================

module sync_fifo #(
    parameter DATA_WIDTH = 8,
    parameter DEPTH = 16,
    parameter ADDR_WIDTH = $clog2(DEPTH)
)(
    input wire clk,
    input wire rst,

    input wire wr_en,
    input wire rd_en,

    input wire [DATA_WIDTH-1:0] data_in,
    output reg [DATA_WIDTH-1:0] data_out,

    output wire full,
    output wire empty,

    output reg overflow,
    output reg underflow,

    output reg [ADDR_WIDTH:0] count
);

    reg [DATA_WIDTH-1:0] mem [0:DEPTH-1];

    reg [ADDR_WIDTH-1:0] wr_ptr;
    reg [ADDR_WIDTH-1:0] rd_ptr;

    wire write_valid;
    wire read_valid;

    assign full = (count == DEPTH);
    assign empty = (count == 0);

    assign read_valid = rd_en && !empty;

    assign write_valid =
        wr_en && (!full || read_valid);

    always @(posedge clk) begin

        if (rst) begin

            wr_ptr <= 0;
            rd_ptr <= 0;
            count <= 0;
            data_out <= 0;
            overflow <= 0;
            underflow <= 0;

        end
        else begin

            overflow <= wr_en && !write_valid;
            underflow <= rd_en && !read_valid;

            // FIFO write operation
            if (write_valid) begin

                mem[wr_ptr] <= data_in;

                if (wr_ptr == DEPTH-1)
                    wr_ptr <= 0;
                else
                    wr_ptr <= wr_ptr + 1;

            end

            // FIFO read operation
            if (read_valid) begin

                data_out <= mem[rd_ptr];

                if (rd_ptr == DEPTH-1)
                    rd_ptr <= 0;
                else
                    rd_ptr <= rd_ptr + 1;

            end

            // FIFO occupancy counter
            case ({write_valid, read_valid})

                2'b10: count <= count + 1;

                2'b01: count <= count - 1;

                default: count <= count;

            endcase

        end
    end

endmodule


// ============================================
// MODULE 4: APB UART INTERFACE
// ============================================

module apb_uart (

    input wire PCLK,
    input wire PRESETn,

    input wire PSEL,
    input wire PENABLE,
    input wire PWRITE,

    input wire [7:0] PADDR,
    input wire [31:0] PWDATA,

    output reg [31:0] PRDATA,
    output reg PREADY,
    output reg PSLVERR,

    output wire tx_wr_en,
    output wire [7:0] tx_data,

    input wire tx_full,
    input wire tx_empty,

    output wire rx_rd_en,
    input wire [7:0] rx_data,

    input wire rx_full,
    input wire rx_empty,

    input wire tx_busy,
    input wire rx_busy,

    output wire tx_enable,
    output wire rx_enable
);

    // APB register addresses
    localparam TXDATA  = 8'h00;
    localparam RXDATA  = 8'h04;
    localparam STATUS  = 8'h08;
    localparam CONTROL = 8'h0C;

    reg [1:0] control_reg;
    reg rx_pending;

    wire access_phase;

    assign access_phase = PSEL && PENABLE;

    assign tx_enable = control_reg[0];
    assign rx_enable = control_reg[1];

    assign tx_data = PWDATA[7:0];

    assign tx_wr_en =
        PRESETn &&
        access_phase &&
        PWRITE &&
        (PADDR == TXDATA) &&
        PREADY &&
        !PSLVERR;

    assign rx_rd_en =
        PRESETn &&
        access_phase &&
        !PWRITE &&
        (PADDR == RXDATA) &&
        !rx_empty &&
        !rx_pending;

    // Sequential control logic
    always @(posedge PCLK) begin

        if (!PRESETn) begin

            control_reg <= 0;
            rx_pending <= 0;

        end
        else begin

            if (rx_rd_en)
                rx_pending <= 1;

            else if (!access_phase || PREADY)
                rx_pending <= 0;

            if (access_phase &&
                PREADY &&
                !PSLVERR &&
                PWRITE &&
                PADDR == CONTROL)

                control_reg <= PWDATA[1:0];

        end

    end

    // Combinational address decoding
    always @(*) begin

        PRDATA = 0;
        PREADY = 1;
        PSLVERR = 0;

        if (access_phase) begin

            case (PADDR)

                TXDATA: begin

                    if (!PWRITE || tx_full)
                        PSLVERR = 1;

                end

                RXDATA: begin

                    if (PWRITE)
                        PSLVERR = 1;

                    else if (rx_pending)
                        PRDATA = {24'b0, rx_data};

                    else if (rx_empty)
                        PSLVERR = 1;

                    else
                        PREADY = 0;

                end

                STATUS: begin

                    if (PWRITE)
                        PSLVERR = 1;

                    else
                        PRDATA = {
                            26'b0,
                            rx_busy,
                            tx_busy,
                            rx_empty,
                            rx_full,
                            tx_empty,
                            tx_full
                        };

                end

                CONTROL: begin

                    if (!PWRITE)
                        PRDATA = {30'b0, control_reg};

                end

                default: PSLVERR = 1;

            endcase
        end
    end

endmodule


// ============================================
// MODULE 5: COMPLETE UART IP CORE
// TOP-LEVEL MODULE
// ============================================

module uart_ip_core #(
    parameter CLKS_PER_BIT = 5208
)(
    input wire PCLK,
    input wire PRESETn,

    input wire PSEL,
    input wire PENABLE,
    input wire PWRITE,

    input wire [7:0] PADDR,
    input wire [31:0] PWDATA,

    output wire [31:0] PRDATA,
    output wire PREADY,
    output wire PSLVERR,

    input wire uart_rxd,
    output wire uart_txd,

    output wire framing_error,
    output wire rx_overflow
);

    wire rst;

    assign rst = !PRESETn;

    // TX and RX FIFO control signals
    wire tx_wr_en;
    wire tx_rd_en;

    wire rx_wr_en;
    wire rx_rd_en;

    // Data signals
    wire [7:0] tx_fifo_in;
    wire [7:0] tx_fifo_out;
    wire [7:0] rx_fifo_out;
    wire [7:0] received_data;

    // FIFO status signals
    wire tx_full;
    wire tx_empty;

    wire rx_full;
    wire rx_empty;

    wire tx_overflow;
    wire tx_underflow;
    wire rx_underflow;

    wire [4:0] tx_count;
    wire [4:0] rx_count;

    // UART control signals
    wire tx_enable;
    wire rx_enable;

    wire tx_busy;
    wire tx_done;

    wire rx_busy;
    wire rx_valid;

    reg tx_start;

    // TX controller state definitions
    localparam TX_IDLE  = 2'd0;
    localparam TX_FETCH = 2'd1;
    localparam TX_WAIT  = 2'd2;

    reg [1:0] tx_state;

    assign tx_rd_en =
        PRESETn &&
        tx_enable &&
        !tx_empty &&
        !tx_busy &&
        (tx_state == TX_IDLE);

    assign rx_wr_en =
        PRESETn &&
        rx_enable &&
        rx_valid;


    // ========================================
    // APB INTERFACE INSTANCE
    // ========================================

    apb_uart apb_interface (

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
        .tx_data(tx_fifo_in),

        .tx_full(tx_full),
        .tx_empty(tx_empty),

        .rx_rd_en(rx_rd_en),
        .rx_data(rx_fifo_out),

        .rx_full(rx_full),
        .rx_empty(rx_empty),

        .tx_busy(tx_busy),
        .rx_busy(rx_busy),

        .tx_enable(tx_enable),
        .rx_enable(rx_enable)

    );


    // ========================================
    // TRANSMIT FIFO INSTANCE
    // ========================================

    sync_fifo #(
        .DATA_WIDTH(8),
        .DEPTH(16)
    ) tx_fifo (

        .clk(PCLK),
        .rst(rst),

        .wr_en(tx_wr_en),
        .rd_en(tx_rd_en),

        .data_in(tx_fifo_in),
        .data_out(tx_fifo_out),

        .full(tx_full),
        .empty(tx_empty),

        .overflow(tx_overflow),
        .underflow(tx_underflow),

        .count(tx_count)

    );


    // ========================================
    // RECEIVE FIFO INSTANCE
    // ========================================

    sync_fifo #(
        .DATA_WIDTH(8),
        .DEPTH(16)
    ) rx_fifo (

        .clk(PCLK),
        .rst(rst),

        .wr_en(rx_wr_en),
        .rd_en(rx_rd_en),

        .data_in(received_data),
        .data_out(rx_fifo_out),

        .full(rx_full),
        .empty(rx_empty),

        .overflow(rx_overflow),
        .underflow(rx_underflow),

        .count(rx_count)

    );


    // ========================================
    // UART TRANSMITTER INSTANCE
    // ========================================

    uart_tx #(
        .CLKS_PER_BIT(CLKS_PER_BIT)
    ) transmitter (

        .clk(PCLK),
        .rst(rst),

        .tx_start(tx_start),
        .tx_data(tx_fifo_out),

        .tx(uart_txd),
        .tx_busy(tx_busy),
        .tx_done(tx_done)

    );


    // ========================================
    // UART RECEIVER INSTANCE
    // ========================================

    uart_rx #(
        .CLKS_PER_BIT(CLKS_PER_BIT)
    ) receiver (

        .clk(PCLK),
        .rst(rst),

        .rx(uart_rxd),

        .rx_data(received_data),
        .rx_valid(rx_valid),
        .rx_busy(rx_busy),

        .framing_error(framing_error)

    );


    // ========================================
    // TX FIFO TO UART CONTROLLER
    // ========================================

    always @(posedge PCLK) begin

        if (rst) begin

            tx_state <= TX_IDLE;
            tx_start <= 0;

        end
        else begin

            tx_start <= 0;

            case (tx_state)

                TX_IDLE: begin

                    if (tx_rd_en)
                        tx_state <= TX_FETCH;

                end

                TX_FETCH: begin

                    tx_start <= 1;
                    tx_state <= TX_WAIT;

                end

                TX_WAIT: begin

                    if (tx_done)
                        tx_state <= TX_IDLE;

                end

                default: tx_state <= TX_IDLE;

            endcase

        end

    end

endmodule
