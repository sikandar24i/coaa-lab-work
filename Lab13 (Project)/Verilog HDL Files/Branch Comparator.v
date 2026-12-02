module Branch_Comparator (
    input [31:0] A, B,
    input BrUn,
    output BrEq, BrLT
);
    wire signed [31:0] SA = A;
    wire signed [31:0] SB = B;

    assign BrEq = (A == B);
    assign BrLT = BrUn ? (A < B) : (SA < SB);
endmodule
