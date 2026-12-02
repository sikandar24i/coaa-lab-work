module RISCV_CPU (
    input clk, reset
);
    wire [31:0] pc, pc4, next_pc, inst, imm;
    wire [31:0] dataA, dataB, A, B, alu_out, mem_out, wb;
    wire BrEq, BrLT, PCSel, RegWEn, BrUn, Asel, Bsel, MemRW;
    wire [2:0] ImmSel;
    wire [3:0] ALUSel;
    wire [1:0] WBSel;

    assign pc4 = pc + 32'd4;
    assign next_pc = PCSel ? {alu_out[31:1], 1'b0} : pc4;
    assign A = Asel ? pc : dataA;
    assign B = Bsel ? imm : dataB;
    assign wb = (WBSel == 2'd0) ? mem_out :
                (WBSel == 2'd1) ? alu_out :
                (WBSel == 2'd2) ? pc4 : 32'd0;

    Program_Counter u_pc (
        .clk(clk), .reset(reset), .next_pc(next_pc), .pc(pc)
    );

    Instruction_Memory u_imem (
        .addr(pc), .inst(inst)
    );

    Register_File u_rf (
        .clk(clk), .RegWEn(RegWEn),
        .AddrA(inst[19:15]), .AddrB(inst[24:20]), .AddrD(inst[11:7]),
        .DataD(wb), .DataA(dataA), .DataB(dataB)
    );

    Immediate_Generator u_ig (
        .inst(inst), .ImmSel(ImmSel), .imm(imm)
    );

    Branch_Comparator u_bc (
        .A(dataA), .B(dataB), .BrUn(BrUn), .BrEq(BrEq), .BrLT(BrLT)
    );

    ALU u_alu (
        .A(A), .B(B), .ALUSel(ALUSel), .Result(alu_out)
    );

    Data_Memory u_dmem (
        .clk(clk), .MemRW(MemRW), .addr(alu_out), .DataW(dataB),
        .funct3(inst[14:12]), .DataR(mem_out)
    );

    Control_Unit u_cu (
        .inst(inst), .BrEq(BrEq), .BrLT(BrLT),
        .PCSel(PCSel), .ImmSel(ImmSel), .RegWEn(RegWEn), .BrUn(BrUn),
        .Asel(Asel), .Bsel(Bsel), .ALUSel(ALUSel), .MemRW(MemRW), .WBSel(WBSel)
    );
endmodule
