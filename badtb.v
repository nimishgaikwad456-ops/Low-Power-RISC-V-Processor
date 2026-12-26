`timescale 1ns/1ps

module branch_adder_tb;

reg branch_enable;

reg [31:0] pc;
reg [31:0] imm;

wire [31:0] branch_address;


branch_adder uut(

    .branch_enable(branch_enable),

    .pc(pc),
    .imm(imm),

    .branch_address(branch_address)

);


initial
begin

    // Enable branch adder
    branch_enable = 1'b1;

    pc  = 32'd100;
    imm = 32'd16;

    #10;


    pc  = 32'd100;
    imm = -32'd8;

    #10;


    // -----------------------
    // LOW-POWER MODE
    // -----------------------

    branch_enable = 1'b0;

    pc  = 32'd200;
    imm = 32'd32;

    #10;


    pc  = 32'd300;
    imm = 32'd40;

    #10;


    // -----------------------
    // ENABLE AGAIN
    // -----------------------

    branch_enable = 1'b1;

    pc  = 32'd200;
    imm = 32'd32;

    #10;


    $finish;

end

endmodule