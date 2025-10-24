module uniciclo #(
    parameter ADDR_WIDTH = 5, // Address width for the register file
    parameter DATA_WIDTH = 32
) (
    //general inputs
    //input  logic [DATA_WIDTH-1:0] instruction,     // Instruction input
    
    input  logic clk,                               // Clock signal
    input  logic view,                             // View signal for registers
    input logic reset                             // Reset signal

);

    //Internal signals
    logic [DATA_WIDTH-1:0] pc;             // Program counter
    wire [DATA_WIDTH-1:0] pc_next;         // Next program counter value
    wire [DATA_WIDTH-1:0] result;          // ALU result
    wire [DATA_WIDTH-1:0] read_AluSrc;     // mux output for ALU B
    wire [DATA_WIDTH-1:0] read_data1;      // Read data 1
    wire [DATA_WIDTH-1:0] read_data2;      // Read data 2
    wire [DATA_WIDTH-1:0] read_dataMem;    // Read data from memory
    wire [DATA_WIDTH-1:0] immediate;       // Immediate value
    wire [DATA_WIDTH-1:0] write_data;      // Write data
    wire [ADDR_WIDTH-1:0] read_reg1;       // Read register 1
    wire [ADDR_WIDTH-1:0] read_reg2;       // Read register 2
    wire [ADDR_WIDTH-1:0] write_reg;       // Write register
    wire [2:0] funct3;                     // funct3 field from instruction
    wire [6:0] funct7;                     // funct7 field from instruction
    wire [DATA_WIDTH-1:0] instruction;     // Instruction output from instruction memory
    wire zeroFlag;                         // Zero flag from ALU

    // Control signals
    wire Branch, Jump, MemRead, MemtoReg, MemWrite, AluSrc, RegWrite;
    wire [1:0] AluOp;                      // ALU operation code
    wire [3:0] AluCtrl;                    // ALU control signal
    wire [1:0] pc_src;                     // PC source for next instruction

    // Assign register values
    //assign pc = {DATA_WIDTH{1'b0}}; // PC value
    assign pc_src = (Jump << 1) | (Branch & zeroFlag); // PC source for next instruction
    assign read_reg1 = instruction[19:15]; // rs1
    assign read_reg2 = instruction[24:20]; // rs2
    assign write_reg = instruction[11:7];  // rd

    // Assign immediate value
    assign funct3 = instruction[14:12]; // funct3
    assign funct7 = instruction[31:25]; // funct7

    register #( 
        .DATA_WIDTH(DATA_WIDTH),
        .ADDR_WIDTH(ADDR_WIDTH)
    ) reg_uut (
        .clk(clk),
        .view(view),                        // View signal for registers
        .addr_a(read_reg1),                // Address for read register 1
        .addr_b(read_reg2),                // Address for read register 2
        .data_out_a(read_data1),           // Read data 1
        .data_out_b(read_data2),           // Read data 2
        .write_en(RegWrite),               // Write enable signal
        .write_addr(write_reg),            // Address for write register
        .write_data(write_data)            // Write data
    );

    immGen immGen_uut (
        .instruction(instruction),          // Instruction input
        .imm(immediate)                     // Immediate output
    );

    mux21 #(                               // Mux between read data 2, immediate to ALU B
        .N(DATA_WIDTH)
    ) mux_AluSrc (
        .sel(AluSrc),                      // Select signal for mux
        .a(read_data2),                    // Input A (read data 2)
        .b(immediate),                     // Input B (immediate value)
        .f(read_AluSrc)                     // Output (ALU input B)
    );


    alu #(.N(DATA_WIDTH)) alu_uut (
        .clk(clk),
        .A(read_data1),                    // ALU input A
        .B(read_AluSrc),                   // ALU input B
        .ALUctrl(AluCtrl),                 // ALU control signal
        .f(result),                        // ALU result
        .Zero(zeroFlag)                    // Zero flag output
    );

    dataMem #(
        .DATA_WIDTH(DATA_WIDTH)
    ) mem_uut (
        .clk(clk),
        .MemWrite(MemWrite),               // Memory write enable
        .MemRead(MemRead),                 // Memory read enable
        .addr(result),                     // Address for memory access
        .w_data(read_data2),               // Write data (read_data2)
        .r_data(read_dataMem)              // Data to read from memory
    );

    mux21 #(                               // Mux between dataMem read data and ALU result to write_data
        .N(DATA_WIDTH)
    ) mux_MemtoReg (
        .sel(MemtoReg),                    // Select signal for mux
        .a(read_dataMem),                  // Input A (read data 2)
        .b(result),                        // Input B (immediate value)
        .f(write_data)                     // Output (ALU input B)
    );

    control control_uut (
        .instruction(instruction),
        .Jump(Jump),
        .Branch(Branch),
        .MemRead(MemRead),
        .MemtoReg(MemtoReg),
        .ALUOp(AluOp),
        .MemWrite(MemWrite),
        .ALUSrc(AluSrc),
        .RegWrite(RegWrite)
    );

    ALUctrl aluCtrl_uut (
        .ALUOp(AluOp),
        .funct3(funct3),
        .funct7(funct7),
        .ALUctrl(AluCtrl)
    );

    pc_next pc_next_uut (
        .pc_current(pc),
        .imm(immediate),
        .reg_value(read_data1),
        .pc_src(pc_src),
        .pc_next(pc_next)
    );
    pc #(
        .N(DATA_WIDTH)
    ) pc_uut (
        .clk(clk),
        .reset(reset),                      // Reset signal (not used in this example)
        .pc_in(pc_next),                        // Input for the program counter
        .pc_out(pc)                        // Output for the program counter
    );
    instructionMem instructionMem_uut (
        .clk(clk),
        .address(pc),                      // Address for instruction memory
        .instruction(instruction)          // Output instruction
    );

endmodule