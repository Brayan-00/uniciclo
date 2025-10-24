module instructionMem #(
    parameter DATA_WIDTH = 32,
    parameter ADDRESS_WIDTH = 32,
    parameter MEM_SIZE = 3

) (
    input logic clk,
    input logic [ADDRESS_WIDTH-1:0] address,
    output logic [DATA_WIDTH-1:0] instruction

);
    reg [DATA_WIDTH-1:0] IM [0:MEM_SIZE-1];

    initial begin
        $readmemh("Programs/programa_prueba.hex", IM);
    end

    always_ff @(posedge clk) begin
        instruction = IM[address[ADDRESS_WIDTH-1:2]];
    end
    
endmodule