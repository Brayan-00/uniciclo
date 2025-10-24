// 
module ALUctrl(
    input logic [1:0] ALUOp,
    input logic [2:0] funct3,
    input logic [6:0] funct7,
    output logic [3:0] ALUctrl
);


    always_comb begin
        case (ALUOp)
            2'b00: ALUctrl = 4'b0010; // ADD
            2'b01: ALUctrl = 4'b0110; // SUB
            2'b10: begin
                case (funct3)
                    3'b000: ALUctrl = (funct7 == 7'b0000000) ? 4'b0000 : 4'b0001; // ADD if funct7 == 0, SUB if funct7 == 1
                    3'b001: ALUctrl = 4'b0101; // sll
                    3'b010: ALUctrl = 4'b1000; //slt
                    3'b011: ALUctrl = 4'b1000; //sltu
                    3'b100: ALUctrl = 4'b0100; // XOR
                    3'b101: ALUctrl = (funct7 == 7'b0000000) ? 4'b0110 : 4'b0111; //srl sra
                    3'b110: ALUctrl = 4'b0011; // OR
                    3'b111: ALUctrl = 4'b0010; // AND
                    default: ALUctrl = 4'b1111; // Invalid funct3
                endcase
            end
            default: ALUctrl = 4'b1111; // Default case
        endcase
    end

endmodule