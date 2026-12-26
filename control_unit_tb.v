`timescale 1ns/1ps

module control_unit_tb;

reg ctrl_enable;
reg [6:0] opcode;

wire regWrite;
wire memRead;
wire memWrite;
wire memToReg;
wire aluSrc;
wire branch;
wire jump;
wire [1:0] aluOp;


control_unit uut(

    .ctrl_enable(ctrl_enable),
    .opcode(opcode),

    .regWrite(regWrite),
    .memRead(memRead),
    .memWrite(memWrite),
    .memToReg(memToReg),
    .aluSrc(aluSrc),
    .branch(branch),
    .jump(jump),
    .aluOp(aluOp)

);


initial
begin

    // Control unit enabled
    ctrl_enable = 1'b1;


    // R-Type
    opcode = 7'b0110011;
    #10;


    // ADDI / I-Type
    opcode = 7'b0010011;
    #10;


    // LOAD
    opcode = 7'b0000011;
    #10;


    // STORE
    opcode = 7'b0100011;
    #10;


    // BRANCH
    opcode = 7'b1100011;
    #10;


    // JAL
    opcode = 7'b1101111;
    #10;


    // Low-power disable
    ctrl_enable = 1'b0;
    opcode = 7'b0110011;
    #10;


    // Enable again
    ctrl_enable = 1'b1;
    #10;


    $finish;

end

endmodule