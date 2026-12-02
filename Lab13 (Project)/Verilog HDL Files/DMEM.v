module Data_Memory (
    input clk, MemRW,
    input [31:0] addr, DataW,
    input [2:0] funct3,
    output reg [31:0] DataR
);
    reg [7:0] mem [0:4095];
    integer i;
    wire [11:0] a = addr[11:0];

    initial begin
        for (i = 0; i < 4096; i = i + 1) mem[i] = 8'd0;
    end

    always @(posedge clk) begin
        if (MemRW) begin
            mem[a] <= DataW[7:0];
            if (funct3[1:0] != 2'b00) mem[a+1] <= DataW[15:8];
            if (funct3[1]) begin
                mem[a+2] <= DataW[23:16];
                mem[a+3] <= DataW[31:24];
            end
        end
    end

    always @(*) begin
        case (funct3)
            3'b000: DataR = {{24{mem[a][7]}}, mem[a]};
            3'b001: DataR = {{16{mem[a+1][7]}}, mem[a+1], mem[a]};
            3'b010: DataR = {mem[a+3], mem[a+2], mem[a+1], mem[a]};
            3'b100: DataR = {24'b0, mem[a]};
            3'b101: DataR = {16'b0, mem[a+1], mem[a]};
            default: DataR = 32'd0;
        endcase
    end
endmodule
