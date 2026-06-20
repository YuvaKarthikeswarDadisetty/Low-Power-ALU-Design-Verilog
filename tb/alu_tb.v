`timescale 1ns/1ps
`include "alu_defines.vh"

module alu_tb;

reg [7:0] A, B;
reg [3:0] opcode;
reg enable;

wire [7:0] result;
wire zero, carry, overflow, negative;

integer pass_count = 0;
integer fail_count = 0;

// Instantiate ALU
alu uut (
    .A(A),
    .B(B),
    .opcode(opcode),
    .enable(enable),
    .result(result),
    .zero(zero),
    .carry(carry),
    .overflow(overflow),
    .negative(negative)
);

// =============================
// CHECK TASK
// =============================
task check;
    input [7:0] expected;
    input exp_zero, exp_carry, exp_overflow, exp_negative;
begin
    #1;
    if (result == expected &&
        zero == exp_zero &&
        carry == exp_carry &&
        overflow == exp_overflow &&
        negative == exp_negative) begin

        $display("PASS ✅ | opcode=%b | result=%d", opcode, result);
        pass_count = pass_count + 1;

    end else begin
        $display("FAIL ❌ | opcode=%b | result=%d expected=%d", opcode, result, expected);
        fail_count = fail_count + 1;
    end
end
endtask

// =============================
// TEST SEQUENCE
// =============================
initial begin

    $dumpfile("dump.vcd");
    $dumpvars(0, alu_tb);

    enable = 1;

    // BASIC
    A=10; B=5; opcode=`ALU_ADD; #10; check(15,0,0,0,0);
    A=10; B=5; opcode=`ALU_SUB; #10; check(5,0,0,0,0);
    A=10; B=5; opcode=`ALU_AND; #10; check(0,1,0,0,0);
    A=10; B=5; opcode=`ALU_OR;  #10; check(15,0,0,0,0);
    A=10; B=5; opcode=`ALU_XOR; #10; check(15,0,0,0,0);

    // SHIFT
    A=8'b10000000; opcode=`ALU_SHL; #10; check(0,1,1,0,0);
    A=8'b00000001; opcode=`ALU_SHR; #10; check(0,1,1,0,0);

    // EDGE CASES
    A=127; B=1; opcode=`ALU_ADD; #10; check(128,0,0,1,1);
    A=128; B=1; opcode=`ALU_SUB; #10; check(127,0,0,1,0);
    A=5; B=10; opcode=`ALU_SUB; #10; check(251,0,1,0,1);
    A=5; B=5; opcode=`ALU_SUB; #10; check(0,1,0,0,0);

    // LOW POWER
    enable = 0; #10;

    // FINAL REPORT
    $display("====================================");
    $display("TOTAL PASSED = %d", pass_count);
    $display("TOTAL FAILED = %d", fail_count);
    $display("====================================");

    if (fail_count == 0)
        $display("🎉 ALL TESTS PASSED 🎉");
    else
        $display("⚠️ SOME TESTS FAILED ⚠️");

    $finish;

end

endmodule