 
module pulse_generator_tb;

    reg clk;
    reg rst_n;

    wire pulse1;
    wire pulse2;
    wire pulse3;

    // Test 1: HIGH = 2, PERIOD = 5
    pulse_generator #(
        .PULSE_DURATION(2),
        .PULSE_PERIOD(5)
    ) dut1 (
        .clk(clk),
        .rst_n(rst_n),
        .pulse_out(pulse1)
    );

    // Test 2: HIGH = 3, PERIOD = 8
    pulse_generator #(
        .PULSE_DURATION(3),
        .PULSE_PERIOD(8)
    ) dut2 (
        .clk(clk),
        .rst_n(rst_n),
        .pulse_out(pulse2)
    );

    // Test 3: HIGH = 5, PERIOD = 5
    pulse_generator #(
        .PULSE_DURATION(5),
        .PULSE_PERIOD(5)
    ) dut3 (
        .clk(clk),
        .rst_n(rst_n),
        .pulse_out(pulse3)
    );

    // Clock generation: 10 ns period
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // Reset generation
    initial begin
        rst_n = 0;
        repeat(3) @(negedge clk);
        rst_n = 1;
    end

    // Display outputs
    initial begin
        $monitor("Time=%0t | pulse1=%b | pulse2=%b | pulse3=%b",
                 $time, pulse1, pulse2, pulse3);
    end

    // End simulation
    initial begin
        #300;
        $display("Simulation completed.");
        $finish;
    end
    initial begin
    $dumpfile("pulse.vcd");
    $dumpvars(0, pulse_generator_tb);
    end
endmodule
