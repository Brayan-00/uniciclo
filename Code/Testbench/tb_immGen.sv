`timescale 10ns / 1ps
// Testbench for verification
module tb_immGen;
    logic [31:0] instruction;
    logic [31:0] imm;
    
    immGen dut (
        .instruction(instruction),
        .imm(imm)
    );
    
    initial begin
        // I-type ADDI x1, x2, 10
        // ADDI: opcode=0010011, rd=00001, funct3=000, rs1=00010, imm=00000001010
        instruction = 32'b00000001010_00010_000_00001_0010011;
        #10;
        $display("I-type instruction: %h", instruction);
        $display("imm: %h (esperado 0000000A)", imm);

        // I-type SLTI x1, x2, 10
        // SLTI: opcode=0010011, rd=00001, funct3=010, rs1=00010, imm=111111111111
        instruction = 32'b111111111111_00010_010_00001_0010011;
        #10;
        $display("slti instruction: %h", instruction);
        $display("imm: %h (esperado FFFFFFFF)", imm);

        // I-type STLIU x1, x2, 10
        // SLTIU: opcode=0010011, rd=00001, funct3=011, rs1=00010, imm=111111111111
        instruction = 32'b111111111111_00010_011_00001_0010011;
        #10;
        $display("stliu instruction: %h", instruction);
        $display("imm: %h (esperado 00000FFF)", imm);

        // S-type SW x1, 10(x2)
        // SW: opcode=0100011, funct3=010, rs1=00010, rs2=00001, imm=00000001010
        instruction = 32'b000000000000_00010_010_01010_0100011;
        #10;
        $display("S-type instruction: %h", instruction);
        $display("imm: %h (esperado 0000000A)", imm);

        // B-type BEQ x1, x2, 10
        // BEQ: opcode=1100011, funct3=000, rs1=00001, rs2=00010, imm=000000001010
        instruction = 32'b0000000_00010_00001_000_0101_0_1100011;
        #10;
        $display("B-type instruction: %h", instruction);
        $display("imm: %h (esperado 0000000A)", imm);

        // U-type LUI x1, 10
        // LUI: opcode=0110111, rd=00001, imm=00000000000000001010
        instruction = 32'b00000000000000001010_00001_0110111;
        #10;
        $display("U-type instruction: %h", instruction);
        $display("imm: %h (esperado 0000000A)", imm);

        // J-type JAL x1, 10
        // JAL: opcode=1101111, rd=00001, imm=00000000000000001010 + 0
        instruction = 32'b0_0000000101_0_00000000_00001_1101111;
        #10;
        $display("J-type instruction: %h", instruction);
        $display("imm: %h (esperado 0000000A)", imm);

        $finish;
    end
endmodule