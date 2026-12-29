// -----------------------------------------------------------------------------
// ALU4 - 4-bit Arithmetic Logic Unit (behavioral RTL)
// SKY130A tapeout rebuild
//
// Functional specification recovered forensically from the legacy gate-level
// netlist (6_final.v, submodule u_alu) by exhaustive simulation of all
// 2,048 input combinations (see reports/RECOVERED_ALU_SPEC.md).
//
// Interface:
//   A[3:0], B[3:0], ALU_Sel[2:0]  ->  Result[3:0], Carry, Zero
//
// ALU_Sel encoding (verified against netlist oracle):
//   000 ADD  Result = A+B,                 Carry = carry-out
//   001 SUB  Result = A-B (mod 16),        Carry = borrow  (1 if A<B)
//   010 AND  Result = A&B,                 Carry = 0
//   011 OR   Result = A|B,                 Carry = 0
//   100 XOR  Result = A^B,                 Carry = 0
//   101 NOT  Result = ~A  (operand A only), Carry = 0
//   110 SLL  Result = A<<1 (shift by 1),   Carry = 0
//   111 SRL  Result = A>>1 (shift by 1),   Carry = 0
//   Zero = (Result == 0) for all operations
//
// Purely combinational. No clock, no reset, no latches.
// -----------------------------------------------------------------------------

module alu4 (
    input  wire [3:0] A,
    input  wire [3:0] B,
    input  wire [2:0] ALU_Sel,
    output wire [3:0] Result,
    output wire       Carry,
    output wire       Zero
);

    reg [3:0] result_r;
    reg       carry_r;

    // Combinational ALU
    always @* begin
        result_r = 4'd0;
        carry_r  = 1'b0;
        case (ALU_Sel)
            3'b000: begin // ADD
                {carry_r, result_r} = {1'b0, A} + {1'b0, B};
            end
            3'b001: begin // SUB (carry = borrow)
                result_r = A - B;
                carry_r  = (A < B);
            end
            3'b010: begin // AND
                result_r = A & B;
            end
            3'b011: begin // OR
                result_r = A | B;
            end
            3'b100: begin // XOR
                result_r = A ^ B;
            end
            3'b101: begin // NOT (operand A only)
                result_r = ~A;
            end
            3'b110: begin // SLL by 1
                result_r = A << 1;
            end
            3'b111: begin // SRL by 1
                result_r = A >> 1;
            end
            default: begin
                result_r = 4'd0;
                carry_r  = 1'b0;
            end
        endcase
    end

    assign Result = result_r;
    assign Carry  = carry_r;
    assign Zero   = (result_r == 4'd0);

endmodule
