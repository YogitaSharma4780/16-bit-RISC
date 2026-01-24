`timescale 1ns / 1ps

module reg_file(
    input I_clk,
    input I_en,
    input I_we,
    input [2:0] I_selA,
    input [2:0] I_selB,
    input [2:0] I_selD,
    input [15:0] I_dataD,
    output [15:0] O_dataA,
    output [15:0] O_dataB
);

reg [15:0] regbank [0:7];

assign O_dataA = regbank[I_selA];
assign O_dataB = regbank[I_selB];

always @(posedge I_clk) begin
    if (I_en && I_we)
        regbank[I_selD] <= I_dataD;
end

endmodule
