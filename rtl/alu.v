`include "alu_defines.vh"

module alu #(
    parameter WIDTH = `ALU_WIDTH
)(
    input  wire [WIDTH-1:0] A,
    input  wire [WIDTH-1:0] B,
    input  wire [3:0] opcode,
    input  wire enable,

    output reg  [WIDTH-1:0] result,
    output reg zero,
    output reg carry,
    output reg overflow,
    output reg negative
);

// ============================================
// INTERNAL SIGNALS
// ============================================

reg [WIDTH:0] temp_result;
reg [WIDTH-1:0] result_next;

reg carry_next, overflow_next;

// Registered outputs (low-power hold)
reg [WIDTH-1:0] result_reg;
reg carry_reg, overflow_reg;

// Operand Isolation
wire [WIDTH-1:0] A_iso = enable ? A : {WIDTH{1'b0}};
wire [WIDTH-1:0] B_iso = enable ? B : {WIDTH{1'b0}};

// ============================================
// ALU CORE
// ============================================

always @(*) begin

    // HOLD previous values
    result_next   = result_reg;
    carry_next    = carry_reg;
    overflow_next = overflow_reg;

    temp_result = 0;

    if (enable) begin

        case(opcode)

            // ==========================
            // ADD
            // ==========================
            `ALU_ADD: begin
                temp_result = A_iso + B_iso;
                result_next = temp_result[WIDTH-1:0];
                carry_next  = temp_result[WIDTH];

                overflow_next = (A_iso[WIDTH-1] == B_iso[WIDTH-1]) &&
                                (result_next[WIDTH-1] != A_iso[WIDTH-1]);
            end

            // ==========================
            // SUB (FIXED BORROW LOGIC)
            // ==========================
            `ALU_SUB: begin
                temp_result = A_iso - B_iso;
                result_next = temp_result[WIDTH-1:0];

                // ✅ Correct borrow logic
                carry_next  = (A_iso < B_iso);

                overflow_next = (A_iso[WIDTH-1] != B_iso[WIDTH-1]) &&
                                (result_next[WIDTH-1] != A_iso[WIDTH-1]);
            end

            // ==========================
            // LOGIC
            // ==========================
            `ALU_AND: begin
                result_next = A_iso & B_iso;
                carry_next = 0;
                overflow_next = 0;
            end

            `ALU_OR: begin
                result_next = A_iso | B_iso;
                carry_next = 0;
                overflow_next = 0;
            end

            `ALU_XOR: begin
                result_next = A_iso ^ B_iso;
                carry_next = 0;
                overflow_next = 0;
            end

            `ALU_NOT: begin
                result_next = ~A_iso;
                carry_next = 0;
                overflow_next = 0;
            end

            // ==========================
            // SHIFT
            // ==========================
            `ALU_SHL: begin
                result_next = A_iso << 1;
                carry_next  = A_iso[WIDTH-1];
                overflow_next = 0;
            end

            `ALU_SHR: begin
                result_next = A_iso >> 1;
                carry_next  = A_iso[0];
                overflow_next = 0;
            end

            // ==========================
            // INC / DEC
            // ==========================
            `ALU_INC: begin
                temp_result = A_iso + 1;
                result_next = temp_result[WIDTH-1:0];
                carry_next  = temp_result[WIDTH];
                overflow_next = (A_iso == {1'b0,{(WIDTH-1){1'b1}}});
            end

            `ALU_DEC: begin
                temp_result = A_iso - 1;
                result_next = temp_result[WIDTH-1:0];
                carry_next  = temp_result[WIDTH];
                overflow_next = (A_iso == {1'b1,{(WIDTH-1){1'b0}}});
            end

            // ==========================
            // COMPARE
            // ==========================
            `ALU_CMP: begin
                result_next = (A_iso == B_iso) ?
                              {{(WIDTH-1){1'b0}},1'b1} :
                              {WIDTH{1'b0}};
                carry_next = 0;
                overflow_next = 0;
            end

            default: begin
                result_next = 0;
                carry_next = 0;
                overflow_next = 0;
            end

        endcase
    end
end

// ============================================
// LOW-POWER REGISTER HOLD
// ============================================

always @(*) begin
    if (enable) begin
        result_reg   = result_next;
        carry_reg    = carry_next;
        overflow_reg = overflow_next;
    end
end

// ============================================
// OUTPUT + FLAGS
// ============================================

always @(*) begin
    result   = result_reg;
    carry    = carry_reg;
    overflow = overflow_reg;

    zero     = (result == 0);
    negative = result[WIDTH-1];
end

endmodule