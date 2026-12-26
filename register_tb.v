`timescale 1ns/1ps

module register_tb;

reg clk;
reg rf_enable;
reg regWrite;

reg [4:0] rs1;
reg [4:0] rs2;
reg [4:0] rd;

reg [31:0] writeData;

wire [31:0] readData1;
wire [31:0] readData2;


register_file_low_power uut(

    .clk(clk),
    .rf_enable(rf_enable),
    .regWrite(regWrite),

    .rs1(rs1),
    .rs2(rs2),
    .rd(rd),

    .writeData(writeData),

    .readData1(readData1),
    .readData2(readData2)

);


always #5 clk = ~clk;


initial
begin

    clk = 0;
    rf_enable = 1;
    regWrite = 0;

    rs1 = 0;
    rs2 = 0;
    rd = 0;

    writeData = 0;


    // Write 5 to x1
    #10;
    regWrite = 1;
    rd = 5'd1;
    writeData = 32'd5;

    #10;


    // Write 10 to x2
    rd = 5'd2;
    writeData = 32'd10;

    #10;


    // Read x1 and x2
    regWrite = 0;
    rs1 = 5'd1;
    rs2 = 5'd2;

    #10;


    // Disable register file
    rf_enable = 0;

    #10;


    // Enable again
    rf_enable = 1;

    #10;


    $finish;

end

endmodule