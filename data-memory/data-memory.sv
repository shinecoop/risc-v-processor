module dataMemory #(WIDTH=32) (

    input logic clk, ena, //clk and write enable
    input logic [31:0] address,
    input logic [WIDTH-1:0] write_value,
    output logic [WIDTH-1:0] read_value

    //sync writes, sync reads
);

    //create memory array (256x8)

    reg [7:0] mem [0:255];

    assign read_value = {mem[address+3], mem[address+2], mem[address+1], mem[address]}; //32-bytes stored per byte, lil endian

    always @(posedge clk)begin

        if(ena)begin
            mem[address+3] <= write_value[31:24];
            mem[address+2] <= write_value[23:16];
            mem[address+1] <= write_value[15:8];
            mem[address] <= write_value[7:0];
        end

    end



endmodule
