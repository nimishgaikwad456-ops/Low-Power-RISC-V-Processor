`timescale 1ns/1ps

module instruction_memory_tb;

reg         im_enable;
reg  [31:0] address;

wire [31:0] instruction;


instruction_memory uut(

    .im_enable(im_enable),

    .address(address),

    .instruction(instruction)

);


initial
begin

    // Enable instruction memory
    im_enable = 1'b1;


    address = 32'd0;
    #10;

    address = 32'd4;
    #10;

    address = 32'd8;
    #10;

    address = 32'd12;
    #10;

    address = 32'd16;
    #10;

    address = 32'd20;
    #10;


    // Test low-power mode
    im_enable = 1'b0;

    address = 32'd0;
    #10;


    $finish;

end

endmodule