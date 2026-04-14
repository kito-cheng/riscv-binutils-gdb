#source: base-idx-relax.s
#as: -march=rv64i_zba -mabi=lp64 --defsym __medany__=1
#ld: -Tbase-idx-relax-far.ld -melf64lriscv --relax
#objdump: -d -Mno-aliases

.*:[ 	]+file format .*


Disassembly of section .text:

0+10000 <_start>:
[ 	]+[0-9a-f]+:[ 	]+000f0597[ 	]+auipc[ 	]+a1,0xf0
[ 	]+[0-9a-f]+:[ 	]+00b50633[ 	]+add[ 	]+a2,a0,a1
[ 	]+[0-9a-f]+:[ 	]+ff864683[ 	]+lbu[ 	]+a3,-8\(a2\)
[ 	]+[0-9a-f]+:[ 	]+fed60a23[ 	]+sb[ 	]+a3,-12\(a2\)
