module cputb();

    logic clk=1;
    always #1 clk=~clk;

    logic[4:0] pc;//TEMP;

    riscvsingle dut (
	.clk    (clk)
    );

    initial begin

        #50

        $finish;

    end



    initial begin
        //dump for vcd
        $dumpfile("./waveforms/cpuwf.vcd");
        $dumpvars(0,cputb);

    end



endmodule
