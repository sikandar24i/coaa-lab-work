module RISCV_CPU_tb;
    reg clk, reset;
    reg pass, done;
    integer i;

    RISCV_CPU dut (.clk(clk), .reset(reset));

    task check_reg(input [4:0] n, input [31:0] expected);
        begin
            if (dut.u_rf.regs[n] !== expected) pass = 0;
        end
    endtask

    task check_mem(input [11:0] a, input [31:0] expected);
        begin
            if ({dut.u_dmem.mem[a+3], dut.u_dmem.mem[a+2], dut.u_dmem.mem[a+1], dut.u_dmem.mem[a]} !== expected) pass = 0;
        end
    endtask

    initial begin
        pass = 1; done = 0; clk = 0; reset = 1;
        #12 reset = 0;
        for (i = 0; i < 300; i = i + 1) #5 clk = ~clk;
        #1;
        if (dut.pc !== 32'h00000178) pass = 0;
        check_reg(0, 32'h00000000);
        check_reg(1, 32'h0000000A);
        check_reg(2, 32'hFFFFFFFD);
        check_reg(3, 32'h00000007);
        check_reg(4, 32'h0000000D);
        check_reg(5, 32'h00000008);
        check_reg(6, 32'hFFFFFFFF);
        check_reg(7, 32'hFFFFFFF7);
        check_reg(8, 32'h00000001);
        check_reg(9, 32'h00000000);
        check_reg(10, 32'h00002800);
        check_reg(11, 32'h80000000);
        check_reg(12, 32'h00200000);
        check_reg(13, 32'hFFE00000);
        check_reg(14, 32'h000000A0);
        check_reg(15, 32'h00000001);
        check_reg(16, 32'hFFFFFFFF);
        check_reg(17, 32'h00000001);
        check_reg(18, 32'h00000001);
        check_reg(19, 32'hFFFFFFF5);
        check_reg(20, 32'h0000007A);
        check_reg(21, 32'h0000000F);
        check_reg(22, 32'h00000000);
        check_reg(23, 32'h0000000A);
        check_reg(24, 32'hDEADBEEF);
        check_reg(25, 32'hFFFFFFEF);
        check_reg(26, 32'h000000BE);
        check_reg(27, 32'hFFFFDEAD);
        check_reg(28, 32'h0000DEAD);
        check_reg(29, 32'hDEAD7AEF);
        check_reg(30, 32'h0000114C);
        check_reg(31, 32'h0000016C);
        check_mem(12'h100, 32'hDEAD7AEF);
        check_mem(12'h104, 32'hFFFD000A);
        check_mem(12'h1F0, 32'h00000154);
        check_mem(12'h1F4, 32'h00000000);
        check_mem(12'h1FC, 32'h0000000A);
        for (i = 512; i < 576; i = i + 1) begin
            if (dut.u_dmem.mem[i] !== 8'h00) pass = 0;
        end
        done = 1;
    end
endmodule
