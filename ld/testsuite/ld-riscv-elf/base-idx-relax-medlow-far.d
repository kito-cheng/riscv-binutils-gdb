#source: base-idx-relax.s
#as: -march=rv64i_zba -mabi=lp64 --defsym __medlow__=1
#ld: -Tbase-idx-relax-far.ld -melf64lriscv --relax
#objdump: -d -Mno-aliases

.*:[ 	]+file format .*


Disassembly of section .text:

0+10000 <_start>:
[ 	]+[0-9a-f]+:[ 	]+001005b7[ 	]+lui[ 	]+a1,0x100
[ 	]+[0-9a-f]+:[ 	]+00b50633[ 	]+add[ 	]+a2,a0,a1
[ 	]+[0-9a-f]+:[ 	]+20b52633[ 	]+sh1add[ 	]+a2,a0,a1
[ 	]+[0-9a-f]+:[ 	]+00064683[ 	]+lbu[ 	]+a3,0\(a2\)
[ 	]+[0-9a-f]+:[ 	]+00d60023[ 	]+sb[ 	]+a3,0\(a2\)
