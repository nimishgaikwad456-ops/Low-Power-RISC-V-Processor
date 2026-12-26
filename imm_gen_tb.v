`timescale 1ns/1ps

module imm_gen_tb;

reg [31:0] instruction;
reg imm_enable;

wire [31:0] imm;


imm_gen uut(

    .instruction(instruction),
    .imm_enable(imm_enable),

    .imm(imm)

);


initial
begin

    // Enable module
    imm_enable = 1;


    // ADDI x1,x0,5
    instruction = 32'h00500093;

    #10;


    // ADDI x2,x0,10
    instruction = 32'h00A00113;

    #10;


    // Disable module
    imm_enable = 0;

    #10;


    // Enable again
    imm_enable = 1;

    #10;


    $finish;

end

endmodule