module Register_File (
    input clk, RegWEn,
    input [4:0] AddrA, AddrB, AddrD,
    input [31:0] DataD,
    output [31:0] DataA, DataB
);
    reg [31:0] regs [0:31];
    integer i;

    initial begin
        for (i = 0; i < 32; i = i + 1) regs[i] = 32'd0;
    end

    assign DataA = (AddrA == 5'd0) ? 32'd0 : regs[AddrA];
    assign DataB = (AddrB == 5'd0) ? 32'd0 : regs[AddrB];

    always @(posedge clk) begin
        if (RegWEn && AddrD != 5'd0) regs[AddrD] <= DataD;
    end
endmodule
