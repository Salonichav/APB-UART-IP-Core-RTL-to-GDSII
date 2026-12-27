
`timescale 1ns/1ps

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

    // FIFO memory
    reg [DATA_WIDTH-1:0] mem [0:DEPTH-1];

    // Read and write pointers
    reg [ADDR_WIDTH-1:0] wr_ptr;
    reg [ADDR_WIDTH-1:0] rd_ptr;

    wire write_valid;
    wire read_valid;

    // FIFO status flags
    assign full  = (count == DEPTH);
    assign empty = (count == 0);

    // Valid operations
    assign read_valid  = rd_en && !empty;
    assign write_valid = wr_en &&
                         (!full || read_valid);

    always @(posedge clk) begin

        if (rst) begin
            wr_ptr    <= 0;
            rd_ptr    <= 0;
            count     <= 0;
            data_out  <= 0;
            overflow  <= 0;
            underflow <= 0;
        end

        else begin

            // Error detection
            overflow  <= wr_en && !write_valid;
            underflow <= rd_en && !read_valid;

            // Write operation
            if (write_valid) begin

                mem[wr_ptr] <= data_in;

                if (wr_ptr == DEPTH-1)
                    wr_ptr <= 0;
                else
                    wr_ptr <= wr_ptr + 1;

            end

            // Read operation
            if (read_valid) begin

                data_out <= mem[rd_ptr];

                if (rd_ptr == DEPTH-1)
                    rd_ptr <= 0;
                else
                    rd_ptr <= rd_ptr + 1;

            end

            // Update FIFO occupancy
            case ({write_valid, read_valid})

                2'b10: count <= count + 1;

                2'b01: count <= count - 1;

                2'b11: count <= count;

                2'b00: count <= count;

            endcase

        end

    end

endmodule

