module imm_gen(

    input  [31:0] instruction,
    input         imm_enable,

    output reg [31:0] imm

);

// Low-power operand isolation
wire [31:0] instruction_lp;

assign instruction_lp =
       imm_enable ? instruction : 32'b0;

wire [6:0] opcode;

assign opcode = instruction_lp[6:0];


always @(*)
begin

    if(!imm_enable)
    begin
        imm = 32'b0;
    end

    else
    begin

        case(opcode)

        // I-Type
        7'b0010011,
        7'b0000011,
        7'b1100111:
        begin
            imm = {{20{instruction_lp[31]}},
                    instruction_lp[31:20]};
        end


        // S-Type
        7'b0100011:
        begin
            imm = {{20{instruction_lp[31]}},
                    instruction_lp[31:25],
                    instruction_lp[11:7]};
        end


        // B-Type
        7'b1100011:
        begin
            imm = {{19{instruction_lp[31]}},
                    instruction_lp[31],
                    instruction_lp[7],
                    instruction_lp[30:25],
                    instruction_lp[11:8],
                    1'b0};
        end


        // U-Type
        7'b0110111,
        7'b0010111:
        begin
            imm = {
                instruction_lp[31:12],
                12'b0
            };
        end


        // J-Type
        7'b1101111:
        begin
            imm = {{11{instruction_lp[31]}},
                    instruction_lp[31],
                    instruction_lp[19:12],
                    instruction_lp[20],
                    instruction_lp[30:21],
                    1'b0};
        end


        default:
        begin
            imm = 32'b0;
        end

        endcase

    end

end

endmodule