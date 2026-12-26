module register_file_low_power(

    input clk,
    input rf_enable,
    input regWrite,

    input [4:0] rs1,
    input [4:0] rs2,
    input [4:0] rd,

    input [31:0] writeData,

    output [31:0] readData1,
    output [31:0] readData2

);

reg [31:0] registers [0:31];

integer i;

initial
begin
    for(i = 0; i < 32; i = i + 1)
        registers[i] = 32'b0;
end


// --------------------------------
// Low-Power Read Isolation
// --------------------------------

wire [4:0] rs1_lp;
wire [4:0] rs2_lp;

assign rs1_lp =
       rf_enable ? rs1 : 5'd0;

assign rs2_lp =
       rf_enable ? rs2 : 5'd0;


// x0 always reads zero

assign readData1 =
       (rs1_lp == 5'd0) ?
       32'b0 :
       registers[rs1_lp];

assign readData2 =
       (rs2_lp == 5'd0) ?
       32'b0 :
       registers[rs2_lp];


// --------------------------------
// Low-Power Write
// --------------------------------

always @(posedge clk)
begin

    if(rf_enable && regWrite && (rd != 5'd0))
        registers[rd] <= writeData;

end

endmodule