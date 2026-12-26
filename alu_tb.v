`timescale 1ns/1ps

module alu_tb;

reg alu_enable;

reg [31:0] A;
reg [31:0] B;

reg [3:0] aluControl;

wire [31:0] result;
wire zero;


alu uut(

    .alu_enable(alu_enable),

    .A(A),
    .B(B),
    .aluControl(aluControl),

    .result(result),
    .zero(zero)

);


initial
begin

    alu_enable = 1'b1;


    // ADD
    A = 32'd20;
    B = 32'd10;
    aluControl = 4'b0010;

    #10;


    // SUB
    aluControl = 4'b0110;

    #10;


    // AND
    A = 32'hF0F0F0F0;
    B = 32'h0FF00FF0;
    aluControl = 4'b0000;

    #10;


    // OR
    aluControl = 4'b0001;

    #10;


    // XOR
    A = 32'hAAAA5555;
    B = 32'h5555AAAA;
    aluControl = 4'b0011;

    #10;


    // SLT
    A = 32'd5;
    B = 32'd10;
    aluControl = 4'b0111;

    #10;


    // --------------------------------
    // LOW POWER MODE
    // --------------------------------

    alu_enable = 1'b0;

    A = 32'hFFFFFFFF;
    B = 32'hAAAAAAAA;
    aluControl = 4'b0010;

    #10;


    // --------------------------------
    // ENABLE AGAIN
    // --------------------------------

    alu_enable = 1'b1;

    A = 32'd10;
    B = 32'd5;
    aluControl = 4'b0010;

    #10;


    $finish;

end

endmodule