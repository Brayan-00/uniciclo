// Testbench for pc.sv
`timescale 10ns/1ps

module pc_tb;

    localparam N = 32; // Number of bits for the PC

    // Inputs
    reg clk;
    reg reset;
    reg [N-1:0] pc_in;

    // Outputs
    wire [N-1:0] pc_out;

    // Instantiate the Unit Under Test (UUT)
    pc uut (
        .clk(clk),
        .reset(reset),
        .pc_in(pc_in),
        .pc_out(pc_out)
    );

    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk; // 10ns clock period
    end

    // VCD dump
    initial begin
        $dumpfile("tb_pc.vcd");
        $dumpvars(0, pc_tb);
    end

    // Test sequence
    initial begin
        $display("Starting PC Testbench...");
        // Initialize inputs
        reset = 1;
        pc_in = 0;

        // Wait for global reset
        #10;
        reset = 0;

        // Test case 1: Load a value into pc
        pc_in = 32'h00000560;
        #10;
        $display("PC loaded with value: %h", pc_out);

        // Test case 2: PC+4
        #10; pc_in = pc_out + 4;
        #10; // Wait for the next clock edge
        $display("PC updated to value: %h", pc_out);

        // Test case 3: Assert reset
        reset = 1;
        #10;
        reset = 0;
        $display("PC after reset: %h", pc_out);

        // Test case 4: Load a new value after reset
        pc_in = 32'h00000030;
        #10;
        $display("PC loaded with value after reset: %h", pc_out);

        // Finish simulation
        $display("All testcases completed.");
        $finish;
        $stop;
    end

endmodule