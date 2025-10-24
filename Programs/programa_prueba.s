.text
.global main

main:
    # Expresión postfix fija: (5 + 3) * 2
    # Push 5
    addi sp, sp, -4
    addi t0, zero, 5
    sw t0, 0(sp)

    # Push 3
    addi sp, sp, -4
    addi t1, zero, 3
    sw t1, 0(sp)

    # Pop 3 y 5, sumarlos, push resultado
    lw t2, 0(sp)
    addi sp, sp, 4
    lw t3, 0(sp)
    addi sp, sp, 4
    add t4, t2, t3
    addi sp, sp, -4
    sw t4, 0(sp)

    # Push 2
    addi sp, sp, -4
    addi t5, zero, 2
    sw t5, 0(sp)

    # Pop 2 y suma previa, multiplicar
    lw t6, 0(sp)
    addi sp, sp, 4
    lw t7, 0(sp)
    addi sp, sp, 4
    sll t1, t6, t5   # Simula mult: resultado previo << 2 
    addi sp, sp, -4
    sw t1, 0(sp)

    # Resultado final en la cima del stack en t1

    # lógicas y desplazamientos
    srli t2, t1, 1
    srai t3, t1, 1
    srl t4, t1, t2
    sra t5, t1, t2
    xor t6, t1, t2
    xori t6, t6, 1
    or t6, t6, t3
    ori t6, t6, 3
    and t6, t6, t4
    andi t6, t6, 15

    # Comparaciones
    slt t0, t6, t1
    sltu t0, t1, t6
    slti t0, t0, 2
    sltiu t0, t0, 3

    # Condicionales
    beq t0, zero, label_bne
    jal zero, label_continue
label_bne:
    bne t0, t1, label_continue
label_continue:
    blt t1, t6, label_bge
    jal zero, label_done
label_bge:
    bge t1, t6, label_done

label_done:
    # jal y jalr demo
    jal ra, subroutine
    jalr zero, ra, 0

subroutine:
    addi ra, ra, 0
    jalr zero, ra, 0
