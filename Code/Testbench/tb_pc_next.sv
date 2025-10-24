`timescale 10ns/1ps

module tb_pc_next;

    logic [31:0] pc_current;
    logic [31:0] imm;
    logic [31:0] reg_value;
    logic [1:0]  pc_src;
    logic [31:0] pc_next;

    pc_next dut (
        .pc_current(pc_current),
        .imm(imm),
        .reg_value(reg_value),
        .pc_src(pc_src),
        .pc_next(pc_next)
    );

    initial begin
        // Test 1: PC + 4
        pc_current = 32'h00000000;
        imm = 0;
        reg_value = 0;
        pc_src = 2'b00;
        #10;
        if (pc_next !== 32'h00000004)
            $fatal(1, "Test 1 falló: se esperaba 0x00000004, se obtuvo %h", pc_next);

        // Test 2: PC + imm
        pc_current = 32'h00000010;
        imm = 32'h00000020;
        pc_src = 2'b01;
        #10;
        if (pc_next !== 32'h00000030)
            $fatal(1, "Test 2 falló: se esperaba 0x00000030, se obtuvo %h", pc_next);

        // Test 3: reg_value + imm (jalr)
        reg_value = 32'h00000010;
        imm = 32'h00000004;
        pc_src = 2'b10;
        #10;
        if (pc_next !== 32'h00000014)
            $fatal(1, "Test 3 falló: se esperaba 0x00000014, se obtuvo %h", pc_next);

        $display("Todos los tests pasaron correctamente.");
        $finish;
    end

endmodule

