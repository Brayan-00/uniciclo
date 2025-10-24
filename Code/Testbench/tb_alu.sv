`timescale 10ns / 1ps

module tb_alu;

    // Parameters
    parameter N = 32;

    // Inputs
    reg [N-1:0] a;
    reg [N-1:0] b;
    reg [3:0] aluCtrl;
    reg clk;

    // Outputs
    wire [N-1:0] result;
    wire zeroFlag;

    // Instantiate the ALU module
    alu #(.N(N)) uut (
        .clk(clk), // Connect the clock!
        .A(a),
        .B(b),
        .ALUctrl(aluCtrl),
        .f(result),
        .Zero(zeroFlag)
    );

    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk; // 100ns clock period
    end

    // Test stimulus
    initial begin
        $monitor("a=%h b=%h aluCtrl=%b result=%h zeroFlag=%b", a, b, aluCtrl, result, zeroFlag);
        // Initialize inputs
        $display("Starting ALU Testbench...");
        a = 0;
        b = 0;
        aluCtrl = 4'b0000;
        @(posedge clk);

        // Test suma
        a = 32'h000000AA; b = 32'h000000A3; aluCtrl = 4'b0000;
        @(posedge clk);
        $display("SUMA:\tresult=%h", result);

        // Test resta
        a = 32'h00000000; b = 32'h00000001; aluCtrl = 4'b0001;
        @(posedge clk);
        $display("RESTA:\tresult=%h", result);

        // Test AND
        a = 32'h00000F0F; b = 32'h00000FF0; aluCtrl = 4'b0010;
        @(posedge clk);
        $display("AND:\tresult=%h", result);
        
        // Test OR
        a = 32'h00000F0F; b = 32'h00000FF0; aluCtrl = 4'b0011;
        @(posedge clk);
        $display("OR:\tresult=%h", result);
    
        // Test XOR
        a = 32'h00055599; b = 32'hFFFFFFFF; aluCtrl = 4'b0100;
        @(posedge clk);
        $display("XOR:\tresult=%h", result);

        // Test LSL
        a = 32'hFFFFFFFF; b = 32'h00000004; aluCtrl = 4'b0101;
        @(posedge clk);
        $display("LSL:\tresult=%h", result);

        // Test RSL
        a = 32'hFFFFFFFF; b = 32'h00000004; aluCtrl = 4'b0110;
        @(posedge clk);
        $display("RSL:\tresult=%h", result);

        // Test RSA
        a = 32'hFFFFFFFF; b = 32'h00000008; aluCtrl = 4'b0111;
        @(posedge clk);
        $display("RSA:\tresult=%h", result);

        // Test SLT
        a = 32'h000FFFFF; b = 32'h0000FFFF; aluCtrl = 4'b1000;
        @(posedge clk);
        $display("SLT:\tresult=%h", result);

        // Test SGT
        a = 32'h000FFFFF; b = 32'h0000FFFF; aluCtrl = 4'b1001;
        @(posedge clk);
        $display("SGT:\tresult=%h", result);

        // Test SEQ
        a = 32'h000FFFFF; b = 32'h000FFFFF; aluCtrl = 4'b1010;
        @(posedge clk);
        $display("SEQ:\tresult=%h", result);

        // Test Special case
        a = 32'h000FFFFF; b = 32'h000FFFFF; aluCtrl = 4'b1111;
        @(posedge clk); #10;
        $display("SPE:\tresult=%h", result);
        $finish;
    end

endmodule