module immGen (
    input  logic [31:0] instruction,
    output logic [31:0] imm
);
    logic [6:0] opcode;
    logic [2:0] funct3;

    always @(instruction) begin
        // Extract opcode and funct3 from the instruction
        opcode = instruction[6:0];
        funct3 = instruction[14:12];

        // Generate immediate value based on opcode
        case(opcode)
            7'b0010011: begin //I-type: [31:20]
                if (funct3 == 3'b011) begin //sltiu
                    imm = {{20{1'b0}}, instruction[31:20]}; //unsigned
                end else begin //otros tipo I
                    imm = {{20{instruction[31]}}, instruction[31:20]};
                end
            end

            7'b0000011: begin //I-type: [31:20]
                if (funct3 == 3'b100 || funct3 == 3'b101) begin //lbu y lhu
                    imm = {{20{1'b0}}, instruction[31:20]}; //unsigned
                end else begin //otros tipo I
                    imm = {{20{instruction[31]}}, instruction[31:20]};
                end
            end

            7'b0100011: begin // S-type: [31:25, 11:7]
                imm = {{20{instruction[31]}}, instruction[31:25], instruction[11:7]};
            end

            7'b1100011: begin //B-type: [31, 7, 30:25, 11:8, 0]
                if (funct3 == 3'b110 || funct3 == 3'b111) begin //bltu y bgeu
                    imm = {{19{1'b0}}, instruction[31], instruction[7], instruction[30:25], instruction[11:8], 1'b0}; //unsigned
                end else begin //otros tipo B
                    imm = {{19{instruction[31]}}, instruction[31], instruction[7], instruction[30:25], instruction[11:8], 1'b0};
                end
            end

            7'b1101111: begin // J-type: [31, 19:12, 20, 30:21]
                imm = {{12{instruction[31]}}, instruction[31], instruction[19:12], instruction[20], instruction[30:21], 1'b0};
            end

            7'b1100111: begin // I-type: [31:20]
                imm = {{20{instruction[31]}}, instruction[31:20]};
            end

            7'b0110111: begin // U-type: [31:12]
                imm = {{12{instruction[31]}}, instruction[31:12]};
            end

            7'b0010111: begin // U-type: [31:12]
                imm = {{12{instruction[31]}}, instruction[31:12]};
            end

            default: begin
                imm = 32'b0;
            end
        endcase
    end

endmodule