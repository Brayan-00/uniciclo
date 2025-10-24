`timescale 10ns/1ps

module tb_instructionMem;

    // Parameters (adjust as per your instructionMem.sv)
    parameter ADDR_WIDTH = 8;
    parameter DATA_WIDTH = 32;

    // Testbench signals
    reg clk;
    reg [ADDR_WIDTH-1:0] addr;
    wire [DATA_WIDTH-1:0] instr;

    // Instantiate the instructionMem module
    instructionMem #(
        .ADDRESS_WIDTH(ADDR_WIDTH),
        .DATA_WIDTH(DATA_WIDTH)
    ) uut (
        .clk(clk),
        .address(addr),
        .instruction(instr)
    );

    // Clock generation
    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        // Test sequence
        $display("Starting instructionMem testbench...");

        addr = 0;
        #10;
        $display("addr=%0d, instr=0x%08x", addr, instr);

        addr = 1;
        #10;
        $display("addr=%0d, instr=0x%08x", addr, instr);

        addr = 2;
        #10;
        $display("addr=%0d, instr=0x%08x", addr, instr);

        addr = 3;
        #10;
        $display("addr=%0d, instr=0x%08x", addr, instr);

        // Add more test cases as needed

        $display("Testbench finished.");
        $finish;
    end

endmodule