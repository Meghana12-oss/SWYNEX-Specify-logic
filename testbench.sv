
module traffic_light_controller_tb;

    reg clk;
    reg reset;

    wire red;
    wire yellow;
    wire green;

    // Instantiate the controller
    traffic_light_controller uut (
        .clk(clk),
        .reset(reset),
        .red(red),
        .yellow(yellow),
        .green(green)
    );

    // Generate clock
    always #5 clk = ~clk;

    initial
    begin
        // Generate waveform file
        $dumpfile("dump.vcd");
        $dumpvars(0, traffic_light_controller_tb);

        clk = 0;
        reset = 1;

        #10;
        reset = 0;

        // Check RED state
        #1;
        if (red == 1 && yellow == 0 && green == 0)
            $display("PASS: RED state");
        else
            $display("FAIL: RED state");

        // Check GREEN state
        #9;
        if (red == 0 && yellow == 0 && green == 1)
            $display("PASS: GREEN state");
        else
            $display("FAIL: GREEN state");

        // Check YELLOW state
        #10;
        if (red == 0 && yellow == 1 && green == 0)
            $display("PASS: YELLOW state");
        else
            $display("FAIL: YELLOW state");

        // Check RED state again
        #10;
        if (red == 1 && yellow == 0 && green == 0)
            $display("PASS: RED state again");
        else
            $display("FAIL: RED state again");

        // Check GREEN state again
        #10;
        if (red == 0 && yellow == 0 && green == 1)
            $display("PASS: GREEN state again");
        else
            $display("FAIL: GREEN state again");

        #10;
        $display("Simulation completed");
        $finish;
    end

endmodule
