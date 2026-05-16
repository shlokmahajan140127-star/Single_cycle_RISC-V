`include "Registerfile.v"
`include "PC_counter.v"
`include "instruction_memory.v"
`include "Sign_Extend.v"
`include "ALU.v"
`include "Control_Unit_top.v"
`include "Data_memory.v"
`include "PC_Adder.v"
`include "mux.v"

module Single_Cycle_Top(clk,rst);
input clk;
input rst;

 wire[31:0] PC_top;
 wire[31:0] RD_instr;
 wire[31:0] RD1_top;
 wire[31:0] Imm_ext_top;
 wire[2:0] ALUControl_top;
 wire[31:0] ALU_result;
 wire[31:0] Read_data;
 wire[31:0] PC_plus_4;
 wire[31:0] RD2_top;
 wire[31:0] Result;
 wire RegWrite;
 wire [1:0]ImmSrc;
 wire ALUSrc;
 wire ResultSrc;
 wire MemWrite;
 wire [31:0] Src_B;
 


   PC_counter PC_counter(
      .clk(clk),
      .rst(rst),
      .PC_next(PC_plus_4),
      .PC(PC_top)

   );
   
   PC_Adder PC_Adder(
      .a(PC_top),
      .b(32'd4),
      .c(PC_plus_4)
   );


   instruction_memory Instruction_memory(
    .rst(rst),
    .A(PC_top),
    .RD(RD_instr)
   );


   register_file register_file(
    .rst(rst),
    .clk(clk),
    .A1(RD_instr[19:15]),
    .A2(RD_instr[24:20]),
    .A3(RD_instr[11:7]),
    .WD3(Result),
    .WE3(RegWrite),
    .RD1(RD1_top),
    .RD2(RD2_top)
   );


   Sign_Extend Sign_Extend(
   .In (RD_instr),
   .ImmSrc(ImmSrc[0]),
   .Imm_Ext(Imm_ext_top)
   );


   ALU ALU(
    .A(RD1_top),
    .B(Src_B),
    .ALUControl(ALUControl_top),
    .Result(ALU_result),
    .zero(),
    .Negative(),
    .carry(),
    .Overflow()
   );

   Control_unit Control_Unit(
    .ALUControl(ALUControl_top),
    .PCSrc(),
    .op5(),
    .zero(),
    .func_7(),
    .func_3(RD_instr[14:12]),
    .ResultSrc(ResultSrc),
    .MemWrite(MemWrite),
    .ALUSrc( ALUSrc),
    .ImmSrc(ImmSrc),
    .RegWrite(RegWrite),
    .op_code(RD_instr[6:0])
   );
   
   Data_Memory Data_Memory(
    .clk(clk),
    .rst(rst),
    .A(ALU_result),
    .WD(RD2_top),
    .WE(MemWrite),
    .RD(Read_data)
    );
    
   Mux Mux_Register_to_ALU(
   .a(RD2_top),
   .b(Imm_ext_top),
   .c(Src_B),
   .s(ALUSrc)
   );

   Mux Mux_DataMemory_Register(
   .a(ALU_result),
   .b(Read_data),
   .c(Result),
   .s(ResultSrc)
   );

endmodule