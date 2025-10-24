`timescale 10ns/1ps
module tb_Alu_Reg;
    parameter ADDR_WIDTH = 5;
    parameter DATA_WIDTH = 32;

    logic clk;
    logic [ADDR_WIDTH-1:0] read_reg1;
    logic [ADDR_WIDTH-1:0] read_reg2;
    logic RegWrite;
    logic [ADDR_WIDTH-1:0] write_reg;
    logic [DATA_WIDTH-1:0] write_data;
    logic [3:0] AluCtrl;
    wire [DATA_WIDTH-1:0] result;
    wire zeroFlag;

    Alu_Reg #(
        .ADDR_WIDTH(ADDR_WIDTH),
        .DATA_WIDTH(DATA_WIDTH)
    ) uut (
        .clk(clk),
        .read_reg1(read_reg1),
        .read_reg2(read_reg2),
        .RegWrite(RegWrite),
        .write_reg(write_reg),
        .write_data(write_data),
        .AluCtrl(AluCtrl),
        .result(result),
        .zeroFlag(zeroFlag)
    );

    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk; // 10ns clock period
    end

    // Test sequence
    initial begin
        // Initialize inputs
        $display("Starting ALU and Register Testbench...");
        RegWrite = 0;
        read_reg1 = 0;
        read_reg2 = 0;
        write_reg = 0;
        write_data = 0;
        AluCtrl = 4'b0000;
        @(posedge clk); #10;

        // Test case 1: Write to register and perform ALU operation
        write_reg = 5'd0;
        write_data = 32'hA5A5A5A5;
        RegWrite = 1;
        @(posedge clk); #1;
        RegWrite = 0;
        @(posedge clk); #1;

        write_reg = 5'd1;
        write_data = 32'h0000FFFF;
        RegWrite = 1;
        @(posedge clk); #1;
        RegWrite = 0;
        @(posedge clk); #1;

        write_reg = 5'd2;
        write_data = 32'hFFFFFFFF;
        RegWrite = 1;
        @(posedge clk); #1;
        RegWrite = 0;
        @(posedge clk); #1;

        // Read from register
        read_reg1 = 5'd0;
        read_reg2 = 5'd1;
        @(posedge clk); #10;

        $display("Read data from registers: %h, %h", uut.read_data1, uut.read_data2);

        // Wait one more clock to ensure data is stable
        @(posedge clk); #10;

        // Perform ALU operation (e.g., ADD)
        AluCtrl = 4'b0000;
        @(posedge clk); #10;

        $display("ALU operation: reg_a=%h, reg_b=%h, aluCtrl=%b, result=%h", 
                    uut.read_data1, uut.read_data2, AluCtrl, result);

        // Perform ALU operation (SPECIAL CASE)
        AluCtrl = 4'b1111;
        @(posedge clk); #10;

        $display("ALU operation: reg_a=%h, reg_b=%h, aluCtrl=%b, result=%h", 
                    uut.read_data1, uut.read_data2, AluCtrl, result);
        @(posedge clk); #10;
        $finish;
    end
    
endmodule