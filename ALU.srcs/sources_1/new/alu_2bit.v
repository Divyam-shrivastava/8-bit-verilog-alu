`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 19.12.2026 13:32:25
// Design Name: 
// Module Name: alu_2bit
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////

module alu_2bit(
    input  wire [1:0] A,
    input  wire [1:0] B,
    input  wire [2:0]       opcode,
    output reg  [1:0] result,
    output reg              carry,
    output reg              overflow,
    output wire             zero,
    output wire             negative
);

    reg [2:0] temp_sum; // Extra 1 bit to capture Carry out

    always @(*) begin
        // Default values to prevent unintended latches
        result   = 2'b0;
        carry    = 1'b0;
        overflow = 1'b0;
        temp_sum = 2'b0;

        case (opcode)
            3'b000: begin // ADD
                temp_sum = {1'b0, A} + {1'b0, B};
                result   = temp_sum;
                carry    = temp_sum[2];
                // Signed overflow: same sign inputs give different sign output
                overflow = (A[1] == B[1]) && (result[1] != A[1]);
            end

            3'b001: begin // SUB (A - B using 2's complement: A + ~B + 1)
                temp_sum = {1'b0, A} + {1'b0, ~B} + 1'b1;
                result   = temp_sum[1:0];
                carry    = ~temp_sum[2]; // 0 = no borrow, 1 = borrow
                overflow = (A[1] != B[1]) && (result[1] != A[1]);
            end

            3'b010: result = A;      // PASS A
            3'b011: result = B;      // PASS B
            3'b100: result = A & B;  // AND
            3'b101: result = A | B;  // OR
            3'b110: result = A ^ B;  // XOR
            3'b111: result = ~A;     // NOT A
            default: result = {2'b0};
        endcase
    end

    assign zero     = {result == {2'b0}};
    assign negative = result[1];

endmodule