#source: base-idx-relax.s
#as: -march=rv64i_zba -mabi=lp64 --defsym __medlow__=1
#ld: -Tbase-idx-relax-near.ld -melf64lriscv --relax
#objdump: -d -Mno-aliases

.*:[ 	]+file format .*


Disassembly of section .text:

0+10000 <_start>:
[ 	]+[0-9a-f]+:[ 	]+00350633[ 	]+add[ 	]+a2,a0,gp
[ 	]+[0-9a-f]+:[ 	]+20352633[ 	]+sh1add[ 	]+a2,a0,gp
[ 	]+[0-9a-f]+:[ 	]+10064683[ 	]+lbu[ 	]+a3,256\(a2\)
[ 	]+[0-9a-f]+:[ 	]+10d60023[ 	]+sb[ 	]+a3,256\(a2\)
