`timescale 1ns / 1ps

module main_tb;

reg clk;
reg reset;

wire [2:0] selA, selB, selD;
wire [15:0] dataA, dataB, dataD;
wire [4:0] aluop;
wire [15:0] imm;
wire [15:0] ram_data;
wire [15:0] pcO;
wire shldBranch;
wire enfetch, endec, enrgrd, enalu, enrgwr, enmem;
wire regwe;
wire [1:0] opcode;

initial begin
    clk = 0;
    reset = 1;
    #20 reset = 0;
end

always #5 clk = ~clk;

assign opcode = reset ? 2'b11 :
               (shldBranch ? 2'b10 :
               (enmem ? 2'b01 : 2'b00));

reg_file RF(clk, enrgrd, enrgwr | regwe, selA, selB, selD, dataD, dataA, dataB);
inst_dec ID(clk, endec, ram_data, aluop, selA, selB, selD, imm, regwe);
alu ALU(clk, enalu, aluop, dataA, dataB, imm[7:0], dataD, shldBranch);
ctrl_unit CU(clk, reset, enfetch, endec, enrgrd, enalu, enrgwr, enmem);
pc_unit PC(clk, opcode, dataD, pcO);
fake_ram RAM(clk, 1'b0, pcO, 16'b0, ram_data);

endmodule
