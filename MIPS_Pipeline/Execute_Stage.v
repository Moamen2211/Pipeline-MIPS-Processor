module Execute_Stage
(

 input wire        CLK,
 input wire        RST,

 input wire        Reg_Write_E, 
 input wire        Reg_Dst_E,   
 input wire        Alu_Src_E ,  
 input wire        Mem_To_Reg_E,
 input wire [2:0]  ALU_Cont_E  ,
 input wire        Jump_E     , 
 input wire        Branch_E   , 
 input wire        Mem_Write_E ,
  
 input wire [31:0] SignlmmE,
 input wire [31:0] PCPlus4E,
 input wire [4:0]  RsE  ,
 input wire [4:0]  RtE  ,
 input wire [4:0]  RdE  ,
 input wire [31:0] Rd_1_E  ,
 input wire [31:0] Rd_2_E  ,
 

 input wire [31:0] Result_W,
 input wire [1:0] Forward_AE,
 input wire [1:0] Forward_BE,
 
 
 output reg [4:0]  WriteReg_M,
 output reg [31:0] ALU_Out_M ,
 output reg        ZeroM,
 
 output reg        Reg_Write_M, 
 output reg        Mem_To_Reg_M,
 output reg        Mem_Write_M,
 output reg        Branch_M, 
 output reg        Jump_M,
 
 output reg [31:0] PC_Branch_M,
 output reg [31:0] Write_Data_M


);

////// ALU_Out ///////
wire [31:0] Result;
wire        Zero;

/////////////////////////// MUX_1_WriteRegE /////////////////////////////////////////
wire [4:0] WriteReg_E;

assign WriteReg_E = Reg_Dst_E ? RdE : RtE ;


/////////////////////////// MUX_2_ScrAE /////////////////////////////////////////
reg [31:0] SrcAE;

always @(*)
	begin
		SrcAE = 32'b0;
		
		case(Forward_AE)
		
		2'b00 : begin
				SrcAE = Rd_1_E;
				end	
				
		2'b01 : begin
				SrcAE = Result_W;
				end	

		2'b10 : begin
				SrcAE = ALU_Out_M;
				end	
		
		2'b11 : begin
				SrcAE = 32'b0;
				end	
		endcase		
	end


/////////////////////////// MUX_3_Write_Data_E /////////////////////////////////////////
reg [31:0] Write_Data_E;

always @(*)
	begin
		Write_Data_E = 32'b0;
		
		case(Forward_BE)
		
		2'b00 : begin
				Write_Data_E = Rd_2_E;
				end	
				
		2'b01 : begin
				Write_Data_E = Result_W;
				end	

		2'b10 : begin
				Write_Data_E = ALU_Out_M;
				end	
		
		2'b11 : begin
				Write_Data_E = 32'b0;
				end	
		endcase		
	end


/////////////////////////// MUX_4_SrcBE /////////////////////////////////////////

wire [31:0] SrcBE;
assign SrcBE = Alu_Src_E ?  SignlmmE : Write_Data_E;



///////////////////////////////    PC_Branch_E   //////////////////////////////////
wire [31:0] PC_Branch_E;

assign PC_Branch_E = ( ( PCPlus4E )  + (SignlmmE << 2) );



//////////////////////   ALU   /////////////////////////////////////////////////
 ALU alu_inst
(
 .SrcA(SrcAE),
 .SrcB(SrcBE),
 .ALU_Cont(ALU_Cont_E),
 .Zero(Zero),
 .Result(Result)

);



always @(posedge CLK , negedge RST)
    begin
		if (!RST)
			begin
			WriteReg_M    <= 5'b0;
			
			ALU_Out_M    <= 32'b0;
			ZeroM        <= 1'b0;
			
			Reg_Write_M   <= 1'b0;
			Mem_To_Reg_M  <= 1'b0;	
			Mem_Write_M   <= 1'b0;
			Branch_M      <= 1'b0;
			Jump_M        <= 1'b0;
			
            Write_Data_M  <= 32'b0;
			
			
            PC_Branch_M  <= 32'b0;
			
			end
		else
			begin			
			WriteReg_M    <= WriteReg_E;
			
			ALU_Out_M    <= Result;
			ZeroM        <= Zero;
			
			Reg_Write_M   <= Reg_Write_E;
			Mem_To_Reg_M  <= Mem_To_Reg_E;	
			Mem_Write_M   <= Mem_Write_E;
			Branch_M      <= Branch_E ;	
			Jump_M        <= Jump_E;
			
			Write_Data_M  <= Write_Data_E ;
			
			
			PC_Branch_M    <= PC_Branch_E;
			

			end 
	end




endmodule