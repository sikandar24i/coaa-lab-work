module Instruction_Memory (
    input [31:0] addr,
    output [31:0] inst
);
    reg [31:0] mem [0:1023];
    integer i;

    initial begin
        for (i = 0; i < 1024; i = i + 1) mem[i] = 32'd0;
        mem[0] = 32'h00100093;
        mem[1] = 32'h00108133;
	mem[2] = 23'h0000006F;
    end

    assign inst = mem[addr[11:2]];
endmodule
