module pc_next(
    input  logic [31:0] pc_current,   // Valor actual de PC
    input  logic [31:0] imm,          // Inmediato (jal, jalr, branch)
    input  logic [31:0] reg_value,    // rs1 para jalr
    input  logic [1:0]  pc_src,       // Señal de control
    output logic [31:0] pc_next       // Siguiente PC
);

    // Valores de pc_src:
    // 00 -> PC + 4
    // 01 -> PC + imm (jal, branches)
    // 10 -> reg + imm (jalr)
    
    always_comb begin
        case (pc_src)
            2'b00: pc_next = pc_current + 4;  //PC + 4.
            2'b01: pc_next = pc_current + imm; //PC + imm.
            2'b10: pc_next = reg_value + imm; //jalr
            default: pc_next = 32'h00000000;
        endcase
    end

endmodule
