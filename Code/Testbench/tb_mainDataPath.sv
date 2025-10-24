`timescale 10ns / 1ps
module tb_mainDataPath;
    // Parameters
    parameter ADDR_WIDTH = 5;
    parameter DATA_WIDTH = 32;

    // Signals
    logic clk;
    logic [DATA_WIDTH-1:0] instruction;

    // Control signals
    logic view;
    logic MemRead;
    logic MemWrite;
    logic RegWrite;
    logic [3:0] AluCtrl;
    logic AluSrc;
    logic MemtoReg;
    logic ZeroFlag;

    mainDataPath #(
        .ADDR_WIDTH(ADDR_WIDTH),
        .DATA_WIDTH(DATA_WIDTH)
    ) uut (
        .instruction(instruction),
        .clk(clk),
        .view(view),
        .MemRead(MemRead),
        .MemWrite(MemWrite),
        .RegWrite(RegWrite),
        .AluCtrl(AluCtrl),
        .AluSrc(AluSrc),
        .MemtoReg(MemtoReg),
        .zeroFlag(ZeroFlag)
    );

    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk; // 10ns clock period
    end

    // Test sequence
    initial begin
        $monitor("Time: %0t | Instruction: %h | MemRead: %b | MemWrite: %b | RegWrite: %b | AluCtrl: %b | AluSrc: %b | MemtoReg: %b | ZeroFlag: %b",
                 $time, instruction, MemRead, MemWrite, RegWrite, AluCtrl, AluSrc, MemtoReg, ZeroFlag);
        // Initialize inputs
        $display("Starting Main Data Path Testbench...");
        MemRead = 0;
        MemWrite = 0;
        RegWrite = 0;
        AluCtrl = 4'b0000;
        AluSrc = 0;
        MemtoReg = 0;
        instruction = 32'b0;
        @(posedge clk); #1;

        // Test case 1: ADDI instruction
        instruction = 32'b00000001010_00010_000_00001_0010011; // ADDI x1, x2, 10
        view = 1;
        MemRead = 0;
        MemWrite = 0;
        RegWrite = 1;
        AluCtrl = 4'b0000;
        AluSrc = 1;
        MemtoReg = 1;
        @(posedge clk); #1;
        $display("ADDI x1, x2, 10: %h", uut.result);

        // Test case 2: SW instruction
        instruction = 32'b0000000_00001_00010_010_01000_0100011; // SW x1, 8(x2)
        view = 0;
        MemRead = 0;
        MemWrite = 1;
        RegWrite = 0;
        AluCtrl = 4'b0000;
        AluSrc = 1;
        MemtoReg = 0;
        @(posedge clk); #1;
        $display("SW x1, 8(x2): x2 = %h\t address = %h\t value stored = %h", uut.read_data1, uut.result, uut.read_data2);

        // Test case 3: LW instruction
        instruction = 32'b000000001000_00010_010_00010_0000011; // LW x2, 8(x2)
        view = 1;
        MemRead = 1;
        MemWrite = 0;
        RegWrite = 1;
        AluCtrl = 4'b0000;
        AluSrc = 1;
        MemtoReg = 1;
        @(posedge clk); #1;
        $display("LW x2, 8(x2): immediate = %h\t address = %h\t value read = %h", uut.immediate, uut.result, uut.write_data);
        view = 0;
        #10;
        $finish;
    end



endmodule