module Write_Back_Stage
(


 input wire  [31:0] Read_Data_W,
 input wire  [31:0] ALU_Out_W,
 input wire         Reg_Write_W,
 input wire         Mem_To_Reg_W,
 input wire  [4:0]  WriteReg_W,
 input wire         Jump_W,
 
 output wire [31:0] Result_WB,
 output wire [4:0]  WriteReg_WB,
 output wire        Reg_Write_WB,
 output wire        Jump_WB

);


/////////////////////////// MUX_Result_W /////////////////////////////////////////

assign Result_WB = Mem_To_Reg_W ? Read_Data_W : ALU_Out_W ;

assign WriteReg_WB  = WriteReg_W;
assign Reg_Write_WB = Reg_Write_W;
assign Jump_WB      = Jump_W;

endmodule