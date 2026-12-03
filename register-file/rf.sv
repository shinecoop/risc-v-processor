module regFile #(ADDWIDTH=5)(
    input logic clk, wena,
    input logic [ADDWIDTH-1:0] ad1,ad2,ad3,
    input logic [31:0] w,
    output logic [31:0] r1,r2

);


    reg [7:0] mem[0:31];



    //TEMPORARY
    integer i;
    initial begin

        //lock x0
        mem[0] = 8'b0;

        for(i=1; i<20; i++)begin
            mem[i] = 8'b0;
        end

    end


    assign r1=mem[ad1];
    assign r2=mem[ad2];



    always @(posedge clk )begin

        if(ad3!==0)
            mem[ad3] <= (wena)?w:mem[ad3];
    end


endmodule
