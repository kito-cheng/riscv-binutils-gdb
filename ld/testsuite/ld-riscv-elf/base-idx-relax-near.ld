/* Data symbols sit right next to __global_pointer$ so the gp-relaxable
   range is satisfied and R_RISCV_BASE_IDX_* / R_RISCV_PCREL_BASE_IDX_*
   are fully relaxed.  */

ENTRY(_start)
MEMORY
{
	rom (rx)  : ORIGIN = 0x10000, LENGTH = 0x1000
	ram (!rx) : ORIGIN = 0x20000, LENGTH = 0x1000
}
SECTIONS {
	.text : {
		*(.text*)
	} >rom

	.data : {
		__global_pointer$ = .;
		/* Pad so that symL sits at gp + 0x100, giving the relaxed
		   lbu/sb a non-zero gp-relative immediate.  */
		. = . + 0x100;
		*(.data*)
	} >ram
}
