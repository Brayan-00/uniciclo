`timescale 10ns/1ps

module tb_dataMem;

    // Parameters (adjust as per your dataMem.sv)
    parameter DATA_WIDTH = 32;
    parameter ADDR_WIDTH = 8;

    // Signals
    reg clk;
    reg rst;
    reg memWrite;
    reg memRead;
    reg [ADDR_WIDTH-1:0] addr;
    reg [DATA_WIDTH-1:0] writeData;
    wire [DATA_WIDTH-1:0] readData;

    // Instantiate the dataMem module
    dataMem #(
        .DATA_WIDTH(DATA_WIDTH)
    ) uut (
        .clk(clk),
        .MemWrite(memWrite),
        .MemRead(memRead),
        .addr(addr),
        .w_data(writeData),
        .r_data(readData)
    );

    // Clock generation
    initial clk = 0;
    always #5 clk = ~clk;

    // Test sequence
    initial begin
        // Initialize
        memWrite = 0;
        memRead = 0;
        addr = 0;
        writeData = 0;

        // Reset pulse
        #10;

        // Write to address 10
        addr = 8'd10;
        writeData = 32'hABCDEF01;
        memWrite = 1;
        #10;
        memWrite = 0;

        // Write to address 20
        addr = 8'd20;
        writeData = 32'hCAFEBABE;
        memWrite = 1;
        #10;
        memWrite = 0;

        // Read from address 20
        addr = 8'd20;
        memRead = 1;
        #10;
        memRead = 0;

        // Read from address 10 again
        addr = 8'd10;
        memRead = 1;
        #10;
        memRead = 0;

        addr = 8'd30;
        memRead = 1;
        #10;
        memRead = 0;

        // Finish simulation
        #20;
        $finish;
    end

    // Monitor
    initial begin
        $monitor("memRead=%b | memWrite=%b | addr=%h | writeData=%h | readData=%h",
            memRead, memWrite, addr, writeData, readData);
    end

endmodule