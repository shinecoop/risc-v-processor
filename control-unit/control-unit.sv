module controlUnit #(ADDWIDTH=5)(

    input logic [31:0] instruction,
    input logic zero, //for equality from ALU
    //output logic PCSrc, ResultSrc, ALUSrc, RegWrite, MemWrite,
    output logic RegWrite, MemWrite, ALUSrc, PCSrc,
    output logic[1:0] Immsrc, ResultSrc,
    output logic [2:0] ALUControl//, ImmSrc

);

    //internal instruction logic
    logic [6:0] opcode, func7;
    logic [ADDWIDTH-1:0] rd, r1, r2;
    logic [2:0] func3;
    logic [11:0] imm;

    //parsing instruction
    assign opcode=instruction[6:0];
    assign rd = instruction[6+ADDWIDTH:7];
    assign func3 = instruction[6+ADDWIDTH+3: 6+ADDWIDTH+1];
    assign r1 = instruction[6+ADDWIDTH+3+ADDWIDTH: 6+ADDWIDTH+3+1];

    //for R type...
    assign r2 = instruction[6+ADDWIDTH+3+ADDWIDTH+ADDWIDTH: 6+ADDWIDTH+3+ADDWIDTH+1];
    assign func7 = instruction[31:6+ADDWIDTH+3+ADDWIDTH+ADDWIDTH+1 ];

    //for I type...
    assign imm = instruction[31:6+ADDWIDTH+3+ADDWIDTH+1];


    //ALUControl logic for add, sub, and, or functionality (R type)
    // addi (I type)
    // jal (J type)
    // beq , bne (B type)

    always @(*) begin

        RegWrite=1'b1;
        MemWrite=1'b0;
        ResultSrc=2'b00;
        PCSrc=1'b0;
        Immsrc=2'b00;
        ALUSrc=1'b0;

        case(opcode)
            7'b0110011: begin //

                case(func7)
                    7'b0: begin //AND/OR/ADD

                        case(func3)

                            3'b000: begin //ADD
                                ALUControl=3'b000;
                            end

                            3'b110: begin //OR
                                ALUControl=3'b010;
                            end

                            3'b111: begin   //AND
                                ALUControl=3'b011;
                            end


                        default: ALUControl=3'bxxx;

                        endcase

                    end

                    7'b0100000: begin //SUB
                        ALUControl=3'b001;
                    end

                    default: ALUControl=3'bxxx;

                endcase

            end

            7'b0010011:begin //immediate operations

                ALUSrc = 1'b1;
                case(func3)
                    3'b000: begin //ADDI
                        ALUControl=3'b000;

                    end

                    default:ALUControl=3'bxxx;

                endcase


            end

            7'b1100011: begin  //branching operations
                ALUControl=3'b001; //subtraction for equality comparison
                RegWrite=3'b000;
                case(func3)
                    3'b000: begin //beq
                        PCSrc=zero;
                        Immsrc=2'b11;

                    end

                    3'b001: begin //bne
                        PCSrc=!zero;
                        Immsrc=2'b11;
                    end

                    default:begin
                        PCSrc=1'bx;
                        Immsrc=2'bxx;
                        ALUControl=3'bxxx;
                    end
                endcase

            end

            7'b0100011: begin //storing operations

                ALUControl=2'b00;
                ALUSrc=1'b1;
                MemWrite=1'b1;
                RegWrite=1'b0;
                Immsrc=2'b10; // for storage immediate

            end

            7'b0000011: begin //loading operations

                RegWrite=1'b1;
                MemWrite=1'b0;
                ALUControl=2'b00;
                ResultSrc=1'b1; // data is read from data memory
                ALUSrc=1'b1;

            end

            7'b1100111: begin //jalr

                PCSrc=1'b1;
                Immsrc=2'b00;
                ResultSrc=2'b10;

            end


            7'b1101111: begin //jal

                PCSrc=1'b1;
                Immsrc=2'b01; //use j imm
                ResultSrc=2'b10; //write pc+4 to addy



            end

            default begin
                ALUControl=3'bxxx;
                RegWrite=1'b0;
                ResultSrc=1'b0; //default write alu result value

            end
        endcase

    end








endmodule
