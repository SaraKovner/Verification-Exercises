module testbench_corrected;
    
    reg clk;
    reg rst;
    reg signal;
    wire pulse_pos;
    wire pulse_neg;
    
    // Clock generation
    initial clk = 0;
    always #3 clk = ~clk; // מחזור 6ns

    // Edge detectors
    edge_detector #(.EDGE_TYPE(1)) my_dut_pos (
        .clk(clk),
        .rst(rst),
        .signal(signal),
        .pulse(pulse_pos)
    );

    edge_detector #(.EDGE_TYPE(0)) my_dut_neg (
        .clk(clk),
        .rst(rst),
        .signal(signal),
        .pulse(pulse_neg)
    );

    // Task לבדיקה של הפולס
    task check_pulse;
        input expected_pos;
        input expected_neg;
        begin
            // Waiting for the posedge clk where the pulse should appear
            @(posedge clk);
            #1; // Wait for the signal to settle
            if (pulse_pos !== expected_pos || pulse_neg !== expected_neg) begin
                $display("Test Failed at time %0t: Expected pos=%b, neg=%b. Got pos=%b, neg=%b",
                         $time, expected_pos, expected_neg, pulse_pos, pulse_neg);
                $finish;
            end else begin
                $display("Test Passed: Edge Detected at time %0t", $time);
            end
            
            // Waiting for the next posedge clk to verify the pulse has cleared
            @(posedge clk);
            #1;
            if (pulse_pos !== 0 || pulse_neg !== 0) begin
                $display("Test Failed: Pulse did not clear at time %0t", $time);
                $finish;
            end else begin
                $display("Test Passed: Pulse cleared correctly at time %0t", $time);
            end
        end
    endtask

    initial begin
        // Monitor signals
        $monitor("Time=%0t, clk=%b, signal=%b, pos_pulse=%b, neg_pulse=%b",
                 $time, clk, signal, pulse_pos, pulse_neg);
        
        // Initial reset
        rst = 1;
        signal = 0;
        #5 rst = 0;

        // Test Cases
        
        // Positive edge test
        @(negedge clk) #1 signal = 1;
        check_pulse(1,0);

        // Negative edge test
        @(negedge clk) signal = 0;
        check_pulse(0,1);

        // Repeat for more confidence
        @(negedge clk) signal = 1;
        check_pulse(1,0);
	#7
        @(negedge clk) signal = 0;
        check_pulse(0,1);
	 
	@(negedge clk) #2 signal = 1;
        check_pulse(1,0);


        #10;
        $display("All tests complete.");
        $finish;
    end
endmodule
