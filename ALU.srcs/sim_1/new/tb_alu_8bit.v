`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 19.12.2026 14:55:01
// Design Name: 
// Module Name: tb_alu_8bit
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


module tb_alu_8bit;
    reg  [7:0] A, B;
    reg  [2:0] opcode;
    wire [7:0] result;
    wire       carry, overflow, zero, negative;

    alu_8bit  uut (
        .A(A),
        .B(B),
        .opcode(opcode),
        .result(result),
        .carry(carry),
        .overflow(overflow),
        .zero(zero),
        .negative(negative)
    );

    initial begin
        $display("Time | Op  | A  | B  | Res | C | V | Z | N");
        $monitor("%4t | %b | %b | %b | %b  | %b | %b | %b | %b",
                 $time, opcode, A, B, result, carry, overflow, zero, negative);

        // ADD tests
        opcode = 3'b000; A = 8'b10001; B = 8'b100001; #10; 
        opcode = 3'b000; A = 8'b11111001; B = 8'b10101001; #10; // 3 + 1 = 0 (Carry & Zero!)

        // SUB tests
        opcode = 3'b001; A = 8'b1000000; B = 8'b00101001; #10; // 2 - 1 = 1
        opcode = 3'b001; A = 8'b0100000; B = 8'b01000000; #10; // 1 - 1 = 0 (Zero!)

        // PASS tests
        opcode = 3'b010; A = 8'b10; B = 8'b01; #10; // Pass A
        opcode = 3'b011; A = 8'b10; B = 8'b01; #10; // Pass B

        // Logic tests
        opcode = 3'b100; A = 8'b11; B = 8'b10; #10; // AND -> 10
        opcode = 3'b101; A = 8'b01; B = 8'b10; #10; // OR  -> 11
        opcode = 3'b110; A = 8'b11; B = 8'b01; #10; // XOR -> 10
        opcode = 3'b111; A = 8'b01; B = 8'b00; #10; // NOT A -> 10

        $finish;
    end
endmodule
