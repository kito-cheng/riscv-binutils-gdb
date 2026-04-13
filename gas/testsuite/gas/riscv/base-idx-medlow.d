#as: -march=rv64gc_zba
#source: base-idx-medlow.s
#objdump: -dr

.*:[ 	]+file format .*


Disassembly of section .text:

0+ <\.text>:
[ 	]+[0-9a-f]+:[ 	]+000005b7[ 	]+lui[ 	]+a1,0x0
[ 	]+[0-9a-f]+: R_RISCV_HI20[ 	]+sym
[ 	]+[0-9a-f]+: R_RISCV_RELAX[ 	]+\*ABS\*
[ 	]+[0-9a-f]+:[ 	]+00b50633[ 	]+add[ 	]+a2,a0,a1
[ 	]+[0-9a-f]+: R_RISCV_BASE_IDX_ADD[ 	]+sym
[ 	]+[0-9a-f]+: R_RISCV_RELAX[ 	]+\*ABS\*
[ 	]+[0-9a-f]+:[ 	]+20b52633[ 	]+sh1add[ 	]+a2,a0,a1
[ 	]+[0-9a-f]+: R_RISCV_BASE_IDX_ADD[ 	]+sym
[ 	]+[0-9a-f]+: R_RISCV_RELAX[ 	]+\*ABS\*
[ 	]+[0-9a-f]+:[ 	]+00064683[ 	]+lbu[ 	]+a3,0\(a2\)
[ 	]+[0-9a-f]+: R_RISCV_BASE_IDX_LO12_I[ 	]+sym
[ 	]+[0-9a-f]+: R_RISCV_RELAX[ 	]+\*ABS\*
[ 	]+[0-9a-f]+:[ 	]+00d60023[ 	]+sb[ 	]+a3,0\(a2\)
[ 	]+[0-9a-f]+: R_RISCV_BASE_IDX_LO12_S[ 	]+sym
[ 	]+[0-9a-f]+: R_RISCV_RELAX[ 	]+\*ABS\*
