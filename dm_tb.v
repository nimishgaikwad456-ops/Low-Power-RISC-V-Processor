`timescale 1ns/1ps

module data_memory_tb;

reg clk;

reg dm_enable;

reg memRead;
reg memWrite;

reg [31:0] address;
reg [31:0] writeData;

wire [31:0] readData;


data_memory uut(

    .clk(clk),

    .dm_enable(dm_enable),

    .memRead(memRead),
    .memWrite(memWrite),

    .address(address),
    .writeData(writeData),

    .readData(readData)

);


always #5 clk = ~clk;


initial
begin

    clk = 0;

    dm_enable = 1;

    memRead  = 0;
    memWrite = 0;

    address   = 0;
    writeData = 0;


    // ------------------------
    // Write 15 at address 0
    // ------------------------

    #10;

    memWrite = 1;

    address = 32'd0;
    writeData = 32'd15;

    #10;


    // ------------------------
    // Read address 0
    // ------------------------

    memWrite = 0;
    memRead  = 1;

    #10;


    // ------------------------
    // Disable Data Memory
    // ------------------------

    dm_enable = 0;

    address = 32'd4;
    writeData = 32'd99;

    memRead  = 1;
    memWrite = 1;

    #10;


    // ------------------------
    // Enable again
    // ------------------------

    dm_enable = 1;

    memRead  = 0;
    memWrite = 1;

    address = 32'd4;
    writeData = 32'd25;

    #10;


    // Read address 4
    memWrite = 0;
    memRead  = 1;

    #10;


    $finish;

end

endmodule