#as: -march=rv64gc_zba
#source: base-idx-pcrel.s
#objdump: -dr

.*:[ 	]+file format .*


Disassembly of section .text:

0+ <.L1>:
[ 	]+[0-9a-f]+:[ 	]+00000597[ 	]+auipc[ 	]+a1,0x0
[ 	]+[0-9a-f]+: R_RISCV_PCREL_HI20[ 	]+sym
[ 	]+[0-9a-f]+: R_RISCV_RELAX[ 	]+\*ABS\*
[ 	]+[0-9a-f]+:[ 	]+00b50633[ 	]+add[ 	]+a2,a0,a1
[ 	]+[0-9a-f]+: R_RISCV_PCREL_BASE_IDX_ADD[ 	]+\.L1
[ 	]+[0-9a-f]+: R_RISCV_RELAX[ 	]+\*ABS\*
[ 	]+[0-9a-f]+:[ 	]+00064683[ 	]+lbu[ 	]+a3,0\(a2\)
[ 	]+[0-9a-f]+: R_RISCV_PCREL_BASE_IDX_LO12_I[ 	]+\.L1
[ 	]+[0-9a-f]+: R_RISCV_RELAX[ 	]+\*ABS\*
[ 	]+[0-9a-f]+:[ 	]+00d60023[ 	]+sb[ 	]+a3,0\(a2\)
[ 	]+[0-9a-f]+: R_RISCV_PCREL_BASE_IDX_LO12_S[ 	]+\.L1
[ 	]+[0-9a-f]+: R_RISCV_RELAX[ 	]+\*ABS\*
