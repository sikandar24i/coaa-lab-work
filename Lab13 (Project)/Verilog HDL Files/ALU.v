module ALU (
    input [31:0] A, B,
    input [3:0] ALUSel,
    output reg [31:0] Result
);
    wire signed [31:0] SA = A;
    wire signed [31:0] SB = B;

    always @(*) begin
        case (ALUSel)
            4'b0000: Result = A + B;
            4'b0001: Result = A - B;
            4'b0010: Result = A << B[4:0];
            4'b0011: Result = {31'b0, SA < SB};
            4'b0100: Result = {31'b0, A < B};
            4'b0101: Result = A ^ B;
            4'b0110: Result = A >> B[4:0];
            4'b0111: Result = SA >>> B[4:0];
            4'b1000: Result = A | B;
            4'b1001: Result = A & B;
            4'b1010: Result = B;
            default: Result = 32'd0;
        endcase
    end
endmodule
