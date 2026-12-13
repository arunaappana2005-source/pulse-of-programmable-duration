
module pulse_generator #(
    parameter PULSE_DURATION = 3,
    parameter PULSE_PERIOD   = 8
)(
    input  wire clk,
    input  wire rst_n,
    output reg  pulse_out
);

    // Counter width calculation
    localparam COUNT_WIDTH =
        (PULSE_PERIOD <= 1) ? 1 : $clog2(PULSE_PERIOD);

    reg [COUNT_WIDTH-1:0] count;

    always @(posedge clk) begin

        if (!rst_n) begin
            count     <= 0;
            pulse_out <= 0;
        end

        else begin

            // Generate HIGH and LOW durations
            pulse_out <= (count < PULSE_DURATION);

            // Counter for pulse period
            if (count == PULSE_PERIOD - 1)
                count <= 0;
            else
                count <= count + 1'b1;

        end
    end

endmodule
