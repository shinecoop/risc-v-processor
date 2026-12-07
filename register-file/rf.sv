module regFile #(ADDWIDTH=32)(
    input logic clk, wena,
    input logic [ADDWIDTH-1:0] ad1,ad2,ad3,
    input logic [31:0] w,
    output logic [31:0] r1,r2

);

    reg [31:0] mem[0:31];


    always @(posedge clk )begin

        if(ad3!==0 && wena)
            mem[ad3] <= w;
    end

    //locking read outputs for zero
    assign r1 = (ad1==0)?32'b0:mem[ad1];
    assign r2 = (ad2==0)?32'b0:mem[ad2];


endmodule
