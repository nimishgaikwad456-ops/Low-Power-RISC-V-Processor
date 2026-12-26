`timescale 1ns/1ps

module rv32i_cpu_tb;

reg clk;
reg reset;
reg cpu_enable;

wire activity_out;


rv32i_cpu uut(

    .clk(clk),

    .reset(reset),

    .cpu_enable(cpu_enable),

    .activity_out(activity_out)

);


always #5 clk = ~clk;


initial
begin

    clk = 0;

    reset = 1;

    cpu_enable = 0;


    #10;

    reset = 0;

    cpu_enable = 1;


    // Run processor
    #100;


    // -------------------------
    // LOW-POWER / IDLE MODE
    // -------------------------

    cpu_enable = 0;

    #30;


    // -------------------------
    // WAKE UP CPU
    // -------------------------

    cpu_enable = 1;

    #50;


    $finish;

end

endmodule