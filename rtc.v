module tb_pipeline_reg();

    parameter int DW = 32;
    logic clk;
    logic rst_n;

    logic [DW-1:0] in_data, out_data;
    logic          in_valid, out_valid;
    logic          in_ready, out_ready;

    // Instantiate Unit Under Test (UUT)
    pipeline_reg #(DW) uut (.*);

    // Clock generation
    initial clk = 0;
    always #5 clk = ~clk;

    // Stimulus
    initial begin
        // Reset sequence
        rst_n = 0;
        in_data = 0;
        in_valid = 0;
        out_ready = 1;
        repeat(2) @(posedge clk);
        rst_n = 1;
        @(posedge clk);

        // Scenario 1: Simple Flow
        $display("Starting Scenario 1: Simple Flow");
        send_packet(32'hAAAA_BBBB);
        send_packet(32'h1111_2222);
        @(posedge clk);
        in_valid = 0;

        // Scenario 2: Backpressure
        $display("Starting Scenario 2: Backpressure");
        out_ready = 0; // Downstream stalls
        send_packet(32'hDEAD_BEEF);
        
        repeat(3) @(posedge clk);
        $display("Releasing backpressure...");
        out_ready = 1; // Downstream resumes
        
        repeat(5) @(posedge clk);
        $finish;
    end

    // Helper task to handle handshake
    task send_packet(input [DW-1:0] data);
        in_data  = data;
        in_valid = 1;
        do begin
            @(posedge clk);
        end while (!in_ready);
        in_valid = 0;
    endtask

    initial begin
        $monitor("Time: %0t | In: %h (V:%b R:%b) | Out: %h (V:%b R:%b)", 
                 $time, in_data, in_valid, in_ready, out_data, out_valid, out_ready);
    end

endmodule
