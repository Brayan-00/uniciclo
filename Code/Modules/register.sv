module register #(
    parameter DATA_WIDTH = 32,  // Width of each register
    parameter ADDR_WIDTH = 5    // 5 bits to address 32 registers (2^5 = 32)
)(
    input  logic                      clk,         // Clock input
    input  logic [ADDR_WIDTH-1:0]     addr_a,      // read register 1
    input  logic [ADDR_WIDTH-1:0]     addr_b,      // read register 2
    output logic [DATA_WIDTH-1:0]     data_out_a,  // read data 1
    output logic [DATA_WIDTH-1:0]     data_out_b,  // read data 2
    
    input  logic                      view,        // For debugging purposes
    input  logic                      write_en,
    input  logic [ADDR_WIDTH-1:0]     write_addr,
    input  logic [DATA_WIDTH-1:0]     write_data
);

    // Array de 32 registros
    logic [DATA_WIDTH-1:0] registers [0:(2**ADDR_WIDTH)-1];

    // Initialize registers to zero
    initial begin
        for (int i = 0; i < 2**ADDR_WIDTH; i++) begin
            registers[i] = '0;
        end
        registers[0] = '0; // Register 0 is always zero

        // For testing purposes, initialize some registers
        // registers[1] = 32'h00000001;
        // registers[2] = 32'h00000002;
        // registers[3] = 32'h00000003;
        // registers[4] = 32'h00000004;
        // registers[5] = 32'h00000005;
    end

    // read - combinacional
    assign data_out_a = registers[addr_a];
    assign data_out_b = registers[addr_b];

    // write - sequencial
    always_ff @(posedge clk) begin
        if (write_en && write_addr != 5'd0) begin
            registers[write_addr] <= write_data;
        end
    end

    //Optional: Display register values for debugging
    // always @(view) begin
    //     $display("Register File Contents:");
    //     for (int i = 0; i < 2**ADDR_WIDTH; i += 4) begin
    //         $display("R[%2d] = %h\tR[%2d] = %h\tR[%2d] = %h\tR[%2d] = %h", i, registers[i], i+1, registers[i+1], i+2, registers[i+2], i+3, registers[i+3]);
    //     end
    // end

endmodule