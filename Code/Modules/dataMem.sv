module dataMem #(
    parameter DATA_WIDTH = 32,
    parameter SIZE = 256
) (
    input  logic clk,
    input  logic MemWrite,
    input  logic MemRead,
    input  logic [DATA_WIDTH-1:0] addr,
    input  logic [DATA_WIDTH-1:0] w_data,
    output logic [DATA_WIDTH-1:0] r_data
) ;
    logic [DATA_WIDTH-1:0] ram [0:SIZE-1];

    always_ff @(posedge clk) begin
        if (MemWrite)
            ram [addr] <= w_data ;
        if (MemRead)
            r_data <= ram [addr];
    end
endmodule