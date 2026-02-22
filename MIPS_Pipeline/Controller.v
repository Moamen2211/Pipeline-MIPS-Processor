module Controller
(

 input wire [5:0] OP_Code,
 input wire [5:0] FUNC,

 output wire      Reg_Write_D,
 output wire      Reg_Dst_D,
 output wire      Alu_Src_D,
 output wire      Mem_To_Reg_D,
 output wire [2:0]ALU_Cont_D,
 output wire      Jump_D,
 output wire      Branch_D,
 output wire      Mem_Write_D


);


 wire [1:0] ALU_OP;


ALU_Decoder alu_decoder
(
 .ALU_OP  (ALU_OP),
 .FUNC    (FUNC),
 .ALU_Cont(ALU_Cont_D)
  
);



Main_Decoder main_decoder
(
  .OP_Code   (OP_Code     ),
  .Reg_Write (Reg_Write_D ),
  .Reg_Dst   (Reg_Dst_D   ),
  .Alu_Src   (Alu_Src_D   ),
  .Branch    (Branch_D    ),
  .Mem_Write (Mem_Write_D ),
  .Mem_To_Reg(Mem_To_Reg_D),
  .ALU_OP    (ALU_OP      ),
  .Jump      (Jump_D      )
);



endmodule