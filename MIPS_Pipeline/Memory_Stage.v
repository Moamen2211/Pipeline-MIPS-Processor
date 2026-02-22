module Memory_Stage
(

 input wire        CLK,
 input wire        RST,

 input wire [4:0]  WriteReg_M,
 input wire [31:0] ALU_Out_M ,
 input wire        ZeroM,

 input wire        Reg_Write_M, 
 input wire        Mem_To_Reg_M,
 input wire        Mem_Write_M,
 input wire        Branch_M, 
 input wire        Jump_M,

 input wire [31:0] Write_Data_M,
 
 

 output reg [31:0] Read_Data_W,
 output reg [31:0] ALU_Out_W,
 output reg        Reg_Write_W,
 output reg        Mem_To_Reg_W,
 output reg [4:0]  WriteReg_W,
 
 output wire        PCSrcM,
 output reg        Jump_W

);


assign PCSrcM = (Branch_M  &  ZeroM ) | Jump_M;





wire [31:0] Read_Data_M;

 Data_Memory  Memory_inst
(
 .CLK(CLK),
 .RST(RST),
 .WE (Mem_Write_M),
 .A  (ALU_Out_M),
 .WD (Write_Data_M),

 .RD (Read_Data_M)

);  



always @(posedge CLK , negedge RST)
    begin
		if (!RST)
			begin
			
			Read_Data_W    <= 32'b0;
			Reg_Write_W    <= 1'b0;
			Mem_To_Reg_W   <= 1'b0;
			ALU_Out_W      <= 32'b0;
			WriteReg_W     <= 5'b0;
			Jump_W         <= 1'b0;

			
			end
		else
			begin
			
			Read_Data_W  <= Read_Data_M;
			Reg_Write_W  <=  Reg_Write_M;
			Mem_To_Reg_W <= Mem_To_Reg_M;
			ALU_Out_W    <= ALU_Out_M;
			WriteReg_W   <= WriteReg_M;	
			Jump_W       <= Jump_M;
			
	
			end 
	end

endmodule