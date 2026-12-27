
module baud_generator (
    input wire clk,
    input wire rst,
    output reg baud_tick
);

    reg [12:0] counter;

    always @(posedge clk) begin
        if (rst) begin
            counter <= 0;
            baud_tick <= 0;
        end
        else if (counter == 5207) begin
            counter <= 0;
            baud_tick <= 1;
        end
        else begin
            counter <= counter + 1;
            baud_tick <= 0;
        end
    end

endmodule
