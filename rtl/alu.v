`timescale 1ns / 1ps

module alu(
    input         I_clk,
    input         I_en,
    input  [4:0]  I_aluop,
    input  [15:0] I_dataA,
    input  [15:0] I_dataB,
    input  [7:0]  I_imm,
    output [15:0] O_dataResult,
    output reg    O_shldBranch
);

reg [17:0] int_result;
wire [3:0] opcode;

localparam
    ADD  = 0,
    SUB  = 1,
    ORR  = 2,
    ANDD = 3,
    XORR = 4,
    NOTT = 5,
    LOAD = 8,
    CMP  = 9,
    SHL  = 10,
    SHR  = 11,
    JMPA = 12,
    JMPR = 13;

assign opcode = I_aluop[4:1];
assign O_dataResult = int_result[15:0];

always @(negedge I_clk) begin
    if (I_en) begin
        O_shldBranch <= 1'b0;   // FIX: default assignment
        case (opcode)
            ADD:  int_result <= I_dataA + I_dataB;
            SUB:  int_result <= I_dataA - I_dataB;
            ORR:  int_result <= I_dataA | I_dataB;
            ANDD: int_result <= I_dataA & I_dataB;
            XORR: int_result <= I_dataA ^ I_dataB;
            NOTT: int_result <= ~I_dataA;
            LOAD: int_result <= {8'h00, I_imm};
            SHL:  int_result <= I_dataA << I_dataB[3:0];
            SHR:  int_result <= I_dataA >> I_dataB[3:0];
            JMPA: begin
                int_result <= I_imm;
                O_shldBranch <= 1'b1;
            end
            JMPR: begin
                int_result <= I_dataA;
                O_shldBranch <= I_dataB[0];
            end
            default: int_result <= 0;
        endcase
    end
end

endmodule
