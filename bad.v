module branch_adder(

    input         branch_enable,

    input  [31:0] pc,
    input  [31:0] imm,

    output [31:0] branch_address

);

// Low-power operand isolation

wire [31:0] pc_lp;
wire [31:0] imm_lp;

assign pc_lp =
       branch_enable ? pc : 32'b0;

assign imm_lp =
       branch_enable ? imm : 32'b0;


// Branch address calculation

assign branch_address =
       branch_enable ?
       (pc_lp + imm_lp) :
       32'b0;

endmodule