module alu #(
    parameter N = 32 // Default size is 32 bits
) (
    input  logic clk,
    input  logic [3:0] ALUctrl,
    input  logic [N-1:0] A,
    input  logic [N-1:0] B,
    output logic [N-1:0] f,
    output logic Zero
);

    always_comb begin
        case (ALUctrl)
            // Corregir valores de ALUctrl 
            4'b0000: f = A + B;          // Suma
            4'b0001: f = A - B;          // Resta
            4'b0010: f = A & B;          // Bitwise AND
            4'b0011: f = A | B;          // Bitwise OR
            4'b0100: f = A ^ B;          // Bitwise XOR
            4'b0101: f = A << B;         // Logical shift left
            4'b0110: f = A >> B;         // Logical shift right
            4'b0111: f = $signed(A) >>> B; // Arithmetic shift right
            4'b1000: f = (A < B) ? {N{1'b0}} | 1'b1 : {N{1'b0}}; // Set less than
            default: f = {N{1'b0}};
        endcase

        Zero = (f == {N{1'b0}});
    end

endmodule