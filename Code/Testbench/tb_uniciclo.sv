`timescale 10ns/1ps

module tb_uniciclo;

    // Parameters
    parameter ADDR_WIDTH = 5;
    parameter DATA_WIDTH = 32;

    // Signals
    logic clk;
    logic reset;
    logic view;

    // Instantiate DUT
    uniciclo #(
        .ADDR_WIDTH(ADDR_WIDTH),
        .DATA_WIDTH(DATA_WIDTH)
    ) dut (
        .clk(clk),
        .reset(reset),
        .view(view)
    );


    task print_registers;
        integer i;
        begin
            $display("Register File Contents:");
            for (i = 0; i < 32; i = i + 1) begin
                $write("R[%2d] = %08x\t", i, dut.reg_uut.registers[i]);
                if ((i + 1) % 4 == 0) $write("\n");
            end
            $display("");
        end
    endtask

    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk; // Clock period = 10ns
    end

    // Test program
    integer j;
    initial begin
        // Initialize control signals
        reset = 1;
        view = 1;

        // Optional: assert reset at start
        @(posedge clk);
        reset = 0;
        
        
        $display("Starting Uniciclo Processor Testbench...");
        $monitor("Time: %0t | PC: %h | Instr: %h | Zero: %b | RegWrite: %b | MemRead: %b | MemWrite: %b | ALUctrl: %b | AluSrc: %b | MemtoReg: %b | Result: %h",
                 $time, 
                 dut.pc, 
                 dut.instruction, 
                 dut.zeroFlag, 
                 dut.RegWrite, 
                 dut.MemRead, 
                 dut.MemWrite, 
                 dut.AluCtrl, 
                 dut.AluSrc, 
                 dut.MemtoReg,
                 dut.result
        );
        
        for (j = 0; j < 11; j = j + 1) begin
            @(posedge clk);
            print_registers(); // Call this after each instruction cycle
        end
        $display("Finished simulation.");
        $finish;
    end

endmodule
