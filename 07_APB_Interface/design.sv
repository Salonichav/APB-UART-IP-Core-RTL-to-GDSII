
`timescale 1ns/1ps

module apb_uart (
    input wire PCLK,
    input wire PRESETn,

    // APB interface
    input wire PSEL,
    input wire PENABLE,
    input wire PWRITE,
    input wire [7:0] PADDR,
    input wire [31:0] PWDATA,

    output reg [31:0] PRDATA,
    output reg PREADY,
    output reg PSLVERR,

    // TX FIFO interface
    output wire tx_wr_en,
    output wire [7:0] tx_data,
    input wire tx_full,
    input wire tx_empty,

    // RX FIFO interface
    output wire rx_rd_en,
    input wire [7:0] rx_data,
    input wire rx_full,
    input wire rx_empty,

    // UART status
    input wire tx_busy,
    input wire rx_busy,

    // UART control
    output wire tx_enable,
    output wire rx_enable
);

    // Register addresses
    localparam TXDATA  = 8'h00;
    localparam RXDATA  = 8'h04;
    localparam STATUS  = 8'h08;
    localparam CONTROL = 8'h0C;

    reg [1:0] control_reg;

    // Registered FIFO read tracking
    reg rx_pending;

    wire access_phase;

    assign access_phase = PSEL && PENABLE;

    assign tx_enable = control_reg[0];
    assign rx_enable = control_reg[1];

    assign tx_data = PWDATA[7:0];

    // Write to TX FIFO on successful transfer
    assign tx_wr_en =
        PRESETn &&
        access_phase &&
        PWRITE &&
        (PADDR == TXDATA) &&
        PREADY &&
        !PSLVERR;

    // Start registered RX FIFO read
    assign rx_rd_en =
        PRESETn &&
        access_phase &&
        !PWRITE &&
        (PADDR == RXDATA) &&
        !rx_empty &&
        !rx_pending;

    // Sequential logic
    always @(posedge PCLK) begin

        if (!PRESETn) begin
            control_reg <= 2'b00;
            rx_pending  <= 1'b0;
        end

        else begin

            if (rx_rd_en)
                rx_pending <= 1'b1;

            else if (!access_phase || PREADY)
                rx_pending <= 1'b0;

            // Write control register
            if (access_phase &&
                PREADY &&
                !PSLVERR &&
                PWRITE &&
                PADDR == CONTROL)

                control_reg <= PWDATA[1:0];

        end

    end

    // APB response and address decoding
    always @(*) begin

        PRDATA  = 32'b0;
        PREADY  = 1'b1;
        PSLVERR = 1'b0;

        if (access_phase) begin

            case (PADDR)

                TXDATA: begin

                    if (!PWRITE || tx_full)
                        PSLVERR = 1'b1;

                end

                RXDATA: begin

                    if (PWRITE)
                        PSLVERR = 1'b1;

                    else if (rx_pending)
                        PRDATA = {24'b0, rx_data};

                    else if (rx_empty)
                        PSLVERR = 1'b1;

                    else
                        PREADY = 1'b0;

                end

                STATUS: begin

                    if (PWRITE)
                        PSLVERR = 1'b1;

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
                        PRDATA = {
                            30'b0,
                            control_reg
                        };

                end

                default: begin
                    PSLVERR = 1'b1;
                end

            endcase

        end

    end

endmodule

