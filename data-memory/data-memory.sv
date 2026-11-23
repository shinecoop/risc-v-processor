module dataMemory #(WIDTH=8) (

    input logic clk, ena, //clk and write enable
    input logic [31:0] address,
    input logic [WIDTH-1:0] write_value,
    output logic [WIDTH-1:0] read_value

    //sync writes, sync reads
);

    //create memory array (256x8)

    reg [WIDTH-1:0] mem [0:255];

    assign read_value = mem[address];

    always @(posedge clk)begin

        if(ena)
            mem[address] <= write_value;

    end



endmodule
