`timescale 10ns / 1ps
module tb_control;

    // DUT inputs and outputs
    logic [31:0] instruction;
    logic Branch, MemRead, MemtoReg, MemWrite, ALUSrc, RegWrite;
    logic [1:0] ALUOp;

    // Instantiate the control module
    control dut (
        .instruction(instruction),
        .Branch(Branch),
        .MemRead(MemRead),
        .MemtoReg(MemtoReg),
        .ALUOp(ALUOp),
        .MemWrite(MemWrite),
        .ALUSrc(ALUSrc),
        .RegWrite(RegWrite)
    );

    // Task to check expected outputs
    task check(
        input [31:0] instr,
        input logic expected_Branch,
        input logic expected_MemRead,
        input logic expected_MemtoReg,
        input [1:0] expected_ALUOp,
        input logic expected_MemWrite,
        input logic expected_ALUSrc,
        input logic expected_RegWrite
    );
        begin
            instruction = instr;
            #10; // Allow time for outputs to settle
            $display("Testing opcode %b", instr[6:0]);
            assert(Branch === expected_Branch &&
                   MemRead === expected_MemRead &&
                   MemtoReg === expected_MemtoReg &&
                   ALUOp === expected_ALUOp &&
                   MemWrite === expected_MemWrite &&
                   ALUSrc === expected_ALUSrc &&
                   RegWrite === expected_RegWrite)
            else $fatal(1,
                "FAILED for opcode=%b: Got Branch=%b, MemRead=%b, MemtoReg=%b, ALUOp=%b, MemWrite=%b, ALUSrc=%b, RegWrite=%b",
                instr[6:0], Branch, MemRead, MemtoReg, ALUOp, MemWrite, ALUSrc, RegWrite);
        end
    endtask

    initial begin
        // R-type: opcode = 0110011
        check(32'b0000000_00000_00000_000_00000_0110011,
              0, 0, 0, 2'b10, 0, 0, 1);

        // I-type (e.g., addi): opcode = 0010011
        check(32'b000000000000_00000_000_00000_0010011,
              0, 0, 0, 2'b10, 0, 1, 1);

        // Load (e.g., lw): opcode = 0000011
        check(32'b000000000000_00000_000_00000_0000011,
              0, 1, 1, 2'b00, 0, 1, 1);

        // Store (e.g., sw): opcode = 0100011
        check(32'b0000000_00000_00000_000_00000_0100011,
              0, 0, 0, 2'b00, 1, 1, 0);

        // Branch (e.g., beq): opcode = 1100011
        check(32'b0000000_00000_00000_000_00000_1100011,
              1, 0, 0, 2'b01, 0, 0, 0);

        // J-type (e.g., jal): opcode = 1101111
        check(32'b00000000000000000000000000000000 | 7'b1101111,
              0, 0, 0, 2'b11, 0, 1, 1);

        // I-type (e.g., jalr): opcode = 1100111
        check(32'b00000000000000000000000000000000 | 7'b1100111,
              0, 0, 0, 2'b11, 0, 1, 1);

        // Unknown opcode
        check(32'b0000000_00000_00000_000_00000_1111111,
              0, 0, 0, 2'b00, 0, 0, 0);

        $display("All control tests passed.");
        $finish;
    end

endmodule
