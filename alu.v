module alu(

    input         alu_enable,

    input  [31:0] A,
    input  [31:0] B,
    input  [3:0]  aluControl,

    output reg [31:0] result,
    output zero

);

// --------------------------------
// Low-Power Operand Isolation
// --------------------------------

wire [31:0] A_lp;
wire [31:0] B_lp;
wire [3:0]  aluControl_lp;

assign A_lp =
       alu_enable ? A : 32'b0;

assign B_lp =
       alu_enable ? B : 32'b0;

assign aluControl_lp =
       alu_enable ? aluControl : 4'b0000;


// --------------------------------
// ALU Logic
// --------------------------------

always @(*)
begin

    if(!alu_enable)
    begin

        result = 32'b0;

    end

    else
    begin

        case(aluControl_lp)

            4'b0000:
                result = A_lp & B_lp;        // AND

            4'b0001:
                result = A_lp | B_lp;        // OR

            4'b0010:
                result = A_lp + B_lp;        // ADD

            4'b0011:
                result = A_lp ^ B_lp;        // XOR

            4'b0110:
                result = A_lp - B_lp;        // SUB

            4'b0111:
                result =
                    ($signed(A_lp) < $signed(B_lp))
                    ? 32'd1 : 32'd0;         // SLT

            default:
                result = 32'b0;

        endcase

    end

end


assign zero = (result == 32'b0);

endmodule