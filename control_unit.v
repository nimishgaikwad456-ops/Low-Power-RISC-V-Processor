module control_unit(

    input        ctrl_enable,
    input  [6:0] opcode,

    output reg regWrite,
    output reg memRead,
    output reg memWrite,
    output reg memToReg,
    output reg aluSrc,
    output reg branch,
    output reg jump,
    output reg [1:0] aluOp

);

// ---------------------------------
// Low-Power Opcode Isolation
// ---------------------------------

wire [6:0] opcode_lp;

assign opcode_lp =
       ctrl_enable ? opcode : 7'b0000000;


// ---------------------------------
// Main Control Logic
// ---------------------------------

always @(*)
begin

    // Default idle values
    regWrite = 1'b0;
    memRead  = 1'b0;
    memWrite = 1'b0;
    memToReg = 1'b0;
    aluSrc   = 1'b0;
    branch   = 1'b0;
    jump     = 1'b0;
    aluOp    = 2'b00;

    if(ctrl_enable)
    begin

        case(opcode_lp)

        // R-Type
        7'b0110011:
        begin
            regWrite = 1'b1;
            aluSrc   = 1'b0;
            aluOp    = 2'b10;
        end


        // I-Type Arithmetic
        // ADDI, ANDI, ORI etc.
        7'b0010011:
        begin
            regWrite = 1'b1;
            aluSrc   = 1'b1;
            aluOp    = 2'b10;
        end


        // LOAD
        7'b0000011:
        begin
            regWrite = 1'b1;
            memRead  = 1'b1;
            memToReg = 1'b1;
            aluSrc   = 1'b1;
            aluOp    = 2'b00;
        end


        // STORE
        7'b0100011:
        begin
            memWrite = 1'b1;
            aluSrc   = 1'b1;
            aluOp    = 2'b00;
        end


        // BRANCH
        7'b1100011:
        begin
            branch = 1'b1;
            aluSrc = 1'b0;
            aluOp  = 2'b01;
        end


        // JAL
        7'b1101111:
        begin
            jump     = 1'b1;
            regWrite = 1'b1;
            aluOp    = 2'b00;
        end


        default:
        begin
            regWrite = 1'b0;
            memRead  = 1'b0;
            memWrite = 1'b0;
            memToReg = 1'b0;
            aluSrc   = 1'b0;
            branch   = 1'b0;
            jump     = 1'b0;
            aluOp    = 2'b00;
        end

        endcase

    end

end

endmodule