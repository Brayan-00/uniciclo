`timescale 10ns / 1ps
module tb_ALUctrl;

    // Inputs
    logic [1:0] ALUOp;
    logic [2:0] funct3;
    logic [6:0] funct7;

    // Output
    logic [3:0] ALUctrl_out;

    // Instantiate the Unit Under Test (UUT)
    ALUctrl uut (
        .ALUOp(ALUOp),
        .funct3(funct3),
        .funct7(funct7),
        .ALUctrl(ALUctrl_out)
    );

    task check(input [1:0] op, input [2:0] f3, input [6:0] f7, input [3:0] expected);
        begin
            ALUOp = op;
            funct3 = f3;
            funct7 = f7;
            #10; // Wait for combinational logic to settle
            $display("ALUOp=%b funct3=%b funct7=%b -> ALUctrl=%b (expected=%b)",
                      op, f3, f7, ALUctrl_out, expected);
            assert(ALUctrl_out === expected)
                else $fatal(1, "Test failed: expected %b, got %b", expected, ALUctrl_out);
        end
    endtask

    initial begin
        $display("Starting ALUctrl testbench...");

        // ALUOp = 00 (Load/store): always ADD
        check(2'b00, 3'b000, 7'b0000000, 4'b0010);

        // ALUOp = 01 (Branch): always SUB
        check(2'b01, 3'b000, 7'b0000000, 4'b0110);

        // ALUOp = 10 (R-type instructions)
        check(2'b10, 3'b000, 7'b0000000, 4'b0000); // ADD
        check(2'b10, 3'b000, 7'b0100000, 4'b0001); // SUB
        check(2'b10, 3'b001, 7'b0000000, 4'b0101); // SLL
        check(2'b10, 3'b010, 7'b0000000, 4'b1000); // SLT
        check(2'b10, 3'b011, 7'b0000000, 4'b1000); // SLTU
        check(2'b10, 3'b100, 7'b0000000, 4'b0100); // XOR
        check(2'b10, 3'b101, 7'b0000000, 4'b0110); // SRL
        check(2'b10, 3'b101, 7'b0100000, 4'b0111); // SRA
        check(2'b10, 3'b110, 7'b0000000, 4'b0011); // OR
        check(2'b10, 3'b111, 7'b0000000, 4'b0010); // AND

        // Invalid ALUOp
        check(2'b11, 3'b000, 7'b0000000, 4'b1111);

        $display("All tests passed.");
        $finish;
    end

endmodule
