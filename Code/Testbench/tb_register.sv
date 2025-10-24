`timescale 10ns/1ps

module tb_register;

    // Parameters
    parameter DATA_WIDTH = 32;
    parameter ADDR_WIDTH = 5;

    // Testbench signals
    logic clk;
    logic [ADDR_WIDTH-1:0] addr_a;
    logic [ADDR_WIDTH-1:0] addr_b;
    logic [DATA_WIDTH-1:0] data_out_a;
    logic [DATA_WIDTH-1:0] data_out_b;
    logic write_en;
    logic [ADDR_WIDTH-1:0] write_addr;
    logic [DATA_WIDTH-1:0] write_data;

    // Instantiate the register module
    register #(
        .DATA_WIDTH(DATA_WIDTH),
        .ADDR_WIDTH(ADDR_WIDTH)
    ) uut (
        .clk(clk),
        .addr_a(addr_a),
        .addr_b(addr_b),
        .data_out_a(data_out_a),
        .data_out_b(data_out_b),
        .write_en(write_en),
        .write_addr(write_addr),
        .write_data(write_data)
    );

    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk; // 100ns clock period
    end

    // Test sequence
    initial begin
        // Initialize signals
        addr_a = 0;
        addr_b = 0;
        write_en = 0;
        write_addr = 0;
        write_data = 0;

        // Wait for reset
        #10;

        // Write data to register 0
        write_en = 1;
        write_addr = 5'd0;
        write_data = 32'hA5A5A5A5;
        #10;

        // Write data to register 1
        write_addr = 5'd1;
        write_data = 32'h0000FFFF;
        #10;

        // Write data to register 2
        write_addr = 5'd2;
        write_data = 32'hFFFFFFFF;
        #10;

        // Disable write enable
        write_en = 0;

        // Read data from register 0
        addr_a = 5'd0;
        #10;
        $display("Data at register 0: %h", data_out_a);

        // Read data from register 1
        addr_b = 5'd1;
        #10;
        $display("Data at register 1: %h", data_out_b);

        // End simulation
        addr_a = 5'd1;
        addr_b = 5'd2;
        #10;
        $display("Data at register 1: %h", data_out_a);
        $display("Data at register 2: %h", data_out_b);
        #20;
        $finish;
    end

endmodule