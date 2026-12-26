
module rv32i_cpu(
    input clk,
    input reset,
    input cpu_enable,
    output activity_out
);

// ========================================
// INTERNAL WIRES
// ========================================

wire [31:0] pc;
wire [31:0] next_pc;
wire [31:0] instruction;

wire regWrite;
wire memRead;
wire memWrite;
wire memToReg;
wire aluSrc;
wire branch;
wire jump;

wire [1:0] aluOp;

wire [31:0] imm;

wire [31:0] readData1;
wire [31:0] readData2;

wire [3:0] aluControl;

wire [31:0] aluB;
wire [31:0] aluResult;

wire zero;

wire [31:0] memoryData;
wire [31:0] writeBackData;

wire [31:0] pc_plus4;
wire [31:0] branch_address;

wire branch_taken;

wire dm_active;
wire branch_active;


// ========================================
// LOW-POWER ENABLE SIGNALS
// ========================================

assign dm_active =
    cpu_enable && (memRead || memWrite);

assign branch_active =
    cpu_enable && (branch || jump);


// ========================================
// PROGRAM COUNTER
// File: pc.v
// Module: program_counter
// ========================================

program_counter PC(
    .clk(clk),
    .reset(reset),
    .pc_enable(cpu_enable),
    .next_pc(next_pc),
    .pc(pc)
);


// ========================================
// INSTRUCTION MEMORY
// ========================================

instruction_memory IM(
    .im_enable(cpu_enable),
    .address(pc),
    .instruction(instruction)
);


// ========================================
// CONTROL UNIT
// ========================================

control_unit CU(
    .ctrl_enable(cpu_enable),
    .opcode(instruction[6:0]),
    .regWrite(regWrite),
    .memRead(memRead),
    .memWrite(memWrite),
    .memToReg(memToReg),
    .aluSrc(aluSrc),
    .branch(branch),
    .jump(jump),
    .aluOp(aluOp)
);


// ========================================
// IMMEDIATE GENERATOR
// ========================================

imm_gen IMM(
    .instruction(instruction),
    .imm_enable(cpu_enable),
    .imm(imm)
);


// ========================================
// REGISTER FILE
// Module: register_file_low_power
// ========================================

register_file_low_power RF(
    .clk(clk),
    .rf_enable(cpu_enable),
    .regWrite(regWrite),
    .rs1(instruction[19:15]),
    .rs2(instruction[24:20]),
    .rd(instruction[11:7]),
    .writeData(writeBackData),
    .readData1(readData1),
    .readData2(readData2)
);


// ========================================
// ALU CONTROL
// ========================================

alu_control ALUCTRL(
    .alu_ctrl_enable(cpu_enable),
    .aluOp(aluOp),
    .opcode(instruction[6:0]),
    .funct3(instruction[14:12]),
    .funct7(instruction[31:25]),
    .aluControl(aluControl)
);


// ========================================
// ALU INPUT MUX
// ========================================

assign aluB =
    aluSrc ? imm : readData2;


// ========================================
// ALU
// ========================================

alu ALU(
    .alu_enable(cpu_enable),
    .A(readData1),
    .B(aluB),
    .aluControl(aluControl),
    .result(aluResult),
    .zero(zero)
);


// ========================================
// DATA MEMORY
// ========================================

data_memory DM(
    .clk(clk),
    .dm_enable(dm_active),
    .memRead(memRead),
    .memWrite(memWrite),
    .address(aluResult),
    .writeData(readData2),
    .readData(memoryData)
);


// ========================================
// WRITE-BACK MUX
// ========================================

assign writeBackData =
    memToReg ? memoryData : aluResult;


// ========================================
// PC + 4
// ========================================

assign pc_plus4 = pc + 32'd4;


// ========================================
// BRANCH ADDER
// ========================================

branch_adder BRANCH_ADDER(
    .branch_enable(branch_active),
    .pc(pc),
    .imm(imm),
    .branch_address(branch_address)
);


// ========================================
// BRANCH DECISION
// ========================================

assign branch_taken = branch && zero;


// ========================================
// NEXT PROGRAM COUNTER
// ========================================

assign next_pc =
    jump ? branch_address :
    branch_taken ? branch_address :
    pc_plus4;


// ========================================
// ACTIVITY OUTPUT
// ========================================

assign activity_out =
    (^writeBackData) ^ (^pc);

endmodule
