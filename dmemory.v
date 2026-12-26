module data_memory(

    input clk,

    input dm_enable,

    input memRead,
    input memWrite,

    input [31:0] address,
    input [31:0] writeData,

    output reg [31:0] readData

);

reg [31:0] memory [0:255];

integer i;

initial
begin

    for(i = 0; i < 256; i = i + 1)
        memory[i] = 32'd0;

end


// ------------------------------------
// Low-Power Input Isolation
// ------------------------------------

wire [31:0] address_lp;
wire [31:0] writeData_lp;

assign address_lp =
       dm_enable ? address : 32'd0;

assign writeData_lp =
       dm_enable ? writeData : 32'd0;


// ------------------------------------
// LOW-POWER WRITE
// ------------------------------------

always @(posedge clk)
begin

    if(dm_enable && memWrite)
        memory[address_lp[9:2]] <= writeData_lp;

end


// ------------------------------------
// LOW-POWER READ
// ------------------------------------

always @(*)
begin

    if(dm_enable && memRead)
        readData = memory[address_lp[9:2]];
    else
        readData = 32'd0;

end

endmodule