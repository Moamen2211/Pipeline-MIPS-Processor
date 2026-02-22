`timescale 1ns / 1ps

module MIPS_TB;
    
reg         CLK;
reg         RST;

reg [1:0]   Forward_AE;
reg [1:0]   Forward_BE;

// Instantiate the Top Module
MIPS_TOP MIPS_inst
(
    .CLK(CLK),
    .RST(RST),
    .Forward_AE(2'b00),
    .Forward_BE(2'b00)
); 

initial 
begin
    $readmemh("simple_fibonacci.txt", MIPS_inst.Fetch.inst_mem.I_Mem);
end


initial
begin
    CLK = 1'b0;
end
always #5 CLK = ~CLK;

initial
begin
    RST = 0; 
    Forward_AE = 2'b00;
    Forward_BE = 2'b00;
    #10;
    RST = 1;
    
    #1800; 
    
    $stop;
end

endmodule