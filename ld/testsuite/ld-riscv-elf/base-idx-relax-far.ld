/* Data symbols reachable by lui/auipc+addi but far from __global_pointer$,
   so BASE_IDX gp-relaxation cannot fire.  The original instruction sequence
   is preserved.  */

ENTRY(_start)
MEMORY
{
	rom (rx)  : ORIGIN = 0x10000, LENGTH = 0x1000
	ram (!rx) : ORIGIN = 0x100000, LENGTH = 0x1000
}
SECTIONS {
	.text : {
		*(.text*)
	} >rom

	.data : {
		*(.data*)
	} >ram

	__global_pointer$ = 0x20000;
}
