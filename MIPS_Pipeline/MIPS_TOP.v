module MIPS_TOP
(
    input wire         CLK, 
    input wire         RST,
    input wire [1:0]   Forward_AE,
    input wire [1:0]   Forward_BE
);

// --- Fetch to Decode Signals ---
wire [31:0] PCPlus4D, InstrD;

// --- Decode to Execute Signals ---
wire        Reg_Write_E, Reg_Dst_E, Alu_Src_E, Mem_To_Reg_E, Jump_E, Branch_E, Mem_Write_E;
wire [2:0]  ALU_Cont_E;
wire [31:0] SignlmmE, PCPlus4E, Rd_1_E, Rd_2_E;
wire [4:0]  RsE, RtE, RdE;

// --- Execute to Memory Signals ---
wire        Reg_Write_M, Mem_To_Reg_M, Mem_Write_M, Branch_M, Jump_M, ZeroM;
wire [31:0] ALU_Out_M, Write_Data_M, PCBranchM;
wire [4:0]  WriteReg_M;

// --- Memory to Write-Back Signals ---
wire        Reg_Write_W, Mem_To_Reg_W, Jump_W, PCSrcM;
wire [31:0] Read_Data_W, ALU_Out_W;
wire [4:0]  WriteReg_W;

// --- Write-Back Feedback Signals ---
wire        Reg_Write_WB, Jump_WB;
wire [31:0] Result_WB;
wire [4:0]  WriteReg_WB;

// Jump Address Calculation 
wire [31:0] PC_Jump = {PCPlus4D[31:28], InstrD[25:0], 2'b00};


// 1. FETCH STAGE
Featch_Stage Fetch
(
    .CLK      (CLK),
    .RST      (RST),
    .PCSrcM   (PCSrcM),
    .Jump_W   (Jump_WB),      // Feedback from WB stage
    .PCBranchM(PCBranchM),
    .PC_Jump  (PC_Jump),      // Calculated target from Decode/Fetch
    .PCPlus4D (PCPlus4D),
    .InstrD   (InstrD)
);

// 2. DECODE STAGE
Decode_Stage Decode
(
    .CLK          (CLK),          
    .RST          (RST),
    .InstrD       (InstrD),
    .Write_Reg_W  (WriteReg_WB),   // Feedback from Write-Back
    .Result_W     (Result_WB),     // Final result from Write-Back
    .Reg_Write_W  (Reg_Write_WB),  // Write enable from Write-Back
    .PCPlus4D     (PCPlus4D),
    
    .Reg_Write_E  (Reg_Write_E),
    .Reg_Dst_E    (Reg_Dst_E),
    .Alu_Src_E    (Alu_Src_E),
    .Mem_To_Reg_E (Mem_To_Reg_E),
    .ALU_Cont_E   (ALU_Cont_E),
    .Jump_E       (Jump_E),
    .Branch_E     (Branch_E),
    .Mem_Write_E  (Mem_Write_E),
    .SignlmmE     (SignlmmE),
    .PCPlus4E     (PCPlus4E),
    .RsE          (RsE),
    .RtE          (RtE),
    .RdE          (RdE),
    .Rd_1_E       (Rd_1_E),
    .Rd_2_E       (Rd_2_E)
);   

// 3. EXECUTE STAGE
Execute_Stage Execute
( 
    .CLK          (CLK),
    .RST          (RST),
    .Reg_Write_E  (Reg_Write_E),
    .Reg_Dst_E    (Reg_Dst_E),
    .Alu_Src_E    (Alu_Src_E),
    .Mem_To_Reg_E (Mem_To_Reg_E),
    .ALU_Cont_E   (ALU_Cont_E),
    .Jump_E       (Jump_E),
    .Branch_E     (Branch_E),
    .Mem_Write_E  (Mem_Write_E),
    .SignlmmE     (SignlmmE),
    .PCPlus4E     (PCPlus4E),
    .RsE          (RsE),
    .RtE          (RtE),
    .RdE          (RdE),
    .Rd_1_E       (Rd_1_E),
    .Rd_2_E       (Rd_2_E),
    .Result_W     (Result_WB),     // From Write-Back for Forwarding
    .Forward_AE   (Forward_AE),
    .Forward_BE   (Forward_BE),
    
    .WriteReg_M   (WriteReg_M),
    .ALU_Out_M    (ALU_Out_M),
    .ZeroM        (ZeroM),
    .Reg_Write_M  (Reg_Write_M),
    .Mem_To_Reg_M (Mem_To_Reg_M),
    .Mem_Write_M  (Mem_Write_M),
    .Branch_M     (Branch_M),
    .Jump_M       (Jump_M),
    .PC_Branch_M  (PCBranchM),
    .Write_Data_M (Write_Data_M)
);

// 4. MEMORY STAGE
Memory_Stage Memory
(
    .CLK          (CLK),
    .RST          (RST),
    .WriteReg_M   (WriteReg_M),
    .ALU_Out_M    (ALU_Out_M),
    .ZeroM        (ZeroM),
    .Reg_Write_M  (Reg_Write_M),
    .Mem_To_Reg_M (Mem_To_Reg_M),
    .Mem_Write_M  (Mem_Write_M),
    .Branch_M     (Branch_M),
    .Jump_M       (Jump_M),
    .Write_Data_M (Write_Data_M),
    
    .Read_Data_W  (Read_Data_W),
    .ALU_Out_W    (ALU_Out_W),
    .Reg_Write_W  (Reg_Write_W),
    .Mem_To_Reg_W (Mem_To_Reg_W),
    .WriteReg_W   (WriteReg_W),
    .PCSrcM       (PCSrcM),
    .Jump_W       (Jump_W)
);

// 5. WRITE-BACK STAGE
Write_Back_Stage Write_Back
( 
    .Read_Data_W  (Read_Data_W),
    .ALU_Out_W    (ALU_Out_W),
    .Reg_Write_W  (Reg_Write_W),
    .Mem_To_Reg_W (Mem_To_Reg_W),
    .WriteReg_W   (WriteReg_W),
    .Jump_W       (Jump_W),
    
    .Result_WB    (Result_WB),
    .WriteReg_WB  (WriteReg_WB),
    .Reg_Write_WB (Reg_Write_WB),
    .Jump_WB      (Jump_WB)
);
 
endmodule