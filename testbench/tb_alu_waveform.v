`timescale 1ns / 1ps

module tb_alu_waveform;

    reg [7:0] a,b;
    reg [3:0] opcode;
    wire [7:0] alu_result;
    wire carry,zero,sign,overflow;

    alu_8_bit #(8) dut(a,b,opcode,alu_result,
                      carry,zero,sign,overflow);

    initial begin

        a=32; b=25; opcode=0; #10; // ADD
        opcode=1; #10;             // SUB
        opcode=2; #10;             // INC
        opcode=3; #10;             // DEC
        opcode=4; #10;             // NOT
        opcode=5; #10;             // AND
        opcode=6; #10;             // OR
        opcode=7; #10;             // XOR
        opcode=8; #10;             // LSL
        opcode=9; #10;             // LSR
        opcode=10; #10;            // ASR
        opcode=11; #10;            // Greater than
        opcode=12; #10;            // Less than
        opcode=13; #10;            // Equal

        // Carry flag
        a=255; b=1; opcode=0; #10;

        // Overflow and sign flags
        a=127; b=1; opcode=0; #10;

        // Zero flag
        a=25; b=25; opcode=1; #10;

        // Negative result
        a=10; b=20; opcode=1; #10;

        $finish;
    end

endmodule