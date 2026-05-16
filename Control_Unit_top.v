`include "ALU_decoder.v"
`include "main_decoder.v"

module Control_unit(ALUControl,PCSrc,op5,zero,func_7,func_3,ResultSrc,MemWrite,ALUSrc,ImmSrc,RegWrite,op_code);

input [6:0] op_code,func_7;
input [2:0]func_3;
input op5;
input zero;
output ResultSrc;
output MemWrite;
output ALUSrc;
output RegWrite;
output [1:0]ImmSrc;
output [2:0] ALUControl;
output PCSrc;


wire [1:0] ALU_opcode;


 ALU_decoder ALU_decoder(
    .ALUControl(ALUControl),
    .op5(op5),
    .func_7(func_7[5]),
    .func_3(func_3),
    .ALU_opcode(ALU_opcode)
    );

 main_decoder main_decoder(
    .ResultSrc(ResultSrc),
    .MemWrite(MemWrite),
    .ALUSrc(ALUSrc),
    .ImmSrc(ImmSrc),
    .RegWrite(RegWrite),
    .op_code(op_code),
    .ALU_opcode(ALU_opcode),
    .zero(zero),
    .PCSrc(PCSrc)
 );
 
endmodule