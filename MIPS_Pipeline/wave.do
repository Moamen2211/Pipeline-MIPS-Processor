onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -expand -group Featch /MIPS_TB/MIPS_inst/Fetch/CLK
add wave -noupdate -expand -group Featch /MIPS_TB/MIPS_inst/Fetch/RST
add wave -noupdate -expand -group Featch /MIPS_TB/MIPS_inst/Fetch/PCSrcM
add wave -noupdate -expand -group Featch /MIPS_TB/MIPS_inst/Fetch/Jump_W
add wave -noupdate -expand -group Featch -radix hexadecimal /MIPS_TB/MIPS_inst/Fetch/PCBranchM
add wave -noupdate -expand -group Featch -radix hexadecimal /MIPS_TB/MIPS_inst/Fetch/PC_Jump
add wave -noupdate -expand -group Featch -radix hexadecimal /MIPS_TB/MIPS_inst/Fetch/PCPlus4D
add wave -noupdate -expand -group Featch -radix hexadecimal /MIPS_TB/MIPS_inst/Fetch/InstrD
add wave -noupdate -expand -group Featch -radix hexadecimal /MIPS_TB/MIPS_inst/Fetch/PC
add wave -noupdate -expand -group Featch -radix hexadecimal /MIPS_TB/MIPS_inst/Fetch/PCPLus4F
add wave -noupdate -expand -group Featch -radix hexadecimal /MIPS_TB/MIPS_inst/Fetch/Instrd
add wave -noupdate -expand -group Featch -radix hexadecimal /MIPS_TB/MIPS_inst/Fetch/PCF
add wave -noupdate -expand -group Decode -radix hexadecimal /MIPS_TB/MIPS_inst/Decode/InstrD
add wave -noupdate -expand -group Decode /MIPS_TB/MIPS_inst/Decode/Write_Reg_W
add wave -noupdate -expand -group Decode -radix unsigned /MIPS_TB/MIPS_inst/Decode/Result_W
add wave -noupdate -expand -group Decode -radix hexadecimal /MIPS_TB/MIPS_inst/Decode/PCPlus4D
add wave -noupdate -expand -group Decode /MIPS_TB/MIPS_inst/Decode/Reg_Write_W
add wave -noupdate -expand -group Decode /MIPS_TB/MIPS_inst/Decode/Reg_Write_E
add wave -noupdate -expand -group Decode /MIPS_TB/MIPS_inst/Decode/Reg_Dst_E
add wave -noupdate -expand -group Decode /MIPS_TB/MIPS_inst/Decode/Alu_Src_E
add wave -noupdate -expand -group Decode /MIPS_TB/MIPS_inst/Decode/Mem_To_Reg_E
add wave -noupdate -expand -group Decode /MIPS_TB/MIPS_inst/Decode/ALU_Cont_E
add wave -noupdate -expand -group Decode /MIPS_TB/MIPS_inst/Decode/Jump_E
add wave -noupdate -expand -group Decode /MIPS_TB/MIPS_inst/Decode/Branch_E
add wave -noupdate -expand -group Decode /MIPS_TB/MIPS_inst/Decode/Mem_Write_E
add wave -noupdate -expand -group Decode -radix hexadecimal /MIPS_TB/MIPS_inst/Decode/SignlmmE
add wave -noupdate -expand -group Decode -radix hexadecimal /MIPS_TB/MIPS_inst/Decode/PCPlus4E
add wave -noupdate -expand -group Decode /MIPS_TB/MIPS_inst/Decode/RsE
add wave -noupdate -expand -group Decode /MIPS_TB/MIPS_inst/Decode/RtE
add wave -noupdate -expand -group Decode /MIPS_TB/MIPS_inst/Decode/RdE
add wave -noupdate -expand -group Decode -radix unsigned /MIPS_TB/MIPS_inst/Decode/Rd_1_E
add wave -noupdate -expand -group Decode -radix unsigned /MIPS_TB/MIPS_inst/Decode/Rd_2_E
add wave -noupdate -expand -group Decode /MIPS_TB/MIPS_inst/Decode/Reg_Write_D
add wave -noupdate -expand -group Decode /MIPS_TB/MIPS_inst/Decode/Reg_Dst_D
add wave -noupdate -expand -group Decode /MIPS_TB/MIPS_inst/Decode/Alu_Src_D
add wave -noupdate -expand -group Decode /MIPS_TB/MIPS_inst/Decode/Mem_To_Reg_D
add wave -noupdate -expand -group Decode /MIPS_TB/MIPS_inst/Decode/ALU_Cont_D
add wave -noupdate -expand -group Decode /MIPS_TB/MIPS_inst/Decode/Jump_D
add wave -noupdate -expand -group Decode /MIPS_TB/MIPS_inst/Decode/Branch_D
add wave -noupdate -expand -group Decode /MIPS_TB/MIPS_inst/Decode/Mem_Write_D
add wave -noupdate -expand -group Decode -radix unsigned /MIPS_TB/MIPS_inst/Decode/Rd_1_D
add wave -noupdate -expand -group Decode -radix unsigned /MIPS_TB/MIPS_inst/Decode/Rd_2_D
add wave -noupdate -expand -group Decode /MIPS_TB/MIPS_inst/Decode/RsD
add wave -noupdate -expand -group Decode /MIPS_TB/MIPS_inst/Decode/RtD
add wave -noupdate -expand -group Decode /MIPS_TB/MIPS_inst/Decode/RdD
add wave -noupdate -expand -group Decode -radix hexadecimal /MIPS_TB/MIPS_inst/Decode/SignlmmD
add wave -noupdate -expand -group Execute /MIPS_TB/MIPS_inst/Execute/Reg_Write_E
add wave -noupdate -expand -group Execute /MIPS_TB/MIPS_inst/Execute/Reg_Dst_E
add wave -noupdate -expand -group Execute /MIPS_TB/MIPS_inst/Execute/Alu_Src_E
add wave -noupdate -expand -group Execute /MIPS_TB/MIPS_inst/Execute/Mem_To_Reg_E
add wave -noupdate -expand -group Execute /MIPS_TB/MIPS_inst/Execute/ALU_Cont_E
add wave -noupdate -expand -group Execute /MIPS_TB/MIPS_inst/Execute/Jump_E
add wave -noupdate -expand -group Execute /MIPS_TB/MIPS_inst/Execute/Branch_E
add wave -noupdate -expand -group Execute /MIPS_TB/MIPS_inst/Execute/Mem_Write_E
add wave -noupdate -expand -group Execute -radix hexadecimal /MIPS_TB/MIPS_inst/Execute/SignlmmE
add wave -noupdate -expand -group Execute -radix hexadecimal /MIPS_TB/MIPS_inst/Execute/PCPlus4E
add wave -noupdate -expand -group Execute -radix unsigned /MIPS_TB/MIPS_inst/Execute/RsE
add wave -noupdate -expand -group Execute -radix unsigned /MIPS_TB/MIPS_inst/Execute/RtE
add wave -noupdate -expand -group Execute /MIPS_TB/MIPS_inst/Execute/RdE
add wave -noupdate -expand -group Execute -radix unsigned /MIPS_TB/MIPS_inst/Execute/Rd_1_E
add wave -noupdate -expand -group Execute -radix unsigned /MIPS_TB/MIPS_inst/Execute/Rd_2_E
add wave -noupdate -expand -group Execute -radix unsigned /MIPS_TB/MIPS_inst/Execute/Result_W
add wave -noupdate -expand -group Execute /MIPS_TB/MIPS_inst/Execute/Forward_AE
add wave -noupdate -expand -group Execute /MIPS_TB/MIPS_inst/Execute/Forward_BE
add wave -noupdate -expand -group Execute /MIPS_TB/MIPS_inst/Execute/WriteReg_M
add wave -noupdate -expand -group Execute -radix unsigned /MIPS_TB/MIPS_inst/Execute/ALU_Out_M
add wave -noupdate -expand -group Execute /MIPS_TB/MIPS_inst/Execute/ZeroM
add wave -noupdate -expand -group Execute /MIPS_TB/MIPS_inst/Execute/Reg_Write_M
add wave -noupdate -expand -group Execute /MIPS_TB/MIPS_inst/Execute/Mem_To_Reg_M
add wave -noupdate -expand -group Execute /MIPS_TB/MIPS_inst/Execute/Mem_Write_M
add wave -noupdate -expand -group Execute /MIPS_TB/MIPS_inst/Execute/Branch_M
add wave -noupdate -expand -group Execute /MIPS_TB/MIPS_inst/Execute/Jump_M
add wave -noupdate -expand -group Execute -radix hexadecimal /MIPS_TB/MIPS_inst/Execute/PC_Branch_M
add wave -noupdate -expand -group Execute -radix hexadecimal /MIPS_TB/MIPS_inst/Execute/Write_Data_M
add wave -noupdate -expand -group Execute -radix hexadecimal /MIPS_TB/MIPS_inst/Execute/Result
add wave -noupdate -expand -group Execute /MIPS_TB/MIPS_inst/Execute/Zero
add wave -noupdate -expand -group Execute /MIPS_TB/MIPS_inst/Execute/WriteReg_E
add wave -noupdate -expand -group Execute -radix hexadecimal /MIPS_TB/MIPS_inst/Execute/SrcAE
add wave -noupdate -expand -group Execute -radix hexadecimal /MIPS_TB/MIPS_inst/Execute/Write_Data_E
add wave -noupdate -expand -group Execute -radix hexadecimal /MIPS_TB/MIPS_inst/Execute/SrcBE
add wave -noupdate -expand -group Execute -radix hexadecimal /MIPS_TB/MIPS_inst/Execute/PC_Branch_E
add wave -noupdate -expand -group Memory /MIPS_TB/MIPS_inst/Memory/WriteReg_M
add wave -noupdate -expand -group Memory -radix hexadecimal /MIPS_TB/MIPS_inst/Memory/ALU_Out_M
add wave -noupdate -expand -group Memory /MIPS_TB/MIPS_inst/Memory/ZeroM
add wave -noupdate -expand -group Memory /MIPS_TB/MIPS_inst/Memory/Reg_Write_M
add wave -noupdate -expand -group Memory /MIPS_TB/MIPS_inst/Memory/Mem_To_Reg_M
add wave -noupdate -expand -group Memory /MIPS_TB/MIPS_inst/Memory/Mem_Write_M
add wave -noupdate -expand -group Memory /MIPS_TB/MIPS_inst/Memory/Branch_M
add wave -noupdate -expand -group Memory /MIPS_TB/MIPS_inst/Memory/Jump_M
add wave -noupdate -expand -group Memory -radix hexadecimal /MIPS_TB/MIPS_inst/Memory/Write_Data_M
add wave -noupdate -expand -group Memory -radix hexadecimal /MIPS_TB/MIPS_inst/Memory/Read_Data_W
add wave -noupdate -expand -group Memory -radix hexadecimal /MIPS_TB/MIPS_inst/Memory/ALU_Out_W
add wave -noupdate -expand -group Memory /MIPS_TB/MIPS_inst/Memory/Reg_Write_W
add wave -noupdate -expand -group Memory /MIPS_TB/MIPS_inst/Memory/Mem_To_Reg_W
add wave -noupdate -expand -group Memory /MIPS_TB/MIPS_inst/Memory/WriteReg_W
add wave -noupdate -expand -group Memory /MIPS_TB/MIPS_inst/Memory/PCSrcM
add wave -noupdate -expand -group Memory /MIPS_TB/MIPS_inst/Memory/Jump_W
add wave -noupdate -expand -group Memory -radix hexadecimal /MIPS_TB/MIPS_inst/Memory/Read_Data_M
add wave -noupdate -expand -group Write_Back -radix hexadecimal /MIPS_TB/MIPS_inst/Write_Back/Read_Data_W
add wave -noupdate -expand -group Write_Back -radix hexadecimal /MIPS_TB/MIPS_inst/Write_Back/ALU_Out_W
add wave -noupdate -expand -group Write_Back /MIPS_TB/MIPS_inst/Write_Back/Reg_Write_W
add wave -noupdate -expand -group Write_Back /MIPS_TB/MIPS_inst/Write_Back/Mem_To_Reg_W
add wave -noupdate -expand -group Write_Back /MIPS_TB/MIPS_inst/Write_Back/WriteReg_W
add wave -noupdate -expand -group Write_Back /MIPS_TB/MIPS_inst/Write_Back/Jump_W
add wave -noupdate -expand -group Write_Back -radix hexadecimal /MIPS_TB/MIPS_inst/Write_Back/Result_WB
add wave -noupdate -expand -group Write_Back /MIPS_TB/MIPS_inst/Write_Back/Reg_Write_WB
add wave -noupdate -expand -group Write_Back /MIPS_TB/MIPS_inst/Write_Back/Jump_WB
add wave -noupdate -expand -group Write_Back /MIPS_TB/MIPS_inst/Write_Back/WriteReg_WB
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {485000 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 150
configure wave -valuecolwidth 82
configure wave -justifyvalue left
configure wave -signalnamewidth 1
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 0
configure wave -timelineunits ns
update
WaveRestoreZoom {0 ps} {475128 ps}
