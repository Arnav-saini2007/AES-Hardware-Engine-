`timescale 1ns/1ps

module aes_tb;
    reg clk;
    reg rst_n;
    reg start;
    reg [127:0] plaintext;
    reg [127:0] key;
    wire [127:0] ciphertext;
    wire done;

    aes_128_engine uut (
        .clk(clk),
        .rst_n(rst_n),
        .start(start),
        .plaintext(plaintext),
        .key(key),
        .ciphertext(ciphertext),
        .done(done)
    );

    // Clock Generation
    initial clk = 0;
    always #5 clk = ~clk;

    // --- WAVEFORM DUMPING SECTION ---
    initial begin
        $dumpfile("aes_test.vcd"); // Creates the waveform file
        $dumpvars(0, aes_tb);      // Dumps all variables in the testbench and sub-modules
    end
    // --------------------------------

    initial begin
        // Initialize Inputs
        rst_n = 0;
        start = 0;
        plaintext = 128'h48656c6c6f20576f726c642121212121;
        key       = 128'h000102030405060708090a0b0c0d0e0f;

        // Reset and Start
        #20 rst_n = 1;
        #10 start = 1;
        #10 start = 0;
        
        // Wait for result
        wait(done);
        
        $display("Time: %t | Ciphertext: %h", $time, ciphertext);
        
        #50 $finish; // Use $finish to close the simulation and save the dump file
    end
endmodule