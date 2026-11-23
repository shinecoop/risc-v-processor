module riscvsingle #(ADDWIDTH=5) (

    input logic clk,
    output logic [ADDWIDTH:0] address,
    output logic [7:0] data

);

    //initialize PC
    logic regWrite, memWrite, aluSrc, pcSrc;
    logic[1:0] immSrc, resultSrc;
    logic[31:0] pc = 0;
    logic[31:0] instruction;
    logic[2:0] alucontrol;
    logic[31:0] w, r1, r2, aluResult, dataRead;

    logic carry;
    logic[3:0] flags;

    //MODULES

    //instruction memory
    // recieves address (pc) and returns the instruction at that index

    im instmem (
	.a(pc[6:2]),
	.r(instruction)
    );


    logic[31:0] branchImmediate;
    logic[31:0] jumpImmediate;
    logic[31:0] storeImmediate;
    logic[31:0] immediate;


    assign branchImmediate={{20{instruction[31]}},instruction[7],instruction[30:25],instruction[11:8],1'b0};
    assign jumpImmediate= {{12{instruction[31]}}, instruction[19:12], instruction[20], instruction[30:21], 1'b0};
    assign storeImmediate= {{20{instruction[31]}}, instruction[31:25], instruction[11:7]};
    assign immediate= {{20{instruction[31]}} , instruction[31:20]};
    //control unit
    // accepts 31 bit instruction and returns the alu control associated

    controlUnit #(5) controlUnit (
	.instruction(instruction),
	.zero(flags[0]),
	.RegWrite(regWrite),
	.MemWrite(memWrite),
	.ALUSrc(aluSrc),
	.PCSrc(pcSrc),
	.Immsrc(immSrc),
	.ResultSrc(resultSrc),
	.ALUControl (alucontrol)
    );

    //register file
    // accepts three addresses, write enable, and a write value
    // reads from ad1, 2 and writes to 3 if enabled

    regFile #(5) regfile (
	.clk(clk),
	.wena(regWrite),
	.ad3(instruction[7+ADDWIDTH-1:7]),
	.ad1(instruction[7+ADDWIDTH+3+5-1:7+ADDWIDTH+3]),
	.ad2(instruction[7+ADDWIDTH+3+5+5-1:7+ADDWIDTH+3+5]),
	.w  (resultSrc[1] ? (pc+4) :
	    (resultSrc[0] ? (dataRead) : aluResult)),
	.r1 (r1),
	.r2 (r2)
    );

    //alu
    // takes read values from reg file and operates based on control

    alu #(32) alu (
	.control(alucontrol),
	.a      (r1),
	.b      (aluSrc ? (immSrc[1] ? storeImmediate : immediate): r2),
	.result (aluResult),
	.cout   (carry),
	.flags  (flags)
    );


    // data memory
    // alu computes read address, if enabled, writes value in register address 2

    dataMemory #(8) dataMemory (
	.clk        (clk),
	.ena        (memWrite),
	.address    (aluResult),
	.write_value(r2[7:0]),
	.read_value (dataRead)
    );

    //incrementing pc
    always @(posedge clk)begin

        if(pcSrc)begin
            case(immSrc)
                2'b11: pc<= pc + branchImmediate;
                2'b01: pc<=pc + jumpImmediate; // for jal pc based index
                2'b00: pc<=r1 + immediate; // for jalr
                default: pc <= pc+4;
            endcase
        end else begin
            pc <=pc+4;
        end

    end









endmodule
