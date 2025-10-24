module mainDataPath #(
    parameter ADDR_WIDTH = 5, // Address width for the register file
    parameter DATA_WIDTH = 32
) (
    // General inputs
    input  logic [DATA_WIDTH-1:0] instruction,     // Instruction input
    input  logic clk,                              // Clock signal 

    // Control signals
    input  logic MemRead,                         // Memory read enable
    input  logic MemWrite,                        // Memory write enable
    input  logic RegWrite,                        // Register write enable
    input  logic [3:0] AluCtrl,                   // ALU control signal
    input  logic AluSrc,                          // ALU source select
    input  logic MemtoReg,                        // Memory to register select
    input  logic view,                            // View signal for registers

    // Register inputs
    input  logic [ADDR_WIDTH-1:0] read_reg1,       // Read register 1
    input  logic [ADDR_WIDTH-1:0] read_reg2,       // Read register 2
    input  logic [ADDR_WIDTH-1:0] write_reg,       // Write register
    output wire  zeroFlag                          // Zero flag output
);

    // Internal signals
    wire [DATA_WIDTH-1:0] result;          // ALU result
    wire [DATA_WIDTH-1:0] read_AluSrc;     // mux output for ALU B
    wire [DATA_WIDTH-1:0] read_data1;      // Read data 1
    wire [DATA_WIDTH-1:0] read_data2;      // Read data 2
    wire [DATA_WIDTH-1:0] read_dataMem;    // Read data from memory
    wire [DATA_WIDTH-1:0] immediate;       // Immediate value
    wire [DATA_WIDTH-1:0] write_data;      // Write data

    // Assign register values
    assign read_reg1 = instruction[19:15]; // rs1
    assign read_reg2 = instruction[24:20]; // rs2
    assign write_reg = instruction[11:7];  // rd
    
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
    
endmodule