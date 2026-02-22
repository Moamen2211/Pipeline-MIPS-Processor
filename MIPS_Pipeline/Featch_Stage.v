module Featch_Stage 
(
    input wire        CLK,
    input wire        RST,
    input wire        PCSrcM,
    input wire        Jump_W,     
    input wire [31:0] PCBranchM,
    input wire [31:0] PC_Jump,    

    output reg [31:0] PCPlus4D,
    output reg [31:0] InstrD
);

wire [31:0] PC, PCPLus4F;
wire [31:0] Instrd;
reg [31:0]  PCF;

assign PC = (!RST) ? 32'b0 : (Jump_W ? PC_Jump : (PCSrcM ? PCBranchM : PCPLus4F));

assign PCPLus4F = PCF + 4;

Instruction_Memory inst_mem
(
  .A(PCF),
  .RD(Instrd)
);

always @(posedge CLK , negedge RST)
    begin
        if(!RST)
            begin
                PCF      <= 32'b0;
                PCPlus4D <= 32'b0; 
                InstrD   <= 32'b0; 
            end
        else    
            begin
                PCF      <= PC;
                PCPlus4D <= PCPLus4F; 
                InstrD   <= Instrd; 
            end
    end

 endmodule