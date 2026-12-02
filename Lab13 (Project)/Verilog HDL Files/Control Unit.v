module Control_Unit (
    input [31:0] inst,
    input BrEq, BrLT,
    output reg PCSel, RegWEn, BrUn, Asel, Bsel, MemRW,
    output reg [2:0] ImmSel,
    output reg [3:0] ALUSel,
    output reg [1:0] WBSel
);
    wire [6:0] opcode = inst[6:0];
    wire [2:0] funct3 = inst[14:12];
    wire alt = inst[30];
    wire taken = funct3[2] ? (BrLT ^ funct3[0]) : (BrEq ^ funct3[0]);
    reg [3:0] alu_op;

    always @(*) begin
        case (funct3)
            3'b000: alu_op = (opcode == 7'b0110011 && alt) ? 4'b0001 : 4'b0000;
            3'b001: alu_op = 4'b0010;
            3'b010: alu_op = 4'b0011;
            3'b011: alu_op = 4'b0100;
            3'b100: alu_op = 4'b0101;
            3'b101: alu_op = alt ? 4'b0111 : 4'b0110;
            3'b110: alu_op = 4'b1000;
            default: alu_op = 4'b1001;
        endcase
    end

    always @(*) begin
        PCSel = 0; ImmSel = 3'b000; RegWEn = 0; BrUn = 0;
        Asel = 0; Bsel = 0; ALUSel = 4'b0000; MemRW = 0; WBSel = 2'b01;
        case (opcode)
            7'b0110011: begin
                RegWEn = 1;
                ALUSel = alu_op;
            end
            7'b0010011: begin
                RegWEn = 1; Bsel = 1;
                ALUSel = alu_op;
            end
            7'b0000011: begin
                RegWEn = 1; Bsel = 1; WBSel = 2'b00;
            end
            7'b0100011: begin
                ImmSel = 3'b001; Bsel = 1; MemRW = 1;
            end
            7'b1100011: begin
                ImmSel = 3'b010; Asel = 1; Bsel = 1;
                BrUn = funct3[1];
                PCSel = taken;
            end
            7'b1101111: begin
                PCSel = 1; ImmSel = 3'b100; RegWEn = 1;
                Asel = 1; Bsel = 1; WBSel = 2'b10;
            end
            7'b1100111: begin
                PCSel = 1; RegWEn = 1; Bsel = 1; WBSel = 2'b10;
            end
            7'b0110111: begin
                ImmSel = 3'b011; RegWEn = 1; Bsel = 1; ALUSel = 4'b1010;
            end
            7'b0010111: begin
                ImmSel = 3'b011; RegWEn = 1; Asel = 1; Bsel = 1;
            end
            default: begin
            end
        endcase
    end
endmodule
