module Decode_Stage 
(
    input wire         CLK,
    input wire         RST,
    input wire [31:0]  InstrD,
    input wire [4:0]   Write_Reg_W,
    input wire [31:0]  Result_W,
    input wire [31:0]  PCPlus4D,
    input wire         Reg_Write_W,

    output reg         Reg_Write_E, 
    output reg         Reg_Dst_E,   
    output reg         Alu_Src_E,  
    output reg         Mem_To_Reg_E,
    output reg [2:0]   ALU_Cont_E,
    output reg         Jump_E, 
    output reg         Branch_E, 
    output reg         Mem_Write_E,
    output reg [31:0]  SignlmmE,
    output reg [31:0]  PCPlus4E,
    output reg [4:0]   RsE,
    output reg [4:0]   RtE,
    output reg [4:0]   RdE,
    output reg [31:0]  Rd_1_E,
    output reg [31:0]  Rd_2_E  
);

    // Internal Wires
    wire        Reg_Write_D, Reg_Dst_D, Alu_Src_D, Mem_To_Reg_D;
    wire [2:0]  ALU_Cont_D; 
    wire        Jump_D, Branch_D, Mem_Write_D;
    wire [31:0] Rd_1_D, Rd_2_D;
    wire [4:0]  RsD, RtD, RdD;
    wire [31:0] SignlmmD;

    // Instruction Splitting
    assign RsD = InstrD[25:21];
    assign RtD = InstrD[20:16];
    assign RdD = InstrD[15:11];

    // Sign Extension
    assign SignlmmD = {{16{InstrD[15]}}, InstrD[15:0]};

    // Pipeline Register (Decode to Execute)
    always @(posedge CLK or negedge RST) begin
        if (!RST) begin
            Reg_Write_E  <= 1'b0;
            Reg_Dst_E    <= 1'b0;
            Alu_Src_E    <= 1'b0;
            Mem_To_Reg_E <= 1'b0;
            ALU_Cont_E   <= 3'b0;
            Jump_E       <= 1'b0;
            Branch_E     <= 1'b0;
            Mem_Write_E  <= 1'b0;
            SignlmmE     <= 32'b0;
            PCPlus4E     <= 32'b0;
            RsE          <= 5'b0;
            RtE          <= 5'b0;
            RdE          <= 5'b0;
            Rd_1_E       <= 32'b0;
            Rd_2_E       <= 32'b0;
        end else begin         
            Reg_Write_E  <= Reg_Write_D;
            Reg_Dst_E    <= Reg_Dst_D;
            Alu_Src_E    <= Alu_Src_D;
            Mem_To_Reg_E <= Mem_To_Reg_D;
            ALU_Cont_E   <= ALU_Cont_D;
            Jump_E       <= Jump_D;
            Branch_E     <= Branch_D;
            Mem_Write_E  <= Mem_Write_D;
            SignlmmE     <= SignlmmD;
            PCPlus4E     <= PCPlus4D;
            RsE          <= RsD;
            RtE          <= RtD;
            RdE          <= RdD;
            Rd_1_E       <= Rd_1_D;
            Rd_2_E       <= Rd_2_D;
        end 
    end

    // Register File Instance
    Reg_File Reg_file_inist
	(
        .CLK         (CLK),
        .RST         (RST),
        .A_1         (RsD),
        .A_2         (RtD),
        .A_3 (Write_Reg_W),
        .WD_3   (Result_W),
        .WE_3(Reg_Write_W),
        .RD_1     (Rd_1_D),
        .RD_2     (Rd_2_D)
    );

    // Controller Instance
    Controller Contr_inst 
	(
        .OP_Code(InstrD[31:26]),
        .FUNC(InstrD[5:0]),
        .Reg_Write_D(Reg_Write_D),
        .Reg_Dst_D(Reg_Dst_D),
        .Alu_Src_D(Alu_Src_D),
        .Mem_To_Reg_D(Mem_To_Reg_D),
        .ALU_Cont_D(ALU_Cont_D),
        .Jump_D(Jump_D),
        .Branch_D(Branch_D),
        .Mem_Write_D(Mem_Write_D)
    );

endmodule